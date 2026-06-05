import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/theme/sw_theme.dart';
import '../widgets/activity_heatmap.dart';

class StatsDashboardScreen extends StatelessWidget {
  const StatsDashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      appBar: AppBar(
        title: const Text('Stats Dashboard', style: TextStyle(color: SW.ink, fontFamily: SW.serif)),
        backgroundColor: SW.paper,
        elevation: 0,
        iconTheme: const IconThemeData(color: SW.ink),
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const ActivityHeatmap(),
          const SizedBox(height: 32),
          PillBtn(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StatsCardsTable())),
            child: const Text('Cards Table · 一覧'),
          ),
          const SizedBox(height: 16),
          PillBtn(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StatsRetention())),
            child: const Text('Retention Curve · 曲線'),
          ),
          const SizedBox(height: 16),
          PillBtn(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StatsLeeches())),
            child: const Text('Leeches · 難敵'),
          ),
        ],
      ),
    );
  }
}

class StatsCardsTable extends StatelessWidget {
  const StatsCardsTable({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = [
      {'k': '錆',   'r': 'さび',     'en': 'rust',         'st': 'Apprentice II', 'miss': 7, 'ef': 1.58, 'due': 'Today',    'tone': 'shu',  'leech': true},
      {'k': '癌',   'r': 'がん',     'en': 'cancer',       'st': 'Apprentice III','miss': 5, 'ef': 1.74, 'due': 'Today',    'tone': 'shu',  'leech': true},
      {'k': '譲る', 'r': 'ゆずる',   'en': 'to yield',     'st': 'Apprentice IV', 'miss': 4, 'ef': 1.92, 'due': 'Tomorrow', 'tone': 'shu',  'leech': false},
      {'k': '鈴',   'r': 'すず',     'en': 'bell',         'st': 'Guru I',        'miss': 2, 'ef': 2.18, 'due': '3 days',   'tone': 'ink',  'leech': false},
      {'k': '銀',   'r': 'ぎん',     'en': 'silver',       'st': 'Guru II',       'miss': 2, 'ef': 2.24, 'due': '6 days',   'tone': 'ink',  'leech': false},
      {'k': '鍵',   'r': 'かぎ',     'en': 'key',          'st': 'Guru I',        'miss': 1, 'ef': 2.34, 'due': '12 days',  'tone': 'ink',  'leech': false},
      {'k': '鏡',   'r': 'かがみ',   'en': 'mirror',       'st': 'Master',        'miss': 0, 'ef': 2.62, 'due': '1 month',  'tone': 'ink',  'leech': false},
      {'k': '木',   'r': 'き',       'en': 'tree',         'st': 'Enlightened',   'miss': 0, 'ef': 2.74, 'due': '4 months', 'tone': 'ink',  'leech': false},
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      child: const Text('‹ Progress', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                    ),
                    const Eyebrow('Cards · 一覧', color: SW.ink),
                    const Text('⌕', style: TextStyle(fontFamily: SW.sans, fontSize: 14, color: SW.inkMute)),
                  ],
                ),
              ),

              // Sort header
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Row(
                  children: [
                    _buildSortPill('Health · 健', true),
                    const SizedBox(width: 6),
                    _buildSortPill('Due · 期日', false),
                    const SizedBox(width: 6),
                    _buildSortPill('Recent · 最近', false),
                    const SizedBox(width: 6),
                    _buildSortPill('Mistakes · 誤', false),
                    const SizedBox(width: 6),
                    _buildSortPill('A → ん', false),
                  ],
                ),
              ),

              // Summary banner
              Container(
                margin: const EdgeInsets.fromLTRB(22, 16, 22, 0),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: SW.rule),
                  color: SW.glass,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Eyebrow('Sorted by health · weakest first'),
                        SizedBox(height: 4),
                        Text.rich(
                          TextSpan(
                            text: '218 cards · ',
                            style: TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.ink, fontWeight: FontWeight.w500),
                            children: [
                              TextSpan(text: '7 need attention', style: TextStyle(color: SW.shu)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 56,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Expanded(flex: 7, child: Container(height: 6, color: SW.shu)),
                              const SizedBox(width: 1),
                              Expanded(flex: 18, child: Container(height: 6, color: SW.inkSoft)),
                              const SizedBox(width: 1),
                              Expanded(flex: 92, child: Container(height: 6, color: SW.ink)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '7 · 18 · 193',
                            style: TextStyle(fontFamily: SW.mono, fontSize: 8, color: SW.inkMute, letterSpacing: 1.0),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Column headers
              const Padding(
                padding: EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Row(
                  children: [
                    SizedBox(width: 64, child: Text('CARD', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkLight, letterSpacing: 1.4))),
                    Expanded(child: Text('STAGE · 誤', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkLight, letterSpacing: 1.4))),
                    SizedBox(width: 60, child: Text('EF', textAlign: TextAlign.right, style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkLight, letterSpacing: 1.4))),
                    SizedBox(width: 60, child: Text('DUE', textAlign: TextAlign.right, style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkLight, letterSpacing: 1.4))),
                  ],
                ),
              ),

              // Rows
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 6, 22, 0),
                child: Column(
                  children: rows.asMap().entries.map((entry) {
                    final i = entry.key;
                    final r = entry.value;
                    final isFirst = i == 0;
                    
                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: const Border(top: BorderSide(color: SW.rule)),
                        color: isFirst ? const Color.fromRGBO(183, 58, 42, 0.04) : Colors.transparent,
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: isFirst ? 10 : 0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 64,
                              child: Row(
                                children: [
                                  Text(r['k'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 22, color: SW.ink, height: 1.0, fontWeight: FontWeight.w500)),
                                  if (r['leech'] as bool) ...[
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.fromLTRB(3, 1, 3, 1),
                                      decoration: BoxDecoration(border: Border.all(color: SW.shu)),
                                      child: const Text('難', style: TextStyle(fontFamily: SW.serifJP, fontSize: 9, color: SW.shu, letterSpacing: 1.0)),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.baseline,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Text(r['r'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: SW.inkMute)),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          r['en'] as String,
                                          style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 11, color: SW.inkSoft),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text((r['st'] as String).toUpperCase(), style: const TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.ink, letterSpacing: 1.0)),
                                      if ((r['miss'] as int) > 0) ...[
                                        const SizedBox(width: 8),
                                        Text('· ${r['miss']}× MISSED', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: r['tone'] == 'shu' ? SW.shu : SW.inkMute, letterSpacing: 0.6)),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 60,
                              child: Text((r['ef'] as double).toStringAsFixed(2), textAlign: TextAlign.right, style: TextStyle(fontFamily: SW.mono, fontSize: 12, color: r['tone'] == 'shu' ? SW.shu : SW.ink)),
                            ),
                            SizedBox(
                              width: 60,
                              child: Text(r['due'] as String, textAlign: TextAlign.right, style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12, color: SW.inkMute)),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              // Footer pagination
              Container(
                padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('SHOWING 8 OF 218', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 1.0)),
                    Container(
                      padding: const EdgeInsets.only(bottom: 1),
                      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.ink))),
                      child: const Text('Show all →', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.ink)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSortPill(String label, bool sel) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: sel ? SW.ink : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: sel ? SW.ink : SW.rule),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: sel ? SW.paper : SW.inkSoft,
          fontFamily: SW.sans,
          fontSize: 11,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class StatsRetention extends StatelessWidget {
  const StatsRetention({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Bar
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      child: const Text('‹ Progress', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                    ),
                    const Eyebrow('Retention · 曲線', color: SW.ink),
                    const Text('⋯', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                  ],
                ),
              ),

              // Hero
              const Padding(
                padding: EdgeInsets.fromLTRB(22, 20, 22, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Eyebrow('Recall vs prediction · 鍵'),
                    SizedBox(height: 6),
                    Text.rich(
                      TextSpan(
                        text: 'You hold this word ',
                        style: TextStyle(fontFamily: SW.serif, fontSize: 26, color: SW.ink, height: 1.18, fontWeight: FontWeight.w500, letterSpacing: -0.1),
                        children: [
                          TextSpan(text: 'longer\n', style: TextStyle(fontStyle: FontStyle.italic, color: SW.shu)),
                          TextSpan(text: 'than the model assumes.'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Target retention banner
              const Padding(
                padding: EdgeInsets.fromLTRB(22, 18, 22, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text('92%', style: TextStyle(fontFamily: SW.serif, fontSize: 22, color: SW.ink, fontWeight: FontWeight.w500)),
                        SizedBox(width: 8),
                        Text('actual', style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkMute)),
                        SizedBox(width: 8),
                        Text('·', style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight)),
                        SizedBox(width: 8),
                        Text('90% target', style: TextStyle(fontFamily: SW.mono, fontSize: 12, color: SW.inkMute)),
                      ],
                    ),
                    Text('FSRS · STABILITY 18.4d', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.2)),
                  ],
                ),
              ),

              // Chart
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
                child: AspectRatio(
                  aspectRatio: 320 / 180,
                  child: CustomPaint(
                    painter: RetentionChartPainter(),
                  ),
                ),
              ),

              // Footnote
              const Padding(
                padding: EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Text.rich(
                  TextSpan(
                    text: 'One missed recall at day 38, otherwise consistently above prediction. The scheduler will ',
                    style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12.5, color: SW.inkMute, height: 1.5),
                    children: [
                      TextSpan(text: 'stretch the next interval', style: TextStyle(color: SW.ink, fontStyle: FontStyle.normal, fontWeight: FontWeight.w500)),
                      TextSpan(text: ' automatically.'),
                    ],
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.fromLTRB(22, 20, 22, 0),
                child: Rule(),
              ),

              // Per-state stats
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Eyebrow('Across your deck · 全体'),
                    const SizedBox(height: 12),
                    ...[
                      {'k': 'New',      'jp': '新規', 'n': 8,  'acc': '—',    'bar': 0},
                      {'k': 'Learning', 'jp': '学習', 'n': 18, 'acc': '74%',  'bar': 74},
                      {'k': 'Review',   'jp': '復習', 'n': 185,'acc': '92%',  'bar': 92},
                      {'k': 'Burned',   'jp': '燃え', 'n': 7,  'acc': '—',    'bar': 100},
                    ].map((r) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(r['k'] as String, style: const TextStyle(fontFamily: SW.serif, fontSize: 13, color: SW.ink, fontWeight: FontWeight.w500)),
                                    const SizedBox(width: 4),
                                    Text(r['jp'] as String, style: const TextStyle(fontFamily: SW.serifJP, color: SW.inkMute, fontWeight: FontWeight.w400)),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text('${r['n']} cards', style: const TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.inkMute, letterSpacing: 0.4)),
                                    const SizedBox(width: 12),
                                    Text(r['acc'] as String, style: const TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.ink, fontWeight: FontWeight.w500, letterSpacing: 0.4)),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Stack(
                              children: [
                                Container(height: 2, color: SW.rule.withOpacity(0.5)),
                                FractionallySizedBox(
                                  widthFactor: (r['bar'] as int) / 100.0,
                                  child: Container(height: 2, color: SW.ink),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RetentionChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final W = size.width;
    final H = size.height;

    const F = 19/81;
    const C = -0.5;
    const S = 18.4;
    const tMax = 60.0;

    double x(double t) => (t / tMax) * W;
    double y(double r) => H - (r * (H - 20)) - 10;

    final predicted = List.generate(31, (i) {
      final t = (i / 30) * tMax;
      return {'t': t, 'r': pow(1 + F * t / S, C)};
    });

    final actuals = [
      {'t': 1.0,  'r': 0.99, 'miss': false},
      {'t': 4.0,  'r': 0.96, 'miss': false},
      {'t': 9.0,  'r': 0.93, 'miss': false},
      {'t': 12.0, 'r': 0.84, 'miss': false},
      {'t': 18.0, 'r': 0.91, 'miss': false},
      {'t': 26.0, 'r': 0.88, 'miss': false},
      {'t': 38.0, 'r': 0.74, 'miss': true},
      {'t': 52.0, 'r': 0.83, 'miss': false},
    ];

    final rulePaint = Paint()..color = SW.rule..strokeWidth = 0.5;
    
    // Draw Y grid
    for (final v in [0.5, 0.7, 0.9, 1.0]) {
      final yPos = y(v);
      if (v == 0.9) {
        canvas.drawLine(Offset(0, yPos), Offset(W, yPos), rulePaint);
      } else {
        _drawDashedLine(canvas, Offset(0, yPos), Offset(W, yPos), rulePaint);
      }
      _drawText(canvas, '${(v * 100).toInt()}%${v == 0.9 ? '  ← target' : ''}', Offset(0, yPos - 12), fontSize: 9, color: v == 0.9 ? SW.ink : SW.inkLight);
    }

    // Draw X ticks
    for (final d in [7.0, 14.0, 28.0, 56.0]) {
      final xPos = x(d);
      canvas.drawLine(Offset(xPos, H - 12), Offset(xPos, H - 6), rulePaint);
      _drawText(canvas, '${d.toInt()}d', Offset(xPos, H - 1), fontSize: 9, color: SW.inkLight, align: TextAlign.center);
    }

    // Predicted curve (dashed)
    final predPath = Path();
    for (int i = 0; i < predicted.length; i++) {
      final p = predicted[i];
      final pt = Offset(x(p['t'] as double), y(p['r'] as double));
      if (i == 0) predPath.moveTo(pt.dx, pt.dy);
      else predPath.lineTo(pt.dx, pt.dy);
    }
    final predPaint = Paint()..color = SW.inkMute..strokeWidth = 1.0..style = PaintingStyle.stroke;
    _drawDashedPath(canvas, predPath, predPaint);

    // Shaded gap
    final shadePath = Path();
    for (int i = 0; i < actuals.length; i++) {
      final a = actuals[i];
      final pt = Offset(x(a['t'] as double), y(a['r'] as double));
      if (i == 0) shadePath.moveTo(pt.dx, pt.dy);
      else shadePath.lineTo(pt.dx, pt.dy);
    }
    final lastActualT = actuals.last['t'] as double;
    for (int i = predicted.length - 1; i >= 0; i--) {
      final p = predicted[i];
      final pt = p['t'] as double;
      if (pt <= lastActualT) {
        shadePath.lineTo(x(pt), y(p['r'] as double));
      }
    }
    shadePath.close();
    canvas.drawPath(shadePath, Paint()..color = SW.ink.withOpacity(0.06)..style = PaintingStyle.fill);

    // Actual line
    final actPath = Path();
    for (int i = 0; i < actuals.length; i++) {
      final a = actuals[i];
      final pt = Offset(x(a['t'] as double), y(a['r'] as double));
      if (i == 0) actPath.moveTo(pt.dx, pt.dy);
      else actPath.lineTo(pt.dx, pt.dy);
    }
    canvas.drawPath(actPath, Paint()..color = SW.ink..strokeWidth = 1.6..style = PaintingStyle.stroke..strokeJoin = StrokeJoin.round);

    // Actual points
    for (final a in actuals) {
      final pt = Offset(x(a['t'] as double), y(a['r'] as double));
      final isMiss = a['miss'] as bool;
      canvas.drawCircle(pt, 3, Paint()..color = isMiss ? SW.shu : SW.paper..style = PaintingStyle.fill);
      canvas.drawCircle(pt, 3, Paint()..color = isMiss ? SW.shu : SW.ink..strokeWidth = 1.4..style = PaintingStyle.stroke);
    }

    // Legend
    canvas.save();
    canvas.translate(W - 110, 14);
    canvas.drawLine(const Offset(0, 6), const Offset(14, 6), Paint()..color = SW.ink..strokeWidth = 1.4);
    _drawText(canvas, 'YOUR RECALL', const Offset(18, -1), fontSize: 9, color: SW.ink);
    _drawDashedLine(canvas, const Offset(0, 20), const Offset(14, 20), Paint()..color = SW.inkMute..strokeWidth = 1.0);
    _drawText(canvas, 'FSRS R(t)', const Offset(18, 13), fontSize: 9, color: SW.inkMute);
    canvas.restore();
  }

  void _drawDashedLine(Canvas canvas, Offset p1, Offset p2, Paint paint) {
    final path = Path()..moveTo(p1.dx, p1.dy)..lineTo(p2.dx, p2.dy);
    _drawDashedPath(canvas, path, paint);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    const dashWidth = 4.0;
    const dashSpace = 4.0;
    double distance = 0.0;
    for (PathMetric pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        canvas.drawPath(
          pathMetric.extractPath(distance, distance + dashWidth),
          paint,
        );
        distance += dashWidth;
        distance += dashSpace;
      }
    }
  }

  void _drawText(Canvas canvas, String text, Offset offset, {double fontSize = 10, Color color = Colors.black, TextAlign align = TextAlign.left}) {
    final span = TextSpan(style: TextStyle(color: color, fontSize: fontSize, fontFamily: SW.mono, letterSpacing: 0.6), text: text);
    final tp = TextPainter(text: span, textAlign: align, textDirection: TextDirection.ltr);
    tp.layout();
    if (align == TextAlign.center) {
      tp.paint(canvas, Offset(offset.dx - tp.width / 2, offset.dy));
    } else {
      tp.paint(canvas, offset);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


class StatsLeeches extends StatelessWidget {
  const StatsLeeches({super.key});

  @override
  Widget build(BuildContext context) {
    final leeches = [
      {'k': '錆',   'r': 'さび',   'en': 'rust',           'miss': 7, 'streak': 1, 'score': 7.00, 'since': '4 weeks'},
      {'k': '癌',   'r': 'がん',   'en': 'cancer',         'miss': 5, 'streak': 2, 'score': 2.50, 'since': '3 weeks'},
      {'k': '譲る', 'r': 'ゆずる', 'en': 'to yield, defer', 'miss': 4, 'streak': 2, 'score': 2.00, 'since': '2 weeks'},
      {'k': '薦める', 'r': 'すすめる', 'en': 'to recommend', 'miss': 4, 'streak': 3, 'score': 1.33, 'since': '10 days'},
      {'k': '柔らかい', 'r': 'やわらかい', 'en': 'soft',    'miss': 3, 'streak': 2, 'score': 1.50, 'since': '8 days'},
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Bar
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      child: const Text('‹ Progress', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                    ),
                    const Eyebrow('Leeches · 難敵', color: SW.ink),
                    const Text('Filter', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                  ],
                ),
              ),

              // Hero
              const Padding(
                padding: EdgeInsets.fromLTRB(22, 24, 22, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hanko('難', size: 72, tilt: -7, fontSize: 36),
                    SizedBox(width: 18),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Eyebrow('Seven cards · seven small frustrations'),
                            SizedBox(height: 8),
                            Text(
                              'These keep slipping the net.\nA mnemonic might help.',
                              style: TextStyle(fontFamily: SW.serif, fontSize: 22, color: SW.ink, fontWeight: FontWeight.w500, height: 1.2, letterSpacing: -0.1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Score formula footnote
              Container(
                margin: const EdgeInsets.fromLTRB(22, 20, 22, 0),
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: SW.rule), // Normal border (dashed is not natively supported easily without CustomPaint)
                  color: SW.glass,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          text: 'A leech is any card whose ',
                          style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12.5, color: SW.inkMute, height: 1.45),
                          children: [
                            TextSpan(text: 'misses ÷ streak ≥ 1.5', style: TextStyle(fontFamily: SW.mono, color: SW.ink, fontStyle: FontStyle.normal)),
                            TextSpan(text: '.'),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('THRESHOLD', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 1.0)),
                        Text('1.50', style: TextStyle(fontFamily: SW.serif, fontSize: 18, color: SW.ink, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
              ),

              // Leech list
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
                child: Column(
                  children: leeches.asMap().entries.map((entry) {
                    final i = entry.key;
                    final l = entry.value;
                    final keyLen = (l['k'] as String).length;

                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: const BoxDecoration(
                        border: Border(bottom: BorderSide(color: SW.rule)),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 70,
                            child: Row(
                              children: [
                                Text(l['k'] as String, style: TextStyle(fontFamily: SW.serifJP, fontSize: keyLen == 1 ? 28 : 16, color: SW.ink, height: 1.0, fontWeight: FontWeight.w500)),
                                if (i == 0) ...[
                                  const SizedBox(width: 8),
                                  const Hanko('難', size: 20, tilt: -10, fontSize: 10),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l['r'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 12, color: SW.inkMute, letterSpacing: 0.6)),
                                const SizedBox(height: 2),
                                Text(l['en'] as String, style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkSoft)),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(text: '${l['miss']}', style: const TextStyle(color: SW.shu)),
                                          const TextSpan(text: '× MISSED'),
                                        ],
                                      ),
                                      style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 0.4),
                                    ),
                                    const SizedBox(width: 10),
                                    Text('· STREAK ${l['streak']}', style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 0.4)),
                                    const SizedBox(width: 10),
                                    Text('· ${l['since']}', style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 0.4)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 70,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text((l['score'] as double).toStringAsFixed(2), style: TextStyle(fontFamily: SW.serif, fontSize: 22, color: (l['score'] as double) >= 3 ? SW.shu : SW.ink, fontWeight: FontWeight.w500)),
                                const Text('SCORE', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkLight, letterSpacing: 1.0)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),

              // Prescription strip
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Eyebrow('Suggestions · 対策'),
                    const SizedBox(height: 10),
                    ...[
                      {'k': '訓', 'en': 'Drill these in a focused 7-card session', 'sub': '~3 min · uses no hearts'},
                      {'k': '記', 'en': 'Generate mnemonic stories with AI',       'sub': 'unlimited for Master · costs 1 mine'},
                      {'k': '休', 'en': 'Suspend & relearn later',                 'sub': 'pause the bleeding for stubborn cards'},
                    ].map((s) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: SW.rule),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border.all(color: SW.rule),
                              ),
                              child: Text(s['k'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 18, color: SW.ink)),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(s['en'] as String, style: const TextStyle(fontFamily: SW.serif, fontSize: 13, color: SW.ink, fontWeight: FontWeight.w500)),
                                  const SizedBox(height: 2),
                                  Text(s['sub'] as String, style: const TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Text('→', style: TextStyle(fontFamily: SW.sans, fontSize: 14, color: SW.inkMute)),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
