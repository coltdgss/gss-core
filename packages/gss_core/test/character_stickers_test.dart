// © 2026 G-SS CO.,LTD
// A004-T-032: character sticker samples (CR-017), two packs of 12.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gss_core/stickers/character_stickers.dart';
import 'package:gss_core/stickers/gss_micro_mark.dart';

Widget sheet(StickerPack pack, Color bg) {
  final items = characterStickers.where((s) => s.pack == pack).toList();
  return Directionality(
    textDirection: TextDirection.ltr,
    child: ColoredBox(
      color: bg,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final s in items)
              RepaintBoundary(child: CharacterStickerView(s, size: 165)),
          ],
        ),
      ),
    ),
  );
}

void main() {
  test('24 stickers, unique ids, 12 per pack', () {
    expect(characterStickers, hasLength(24));
    expect(characterStickers.map((s) => s.id).toSet(), hasLength(24));
    for (final p in StickerPack.values) {
      expect(characterStickers.where((s) => s.pack == p), hasLength(12));
    }
  });

  test('micro mark fits BRM-09b: 18 shapes inside the unit square', () {
    expect(gssMarkPolygons, hasLength(18));
    for (final poly in gssMarkPolygons) {
      for (final p in poly) {
        expect(p.dx, inInclusiveRange(0, 1));
        expect(p.dy, inInclusiveRange(0, 1));
      }
    }
    // The painter places the mark in a 6x6 box on a 100-unit canvas.
    expect(CharacterPainter.markRect.width / 100, lessThanOrEqualTo(0.06));
  });

  test('micro mark sits inside every body and never on the face', () {
    for (final s in characterStickers) {
      final body = CharacterPainter(s).bodyPath();
      final r = CharacterPainter.markRectIn(body);
      expect(r.overlaps(CharacterPainter.faceZone), isFalse, reason: s.id);
      expect(body.contains(r.center), isTrue, reason: s.id);
    }
  });

  // The golden sample sheets stay in the A004 repo (docs/screens/CR-017).
}
