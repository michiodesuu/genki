import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/sw_theme.dart';

// ─────────────────────────────────────────────────────────────────────
// Data models — constellation layout
// ─────────────────────────────────────────────────────────────────────
class _NodeDef {
  final double x, y;
  final String size, state, ch;
  const _NodeDef({required this.x, required this.y, required this.size, required this.state, required this.ch});
}

class _VocabDef {
  final double x, y;
  final String ch, state, via;
  const _VocabDef({required this.x, required this.y, required this.ch, required this.state, required this.via});
}

const _nodeSizes = {
  'lg': (d: 60.0, fs: 26.0),
  'md': (d: 44.0, fs: 19.0),
  'sm': (d: 32.0, fs: 14.0),
  'xs': (d: 22.0, fs: 10.0),
};

// ABox data — real in production this comes from the KGNodes/KGEdges drift tables
const Map<String, _NodeDef> kNodes = {
  'kin':    _NodeDef(x: 195, y: 380, size: 'lg', state: 'review',   ch: '金'),
  'kagi':   _NodeDef(x: 265, y: 290, size: 'md', state: 'target',   ch: '鍵'),
  'kagami': _NodeDef(x: 285, y: 460, size: 'md', state: 'review',   ch: '鏡'),
  'gin':    _NodeDef(x: 105, y: 295, size: 'md', state: 'learning', ch: '銀'),
  'dou':    _NodeDef(x: 105, y: 470, size: 'sm', state: 'review',   ch: '銅'),
  'tetsu':  _NodeDef(x:  35, y: 385, size: 'sm', state: 'review',   ch: '鉄'),
  'suzu':   _NodeDef(x: 200, y: 540, size: 'sm', state: 'learning', ch: '鈴'),
  'tsuri':  _NodeDef(x:  85, y: 555, size: 'xs', state: 'locked',   ch: '釣'),
  'ki':     _NodeDef(x: 305, y: 130, size: 'md', state: 'review',   ch: '木'),
  'hon':    _NodeDef(x: 220, y:  90, size: 'sm', state: 'review',   ch: '本'),
  'hayashi':_NodeDef(x: 360, y:  90, size: 'sm', state: 'review',   ch: '林'),
  'mori':   _NodeDef(x: 360, y: 180, size: 'sm', state: 'learning', ch: '森'),
  'mizu':   _NodeDef(x:  60, y: 145, size: 'md', state: 'review',   ch: '水'),
  'umi':    _NodeDef(x: 110, y:  75, size: 'sm', state: 'learning', ch: '海'),
  'kawa':   _NodeDef(x:  22, y: 215, size: 'sm', state: 'review',   ch: '川'),
  'ie':     _NodeDef(x: 335, y: 240, size: 'sm', state: 'review',   ch: '家'),
  'hito':   _NodeDef(x: 360, y: 360, size: 'sm', state: 'review',   ch: '人'),
  'tomo':   _NodeDef(x: 365, y: 290, size: 'xs', state: 'learning', ch: '友'),
  'ame':    _NodeDef(x: 175, y:  60, size: 'xs', state: 'new',      ch: '雨'),
  'hi':     _NodeDef(x: 250, y: 200, size: 'xs', state: 'new',      ch: '日'),
  'yama':   _NodeDef(x: 305, y: 540, size: 'xs', state: 'locked',   ch: '山'),
};

const kEdges = [
  ['kin','kagi'], ['kin','kagami'], ['kin','gin'], ['kin','dou'],
  ['kin','tetsu'], ['kin','suzu'], ['tetsu','tsuri'],
  ['ki','hon'], ['ki','hayashi'], ['ki','mori'],
  ['mizu','umi'], ['mizu','kawa'],
  ['ie','hito'], ['ie','tomo'],
  ['kagi','ie'], ['ki','ie'], ['hi','ki'], ['ame','umi'],
];

const kVocab = [
  _VocabDef(x: 340, y: 295, ch: '鍵盤', state: 'review', via: 'kagi'),
  _VocabDef(x: 195, y: 615, ch: '金曜', state: 'review', via: 'kin'),
  _VocabDef(x: 350, y: 510, ch: '鏡台', state: 'new',    via: 'kagami'),
  _VocabDef(x:  35, y: 480, ch: '鉄道', state: 'review', via: 'tetsu'),
];

// ─────────────────────────────────────────────────────────────────────
// Node color logic
// ─────────────────────────────────────────────────────────────────────
Color _nodeBg(String state)   => switch (state) {
  'learning' => SW.paper,
  'new'      => SW.paper,
  'locked'   => SW.paperDeep,
  'target'   => SW.shu,
  _          => SW.ink,
};
Color _nodeColor(String state) => switch (state) {
  'learning' => SW.ink,
  'new'      => SW.inkLight,
  'locked'   => SW.inkLight,
  _          => SW.paper,
};
Color _nodeBorder(String state) => switch (state) {
  'target' => SW.shuDeep,
  'new'    => SW.rule,
  'locked' => SW.rule,
  _        => SW.ink,
};

// ─────────────────────────────────────────────────────────────────────
// GNode — a single kanji node on the constellation
// ─────────────────────────────────────────────────────────────────────
class _GNode extends StatelessWidget {
  final double x, y;
  final String char, size, state;
  final bool dim, pulse;
  const _GNode({required this.x, required this.y, required this.char, required this.size, required this.state, this.dim = false, this.pulse = false});

  @override
  Widget build(BuildContext context) {
    final sz = _nodeSizes[size]!;
    return Positioned(
      left: x - sz.d / 2,
      top:  y - sz.d / 2,
      child: Opacity(
        opacity: dim ? 0.28 : 1.0,
        child: Container(
          width: sz.d, height: sz.d,
          decoration: BoxDecoration(
            color: _nodeBg(state),
            borderRadius: BorderRadius.circular(sz.d),
            border: Border.all(color: _nodeBorder(state), width: 1.5),
            boxShadow: pulse ? [
              BoxShadow(color: SW.shu.withOpacity(0.10), blurRadius: 6, spreadRadius: 6),
              BoxShadow(color: SW.shu.withOpacity(0.05), blurRadius: 12, spreadRadius: 12),
            ] : null,
          ),
          alignment: Alignment.center,
          child: Text(char, style: TextStyle(fontFamily: SW.serifJP, fontSize: sz.fs, color: _nodeColor(state), fontWeight: FontWeight.w500, height: 1.0)),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// GVocab — rectangular vocab pill
// ─────────────────────────────────────────────────────────────────────
class _GVocab extends StatelessWidget {
  final double x, y;
  final String char, state;
  final bool dim;
  const _GVocab({required this.x, required this.y, required this.char, required this.state, this.dim = false});

  @override
  Widget build(BuildContext context) {
    final isNew = state == 'new';
    const w = 56.0; const h = 28.0;
    return Positioned(
      left: x - w / 2, top: y - h / 2,
      child: Opacity(
        opacity: dim ? 0.28 : 1.0,
        child: Container(
          width: w, height: h,
          decoration: BoxDecoration(
            color: isNew ? SW.paper : SW.ink,
            border: Border.all(color: isNew ? SW.rule : SW.ink),
          ),
          alignment: Alignment.center,
          child: Text(char, style: TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: isNew ? SW.inkLight : SW.paper, fontWeight: FontWeight.w500, letterSpacing: -0.04 * 11)),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// ConstellationPainter — draws the SVG-equivalent edges and grid
// ─────────────────────────────────────────────────────────────────────
class _ConstellationPainter extends CustomPainter {
  final bool dimAll;
  final List<String> highlightIds;
  final List<List<String>> highlightEdges;

  const _ConstellationPainter({this.dimAll = false, this.highlightIds = const [], this.highlightEdges = const []});

  bool _isHi(String id) => highlightIds.contains(id);
  bool _hiEdge(String a, String b) => highlightEdges.any((e) => (e[0] == a && e[1] == b) || (e[0] == b && e[1] == a));

  @override
  void paint(Canvas canvas, Size size) {
    // Dot grid
    final dotPaint = Paint()..color = SW.ink.withOpacity(0.12);
    for (double gx = 0; gx < size.width; gx += 22) {
      for (double gy = 0; gy < size.height; gy += 22) {
        canvas.drawCircle(Offset(gx, gy), 0.5, dotPaint);
      }
    }

    // Concentric rings around 金
    final ringPaint = Paint()..color = SW.rule..strokeWidth = 0.5..style = PaintingStyle.stroke;
    for (final r in [60.0, 120.0, 180.0, 260.0]) {
      _drawDashedCircle(canvas, const Offset(195, 380), r, ringPaint..color = SW.rule.withOpacity(dimAll ? 0.2 : 0.55));
    }

    // Cardinal hairlines
    final hairPaint = Paint()..color = SW.ruleSoft.withOpacity(0.6)..strokeWidth = 0.5;
    canvas.drawLine(const Offset(195, 0), Offset(195, size.height), hairPaint);
    canvas.drawLine(Offset(0, 380), Offset(size.width, 380), hairPaint);

    // Edges
    for (final e in kEdges) {
      final a = kNodes[e[0]]!, b = kNodes[e[1]]!;
      final hi = _hiEdge(e[0], e[1]);
      final dim = dimAll && !(_isHi(e[0]) && _isHi(e[1]));
      canvas.drawLine(
        Offset(a.x, a.y), Offset(b.x, b.y),
        Paint()..color = (hi ? SW.shu : SW.ink).withOpacity(hi ? 0.95 : (dim ? 0.12 : 0.42))..strokeWidth = hi ? 1.6 : 0.6,
      );
    }

    // Vocab tethers (dashed)
    for (final v in kVocab) {
      final a = kNodes[v.via]!;
      final dim = dimAll && !_isHi(v.via);
      _drawDashedLine(canvas, Offset(a.x, a.y), Offset(v.x, v.y),
        Paint()..color = SW.ink.withOpacity(dim ? 0.12 : 0.4)..strokeWidth = 0.5,
      );
    }
  }

  void _drawDashedLine(Canvas canvas, Offset p1, Offset p2, Paint paint) {
    const dashLen = 3.0, dashGap = 5.0;
    final dx = p2.dx - p1.dx, dy = p2.dy - p1.dy;
    final len = sqrt(dx * dx + dy * dy);
    final ux = dx / len, uy = dy / len;
    double d = 0;
    while (d < len) {
      final end = min(d + dashLen, len);
      canvas.drawLine(Offset(p1.dx + ux * d, p1.dy + uy * d), Offset(p1.dx + ux * end, p1.dy + uy * end), paint);
      d += dashLen + dashGap;
    }
  }

  void _drawDashedCircle(Canvas canvas, Offset center, double radius, Paint paint) {
    const segments = 60;
    for (int i = 0; i < segments; i++) {
      if (i % 2 == 0) {
        final a1 = 2 * pi * i / segments;
        final a2 = 2 * pi * (i + 1) / segments;
        canvas.drawArc(Rect.fromCircle(center: center, radius: radius), a1, a2 - a1, false, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ConstellationPainter old) =>
    old.dimAll != dimAll || old.highlightIds != highlightIds || old.highlightEdges != highlightEdges;
}

// ─────────────────────────────────────────────────────────────────────
// Constellation widget — stacks painter + nodes + vocab
// ─────────────────────────────────────────────────────────────────────
class _Constellation extends StatelessWidget {
  final double height;
  final bool dimAll;
  final List<String> highlightIds;
  final List<List<String>> highlightEdges;
  final String? hereId;
  final bool showHere, showCorners;

  const _Constellation({
    this.height = 700,
    this.dimAll = false,
    this.highlightIds = const [],
    this.highlightEdges = const [],
    this.hereId = 'kagi',
    this.showHere = true,
    this.showCorners = true,
  });

  bool _isHi(String id) => highlightIds.contains(id);
  bool _dimNode(String id) => dimAll && !_isHi(id);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        children: [
          // Painter (edges + grid)
          Positioned.fill(
            child: CustomPaint(
              painter: _ConstellationPainter(dimAll: dimAll, highlightIds: highlightIds, highlightEdges: highlightEdges),
            ),
          ),

          // Kanji nodes
          for (final e in kNodes.entries)
            _GNode(x: e.value.x, y: e.value.y, char: e.value.ch, size: e.value.size, state: e.value.state,
              dim: _dimNode(e.key), pulse: _isHi(e.key)),

          // Vocab pills
          for (final v in kVocab)
            _GVocab(x: v.x, y: v.y, char: v.ch, state: v.state, dim: dimAll && !_isHi(v.via)),

          // "You are here" hanko
          if (showHere && hereId != null && kNodes.containsKey(hereId))
            Positioned(
              left: kNodes[hereId]!.x + 22 - 14,
              top:  kNodes[hereId]!.y - 22 - 14,
              child: const Hanko('今', size: 28, tilt: -8, fontSize: 13),
            ),

          // Corner marks
          if (showCorners) ...[
            _CornerMark(x: 12, y: 70, label: 'N', jp: '北'),
            _CornerMark(x: 12, y: 70, label: 'E', jp: '東', right: true),
            _CornerMark(x: 12, y: 28, label: 'S', jp: '南', right: true, bottom: true),
            _CornerMark(x: 12, y: 28, label: 'W', jp: '西', bottom: true),

            // Scale rule
            Positioned(
              right: 12, bottom: 48,
              child: Opacity(
                opacity: dimAll ? 0.3 : 0.85,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Container(width: 22, height: 1, color: SW.ink),
                        Container(width: 1, height: 6, color: SW.ink),
                        Container(width: 22, height: 1, color: SW.ink),
                        Container(width: 1, height: 6, color: SW.ink),
                        Container(width: 22, height: 1, color: SW.ink),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text('◯ 1 HOP · 関連', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.0)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CornerMark extends StatelessWidget {
  final double x, y;
  final String label, jp;
  final bool right, bottom;
  const _CornerMark({required this.x, required this.y, required this.label, required this.jp, this.right = false, this.bottom = false});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left:   right  ? null : x,
      right:  right  ? x   : null,
      top:    bottom ? null : y,
      bottom: bottom ? y   : null,
      child: Row(
        children: [
          if (!right) _bracket(top: !bottom, leftSide: true),
          const SizedBox(width: 4),
          Text(jp, style: const TextStyle(fontFamily: SW.serifJP, color: SW.ink, fontSize: 12)),
          const SizedBox(width: 2),
          Text(label, style: const TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.8)),
          if (right) ...[const SizedBox(width: 4), _bracket(top: !bottom, leftSide: false)],
        ],
      ),
    );
  }

  Widget _bracket({required bool top, required bool leftSide}) {
    return Container(
      width: 5, height: 5,
      decoration: BoxDecoration(
        border: Border(
          top:    top && leftSide  ? const BorderSide(color: SW.ink) : BorderSide.none,
          left:   leftSide && top  ? const BorderSide(color: SW.ink) : BorderSide.none,
          right:  !leftSide && top ? const BorderSide(color: SW.ink) : BorderSide.none,
          bottom: !top && leftSide ? const BorderSide(color: SW.ink) : BorderSide.none,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Shared chrome
// ─────────────────────────────────────────────────────────────────────
class _GraphTopBar extends StatelessWidget {
  final String title, back;
  final Widget? trailing;
  final VoidCallback? onTrailing;
  const _GraphTopBar({this.title = 'Graph · 図', this.back = 'Home', this.trailing, this.onTrailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Text('‹ $back', style: const TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
          ),
          Eyebrow(title, color: SW.ink),
          GestureDetector(
            onTap: onTrailing,
            child: trailing ?? const Icon(Icons.search, color: SW.inkMute, size: 18),
          ),
        ],
      ),
    );
  }
}

class _FilterChips extends StatelessWidget {
  final String active;
  const _FilterChips({this.active = 'all'});

  @override
  Widget build(BuildContext context) {
    final chips = [
      ('all',   'All · 全',    218),
      ('kanji', 'Kanji · 字',  142),
      ('vocab', 'Vocab · 語',   64),
      ('rad',   'Radical · 部', 12),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 0),
      child: Row(
        children: chips.map((c) {
          final sel = c.$1 == active;
          return Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
              decoration: BoxDecoration(
                color: sel ? SW.shu : const Color(0xB30D0B09),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: sel ? SW.shu : SW.rule),
              ),
              child: Row(
                children: [
                  Text(c.$2, style: TextStyle(fontFamily: SW.sans, fontSize: 11.5, color: sel ? SW.paper : SW.inkSoft, letterSpacing: 0.4)),
                  const SizedBox(width: 6),
                  Text('${c.$3}', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: sel ? SW.paper.withOpacity(0.7) : SW.inkMute)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _MiniLegend extends StatelessWidget {
  final bool dim;
  const _MiniLegend({this.dim = false});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 12, bottom: 36,
      child: Opacity(
        opacity: dim ? 0.3 : 1.0,
        child: Container(
          decoration: BoxDecoration(color: const Color(0xD90D0B09), border: Border.all(color: SW.rule)),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('LEGEND · 凡例', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.6)),
              const SizedBox(height: 8),
              ...([
                (SW.ink,     false, 'Mastered',  '習得済'),
                (SW.paper,   true,  'Learning',  '学習中'),
                (SW.ruleSoft,false, 'Locked',    '未開放'),
                (SW.shu,     false, 'Target',    '注目'),
              ].map((r) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Container(
                      width: 8, height: 8,
                      decoration: BoxDecoration(
                        color: r.$1,
                        shape: BoxShape.circle,
                        border: r.$2 ? Border.all(color: SW.ink, width: 1.2) : null,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(r.$3, style: const TextStyle(fontFamily: SW.serif, fontSize: 11, color: SW.paper, fontWeight: FontWeight.w500)),
                    const SizedBox(width: 8),
                    Text(r.$4, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 10, color: SW.inkMute)),
                  ],
                ),
              ))),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 01 — Graph Home (constellation map)
// ─────────────────────────────────────────────────────────────────────
class KgHomeScreen extends StatelessWidget {
  const KgHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _GraphTopBar(
                  onTrailing: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KgSearchScreen())),
                ),
                const _FilterChips(),
                const SizedBox(height: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NodeDetailScreen())),
                    child: SingleChildScrollView(
                      child: _Constellation(height: 680),
                    ),
                  ),
                ),
              ],
            ),
            const _MiniLegend(),
            const Positioned(
              right: 22, bottom: 40,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Pinch to zoom · drag to pan', style: TextStyle(fontFamily: SW.sans, fontSize: 10.5, color: SW.inkMute)),
                  SizedBox(height: 2),
                  Text('tap any node to inspect', style: TextStyle(fontFamily: SW.sans, fontSize: 10.5, color: SW.inkLight)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 02 — Node Detail (bottom sheet)
// ─────────────────────────────────────────────────────────────────────
class NodeDetailScreen extends StatelessWidget {
  const NodeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: Stack(
          children: [
            // Dimmed background constellation
            Column(
              children: [
                const _GraphTopBar(),
                const _FilterChips(),
                const SizedBox(height: 12),
                Expanded(
                  child: SingleChildScrollView(
                    child: _Constellation(
                      height: 680,
                      dimAll: true,
                      highlightIds: const ['kagi', 'kin', 'ie'],
                      highlightEdges: const [['kin','kagi'], ['kagi','ie']],
                    ),
                  ),
                ),
              ],
            ),

            // Bottom sheet
            Positioned(
              left: 0, right: 0, bottom: 0,
              child: Container(
                constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.66),
                decoration: const BoxDecoration(
                  color: SW.paper,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                  border: Border(top: BorderSide(color: SW.rule)),
                  boxShadow: [BoxShadow(color: Color(0x301A1714), blurRadius: 32, offset: Offset(0, -8))],
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Handle
                      Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: SW.rule, borderRadius: BorderRadius.circular(4)))),
                      const SizedBox(height: 16),

                      // Head: large kanji + readings
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              const Text('鍵', style: TextStyle(fontFamily: SW.serifJP, fontSize: 84, fontWeight: FontWeight.w500, color: SW.shu, height: 0.9)),
                              const Positioned(
                                top: -8, right: -28,
                                child: Text('N5', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.8)),
                              ),
                            ],
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('かぎ · ケン', style: TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: SW.inkMute, letterSpacing: 1.0)),
                                  const SizedBox(height: 4),
                                  const Text('key', style: TextStyle(fontFamily: SW.serif, fontSize: 18, color: SW.ink, fontWeight: FontWeight.w500, height: 1.25)),
                                  const SizedBox(height: 2),
                                  const Text('also: lock, the right to do something', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12.5, color: SW.inkMute)),
                                  const SizedBox(height: 8),
                                  const Row(
                                    children: [
                                      Text('17 STROKES', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.2)),
                                      Text(' · ', style: TextStyle(color: SW.inkMute)),
                                      Text('FREQ 1142', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.2)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const Rule(color: SW.rule),
                      const SizedBox(height: 16),

                      // SRS state
                      IntrinsicHeight(
                        child: Row(
                          children: [
                            _statCol('Stage', 'Apprentice III', 'Guru in 4 days', borderLeft: false),
                            _statCol('Stability', '18.4d', 'EF 2.34'),
                            _statCol('Mistakes', '3 · 1', 'meaning · read'),
                          ],
                        ),
                      ),

                      const Rule(color: SW.rule),
                      const SizedBox(height: 14),

                      // Radicals
                      const Eyebrow('Composed of · 構成'),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _radicalTile('金', 'metal', 'review'),
                          const SizedBox(width: 8),
                          _radicalTile('建', 'construct', 'learning'),
                        ],
                      ),

                      const Rule(color: SW.rule),
                      const SizedBox(height: 14),

                      // Vocab
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Eyebrow('Appears in · 例'),
                          const Text('8 WORDS', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.0)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6, runSpacing: 6,
                        children: ['鍵盤', '家の鍵', '鍵穴', '合鍵', '鍵束'].asMap().entries.map((e) {
                          final solid = e.key < 2;
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                            decoration: BoxDecoration(
                              color: solid ? SW.ink : Colors.transparent,
                              border: Border.all(color: SW.rule),
                            ),
                            child: Text(e.value, style: TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: solid ? SW.paper : SW.ink)),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),

                      // CTAs
                      Row(
                        children: [
                          Expanded(
                            child: PillBtn(
                              primary: true,
                              onTap: () {},
                              child: const Text('Drill this card · 復習'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          PillBtn(
                            onTap: () {},
                            child: const Text('★'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCol(String label, String value, String sub, {bool borderLeft = true}) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(left: borderLeft ? 10 : 0, right: 10),
        child: Container(
          padding: EdgeInsets.only(left: borderLeft ? 10 : 0),
          decoration: borderLeft ? const BoxDecoration(border: Border(left: BorderSide(color: SW.rule))) : null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Eyebrow(label, color: SW.inkLight),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.ink, fontWeight: FontWeight.w500)),
              const SizedBox(height: 2),
              Text(sub, style: const TextStyle(fontFamily: SW.sans, fontSize: 9.5, color: SW.inkLight)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _radicalTile(String char, String en, String state) {
    final solid = state == 'review';
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(border: Border.all(color: SW.rule)),
        child: Row(
          children: [
            Container(
              width: 30, height: 30,
              decoration: BoxDecoration(
                color: solid ? SW.ink : SW.paper,
                shape: BoxShape.circle,
                border: Border.all(color: SW.ink, width: 1.5),
              ),
              alignment: Alignment.center,
              child: Text(char, style: TextStyle(fontFamily: SW.serifJP, fontSize: 16, fontWeight: FontWeight.w500, color: solid ? SW.paper : SW.ink)),
            ),
            const SizedBox(width: 10),
            Text(en, style: const TextStyle(fontFamily: SW.serif, fontSize: 12.5, color: SW.ink)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 03 — Cluster / radical family view
// ─────────────────────────────────────────────────────────────────────
class ClusterScreen extends StatelessWidget {
  const ClusterScreen({super.key});

  static const cx = 195.0, cy = 300.0, r = 130.0;
  static const orbit = [
    (ch: '鍵', state: 'target',   angle: -45.0),
    (ch: '鏡', state: 'review',   angle: 30.0),
    (ch: '銀', state: 'learning', angle: 200.0),
    (ch: '銅', state: 'review',   angle: 150.0),
    (ch: '鉄', state: 'review',   angle: 245.0),
    (ch: '鈴', state: 'learning', angle: 95.0),
  ];

  Offset _pos(double angle, double radius) => Offset(
    cx + radius * cos(angle * pi / 180),
    cy + radius * sin(angle * pi / 180),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _GraphTopBar(back: 'Graph', trailing: const Text('⋯', style: TextStyle(fontFamily: SW.sans, fontSize: 14, color: SW.inkMute))),
            const Padding(
              padding: EdgeInsets.fromLTRB(22, 8, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(child: Text('24 characters share the 金 radical · 6 mastered', style: TextStyle(fontFamily: SW.serif, fontSize: 13, color: SW.inkMute, fontStyle: FontStyle.italic))),
                  Text('1ST DEGREE', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.0)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Canvas area
            Expanded(
              child: Stack(
                children: [
                  // Painter for orbits and edges
                  Positioned.fill(
                    child: CustomPaint(painter: _ClusterPainter(cx: cx, cy: cy, r: r, orbit: orbit, posHelper: _pos)),
                  ),
                  // Center node
                  _GNode(x: cx, y: cy, char: '金', size: 'lg', state: 'review'),
                  Positioned(
                    left: cx - 50, top: cy + 34,
                    child: const SizedBox(width: 100, child: Text('かね · KIN', textAlign: TextAlign.center, style: TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: SW.inkMute, letterSpacing: 1.0))),
                  ),
                  // Orbital nodes
                  ...orbit.map((o) {
                    final p = _pos(o.angle, r);
                    return _GNode(x: p.dx, y: p.dy, char: o.ch, size: 'md', state: o.state);
                  }),
                  // Here stamp on 鍵
                  Positioned(
                    left: _pos(-45, r).dx + 24 - 14,
                    top:  _pos(-45, r).dy - 24 - 14,
                    child: const Hanko('今', size: 28, tilt: -8, fontSize: 13),
                  ),
                ],
              ),
            ),

            // Bottom member strip
            Container(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
              decoration: const BoxDecoration(
                color: Color(0xEBF1ECE0),
                border: Border(top: BorderSide(color: SW.rule)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Eyebrow('Members · 部首'),
                      Text('6 / 24 SHOWN', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.0)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6, runSpacing: 6,
                    children: ['鍵','鏡','銀','銅','鉄','鈴','錆','錘','鍋','銘','鋼','銃'].asMap().entries.map((e) {
                      final mastered = e.key < 6;
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border.all(color: mastered ? SW.ink : SW.rule),
                          color: mastered ? Colors.transparent : SW.paperDeep,
                        ),
                        child: Text(e.value, style: TextStyle(fontFamily: SW.serifJP, fontSize: 14, color: mastered ? SW.ink : SW.inkLight)),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClusterPainter extends CustomPainter {
  final double cx, cy, r;
  final List<({String ch, String state, double angle})> orbit;
  final Offset Function(double, double) posHelper;
  const _ClusterPainter({required this.cx, required this.cy, required this.r, required this.orbit, required this.posHelper});

  @override
  void paint(Canvas canvas, Size size) {
    final ringPaint = Paint()..color = SW.rule..strokeWidth = 0.6..style = PaintingStyle.stroke;
    // Orbit circle
    _drawDashedCircle(canvas, Offset(cx, cy), r, ringPaint);
    _drawDashedCircle(canvas, Offset(cx, cy), r + 70, ringPaint..color = SW.ruleSoft..strokeWidth = 0.5);

    // Spokes
    for (final o in orbit) {
      final p = posHelper(o.angle, r);
      canvas.drawLine(Offset(cx, cy), p, Paint()..color = SW.ink.withOpacity(0.5)..strokeWidth = 0.7);
    }

    // Degree tick marks
    for (final a in [0, 60, 120, 180, 240, 300]) {
      final inner = posHelper(a.toDouble(), r - 6);
      final outer = posHelper(a.toDouble(), r + 6);
      canvas.drawLine(inner, outer, Paint()..color = SW.ink.withOpacity(0.5)..strokeWidth = 0.5);
    }
  }

  void _drawDashedCircle(Canvas canvas, Offset center, double radius, Paint paint) {
    const segments = 60;
    for (int i = 0; i < segments; i++) {
      if (i % 2 == 0) {
        final a1 = 2 * pi * i / segments;
        final a2 = 2 * pi * (i + 1) / segments;
        canvas.drawArc(Rect.fromCircle(center: center, radius: radius), a1, a2 - a1, false, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

// ─────────────────────────────────────────────────────────────────────
// 04 — Search overlay
// ─────────────────────────────────────────────────────────────────────
class KgSearchScreen extends StatelessWidget {
  const KgSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final results = [
      (ch: '鍵',  read: 'かぎ',     en: 'key',              tag: 'Kanji · N5', state: 'target'),
      (ch: '鍵盤', read: 'けんばん', en: 'keyboard, fretboard', tag: 'Vocab · N3', state: 'review'),
      (ch: '鍵穴', read: 'かぎあな', en: 'keyhole',           tag: 'Vocab · N2', state: 'review'),
      (ch: '合鍵', read: 'あいかぎ', en: 'duplicate key',     tag: 'Vocab · N2', state: 'new'),
      (ch: '鍵束', read: 'かぎたば', en: 'bunch of keys',     tag: 'Vocab · N1', state: 'locked'),
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: Stack(
          children: [
            // Faded background constellation
            Opacity(opacity: 0.38, child: _Constellation(height: 780, dimAll: true, showHere: false, showCorners: false)),

            // Paper veil
            Container(color: SW.paper.withOpacity(0.62)),

            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Search bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
                        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.ink))),
                        child: Row(
                          children: [
                            const Icon(Icons.search, color: SW.ink, size: 16),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: Row(
                                children: [
                                  Text('鍵', style: TextStyle(fontFamily: SW.serifJP, fontSize: 22, color: SW.ink, fontWeight: FontWeight.w500)),
                                  SizedBox(width: 2),
                                  // Cursor blink simulation
                                  SizedBox(width: 1.5, height: 22, child: ColoredBox(color: SW.shu)),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => context.pop(),
                              child: const Text('Cancel', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('5 RESULTS · 「かぎ」', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.2)),
                          Text('KANJI / READING / MEANING', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.0)),
                        ],
                      ),
                    ],
                  ),
                ),

                // Results
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                    itemCount: results.length,
                    itemBuilder: (ctx, i) {
                      final r = results[i];
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                        margin: const EdgeInsets.symmetric(horizontal: -8),
                        decoration: BoxDecoration(
                          color: i == 0 ? SW.shu.withOpacity(0.05) : Colors.transparent,
                          border: i < results.length - 1 ? const Border(bottom: BorderSide(color: SW.rule)) : null,
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 56,
                              child: Text(r.ch, style: TextStyle(fontFamily: SW.serifJP, fontSize: 26, color: i == 0 ? SW.shu : SW.ink, fontWeight: FontWeight.w500, height: 1.0)),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(r.read, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 12, color: SW.inkMute, letterSpacing: 0.8)),
                                  const SizedBox(height: 2),
                                  Text(r.en, style: const TextStyle(fontFamily: SW.serif, fontSize: 13, color: SW.ink, fontStyle: FontStyle.italic)),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(r.tag.toUpperCase(), style: const TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.2)),
                                const SizedBox(height: 4),
                                Text(r.state == 'target' ? 'ON GRAPH' : r.state.toUpperCase(), style: const TextStyle(fontFamily: SW.sans, fontSize: 10, color: SW.inkLight, letterSpacing: 0.8)),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // Footer action
                Container(
                  padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
                  decoration: BoxDecoration(
                    color: SW.paper.withOpacity(0.92),
                    border: const Border(top: BorderSide(color: SW.rule)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Locate 鍵 on the graph', style: TextStyle(fontFamily: SW.serif, fontSize: 13, color: SW.ink, fontWeight: FontWeight.w500)),
                          SizedBox(height: 2),
                          Text('Center view · highlight neighborhood', style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkMute)),
                        ],
                      ),
                      PillBtn(
                        onTap: () => context.pop(),
                        child: const Text('Locate · 位置'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 05 — Path mode (route between two nodes)
// ─────────────────────────────────────────────────────────────────────
class PathScreen extends StatelessWidget {
  const PathScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const pathNodes = ['金', '鍵', '家', '友'];
    const pathLabels = ['radical', 'semantic', 'phonetic'];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _GraphTopBar(
              title: 'Path · 経路',
              back: 'Graph',
              trailing: const Text('⋯', style: TextStyle(fontFamily: SW.sans, fontSize: 14, color: SW.inkMute)),
            ),

            // From / To bar
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 10, 22, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(border: Border.all(color: SW.ink), color: SW.ink.withOpacity(0.04)),
                      child: const Row(
                        children: [
                          Text('FROM', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.4)),
                          SizedBox(width: 8),
                          Text('金', style: TextStyle(fontFamily: SW.serifJP, fontSize: 22, color: SW.shu, fontWeight: FontWeight.w500)),
                          SizedBox(width: 8),
                          Text('kane', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12, color: SW.inkMute)),
                        ],
                      ),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('→', style: TextStyle(fontFamily: SW.sans, fontSize: 14, color: SW.inkMute))),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(border: Border.all(color: SW.ink), color: SW.ink.withOpacity(0.04)),
                      child: const Row(
                        children: [
                          Text('TO', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.4)),
                          SizedBox(width: 8),
                          Text('友', style: TextStyle(fontFamily: SW.serifJP, fontSize: 22, color: SW.shu, fontWeight: FontWeight.w500)),
                          SizedBox(width: 8),
                          Text('tomo', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12, color: SW.inkMute)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Graph with highlighted path
            Expanded(
              child: SingleChildScrollView(
                child: _Constellation(
                  height: 620,
                  dimAll: true,
                  highlightIds: const ['kin', 'kagi', 'ie', 'tomo'],
                  highlightEdges: const [['kin','kagi'], ['kagi','ie'], ['ie','tomo']],
                  showHere: false,
                ),
              ),
            ),

            // Path summary bar
            Container(
              padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
              decoration: BoxDecoration(
                color: SW.paper.withOpacity(0.92),
                border: const Border(top: BorderSide(color: SW.rule)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Eyebrow('Shortest path · 最短'),
                      Text('3 HOPS', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.2)),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Step rail
                  Row(
                    children: pathNodes.asMap().entries.expand((e) {
                      final last = e.key == pathNodes.length - 1;
                      return [
                        Container(
                          width: 38, height: 38,
                          decoration: BoxDecoration(color: SW.shu, shape: BoxShape.circle, border: Border.all(color: SW.shuDeep, width: 1.5)),
                          alignment: Alignment.center,
                          child: Text(e.value, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 18, color: SW.paper, fontWeight: FontWeight.w500)),
                        ),
                        if (!last)
                          Expanded(
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(height: 1, color: SW.shu),
                                Container(
                                  color: SW.paper, padding: const EdgeInsets.symmetric(horizontal: 4),
                                  child: Text(pathLabels[e.key], style: const TextStyle(fontFamily: SW.mono, fontSize: 8, color: SW.inkMute, letterSpacing: 1.0)),
                                ),
                              ],
                            ),
                          ),
                      ];
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  const Text.rich(
                    TextSpan(
                      text: 'From ',
                      style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute, height: 1.5),
                      children: [
                        TextSpan(text: 'kane', style: TextStyle(color: SW.ink, fontStyle: FontStyle.normal, fontWeight: FontWeight.w500)),
                        TextSpan(text: ' ("gold") to '),
                        TextSpan(text: 'tomo', style: TextStyle(color: SW.ink, fontStyle: FontStyle.normal, fontWeight: FontWeight.w500)),
                        TextSpan(text: ' ("friend") — three steps through metal, lock, and home.'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 06 — First-run / onboarding explainer
// ─────────────────────────────────────────────────────────────────────
class GraphFirstRunScreen extends StatelessWidget {
  const GraphFirstRunScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const _GraphTopBar(),
                const _FilterChips(),
                const SizedBox(height: 12),
                Expanded(
                  child: SingleChildScrollView(
                    child: _Constellation(height: 680, dimAll: true, highlightIds: const ['kin','kagi'], showHere: false, showCorners: false),
                  ),
                ),
              ],
            ),

            // Dark veil
            Positioned.fill(child: Container(color: SW.ink.withOpacity(0.18))),

            // Explainer card
            Positioned(
              left: 18, right: 18, bottom: 30,
              child: Container(
                decoration: BoxDecoration(
                  color: SW.paper,
                  border: Border.all(color: SW.ink),
                  boxShadow: const [BoxShadow(color: Color(0x381A1714), blurRadius: 48, offset: Offset(0, 18))],
                ),
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Eyebrow('Welcome · 案内'),
                            SizedBox(height: 6),
                            Text('A chart of every\nkanji you\'ve met.', style: TextStyle(fontFamily: SW.serif, fontSize: 22, color: SW.ink, fontWeight: FontWeight.w500, height: 1.18)),
                          ],
                        ),
                        Text('1 / 3', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.6)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ...[
                      (_dot(SW.ink), 'Each circle is a character.', 'Solid black means you\'ve mastered it; outlined means you\'re learning.'),
                      (_line(), 'Hairlines mean shared meaning.', 'Shared radicals, phonetic compounds, or vocab that contains both.'),
                      (_dot(SW.shu), 'Tap any node to dive in.', 'See the readings, the radicals, and every word it appears in.'),
                    ].map((r) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(width: 22, child: Padding(padding: const EdgeInsets.only(top: 4), child: r.$1)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(r.$2, style: const TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.ink, fontWeight: FontWeight.w500)),
                                const SizedBox(height: 2),
                                Text(r.$3, style: const TextStyle(fontFamily: SW.sans, fontSize: 11.5, color: SW.inkMute, height: 1.45)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )),

                    // Stats
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(color: SW.paperDeep, border: Border.all(color: SW.rule)),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _StatItem('142', 'kanji'),
                          _StatItem('64', 'vocab'),
                          _StatItem('218', 'total'),
                          _StatItem('37', 'mastered'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(children: [
                          Container(width: 22, height: 2, color: SW.ink),
                          const SizedBox(width: 4),
                          Container(width: 22, height: 2, color: SW.ruleSoft),
                          const SizedBox(width: 4),
                          Container(width: 22, height: 2, color: SW.ruleSoft),
                        ]),
                        PillBtn(
                          primary: true,
                          onTap: () => context.pop(),
                          child: const Text('Next · 次へ →'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot(Color color) => Container(width: 14, height: 14, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
  Widget _line() => Container(width: 14, height: 1, margin: const EdgeInsets.only(top: 7), color: SW.ink);
}

class _StatItem extends StatelessWidget {
  final String n, label;
  const _StatItem(this.n, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(n, style: const TextStyle(fontFamily: SW.serif, fontSize: 20, color: SW.ink, fontWeight: FontWeight.w500, height: 1.0)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontFamily: SW.sans, fontSize: 10, color: SW.inkLight, letterSpacing: 0.6)),
      ],
    );
  }
}
