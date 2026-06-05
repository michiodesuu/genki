import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/sw_theme.dart';

class StepFrame extends StatelessWidget {
  final int step;
  final int total;
  final String jpHeading;
  final String enHeading;
  final String? sub;
  final Widget child;
  final String cta;
  final bool ctaDisabled;
  final String? secondary;
  final bool hideBack;
  final VoidCallback onCta;

  const StepFrame({
    super.key,
    required this.step,
    required this.total,
    required this.jpHeading,
    required this.enHeading,
    this.sub,
    required this.child,
    this.cta = 'Continue · 進む',
    this.ctaDisabled = false,
    this.secondary,
    this.hideBack = false,
    required this.onCta,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // top bar
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: hideBack ? null : () => context.pop(),
                    child: Text('‹ Back', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: hideBack ? Colors.transparent : SW.inkMute)),
                  ),
                  Text('${step.toString().padLeft(2, '0')} / ${total.toString().padLeft(2, '0')}', 
                    style: const TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.inkMute, letterSpacing: 1.6)),
                  const SizedBox(width: 30),
                ],
              ),
            ),

            // progress hairlines
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
              child: Row(
                children: List.generate(total, (i) => Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: i < total - 1 ? 4 : 0),
                    height: 1.5,
                    color: i < step ? SW.ink : SW.ruleSoft,
                  )
                )),
              ),
            ),

            // heading
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 38, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(jpHeading, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: SW.inkMute, letterSpacing: 1.8)),
                  const SizedBox(height: 10),
                  Text(enHeading, style: const TextStyle(fontFamily: SW.serif, fontSize: 30, color: SW.ink, height: 1.18, fontWeight: FontWeight.w500, letterSpacing: -0.1)),
                  if (sub != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(sub!, style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 14, color: SW.inkMute)),
                    ),
                ],
              ),
            ),

            // content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: child,
              ),
            ),

            // CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: Column(
                children: [
                  Opacity(
                    opacity: ctaDisabled ? 0.32 : 1.0,
                    child: PillBtn(
                      primary: true,
                      onTap: ctaDisabled ? null : onCta,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(cta),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward_ios, size: 10, color: SW.paper),
                        ],
                      ),
                    ),
                  ),
                  if (secondary != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Text(secondary!, textAlign: TextAlign.center, style: const TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute)),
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

class RadioRow extends StatelessWidget {
  final String jp;
  final String en;
  final String? meta;
  final bool selected;
  final bool last;

  const RadioRow({super.key, required this.jp, required this.en, this.meta, this.selected = false, this.last = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 4),
      decoration: BoxDecoration(
        border: last ? null : const Border(bottom: BorderSide(color: SW.rule)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 18, height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? SW.shu : Colors.transparent,
              border: Border.all(color: selected ? SW.shu : SW.ink),
              boxShadow: selected ? [const BoxShadow(color: SW.paper, spreadRadius: -3.5)] : null,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(en, style: const TextStyle(fontFamily: SW.serif, fontSize: 17, color: SW.ink, fontWeight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(jp, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: SW.inkMute)),
              ],
            ),
          ),
          if (meta != null)
            Text(meta!, style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 0.8)),
        ],
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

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
                // top wordmark
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: const [
                          Text('簡単', style: TextStyle(fontFamily: SW.serifJP, fontWeight: FontWeight.w600, fontSize: 22, color: SW.ink, letterSpacing: 0.4)),
                          SizedBox(width: 5),
                          Text('KANTAN.JP', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.8)),
                        ],
                      ),
                      Container(
                        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
                        child: const Text('Sign in', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute, letterSpacing: 0.6)),
                      ),
                    ],
                  ),
                ),

                // hero block
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            const Text('簡\n単', style: TextStyle(fontFamily: SW.serifJP, fontSize: 160, height: 0.86, color: SW.ink, fontWeight: FontWeight.w400)),
                            const Positioned(right: -20, top: 20, child: Hanko('朱', size: 58, tilt: -6)),
                          ],
                        ),
                        const SizedBox(height: 32),
                        const Eyebrow('A learning practice · est. 2026'),
                        const SizedBox(height: 14),
                        const Text('Japanese,\none quiet\ncard at a time.', style: TextStyle(fontFamily: SW.serif, fontSize: 38, height: 1.1, color: SW.ink, fontWeight: FontWeight.w500, letterSpacing: -0.15)),
                        const SizedBox(height: 16),
                        const Text('Spaced repetition, comprehensible input, and a knowledge graph — none of which you have to think about.', 
                          style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 15, color: SW.inkMute, height: 1.5)),
                      ],
                    ),
                  ),
                ),

                // CTAs
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: Column(
                    children: [
                      PillBtn(
                        primary: true,
                        onTap: () => context.go('/onboarding/name'),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text('はじめる · Begin'),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward_ios, size: 10, color: SW.paper),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text('Free forever for the first three levels', textAlign: TextAlign.center, style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight, letterSpacing: 0.4)),
                    ],
                  ),
                ),
              ],
            ),
            const Positioned(right: 24, top: 110, child: VertLabel('はじめまして', size: 11)),
          ],
        ),
      ),
    );
  }
}

class NameScreen extends StatelessWidget {
  const NameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StepFrame(
      step: 1, total: 5, hideBack: true,
      jpHeading: 'お名前は何ですか',
      enHeading: 'What should we call you?',
      sub: 'It\'s how the app will greet you each morning.',
      onCta: () => context.go('/onboarding/age'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(bottom: 12),
                decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.ink))),
                child: const Text('Yuzu', style: TextStyle(fontFamily: SW.serif, fontSize: 34, color: SW.ink, fontWeight: FontWeight.w500, height: 1, letterSpacing: -0.1)),
              ),
              Positioned(left: 70, top: 0, child: Container(width: 1.5, height: 36, color: SW.shu)),
              const Positioned(right: 0, bottom: 16, child: Text('4 / 30', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 1.0))),
            ],
          ),
          const SizedBox(height: 12),
          const Text('柚 — a name your future self will read out loud.', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute)),
          const SizedBox(height: 28),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: ['Yuzu', 'Ren', 'Ami', 'Kai', 'Mei', 'Use my Apple ID'].asMap().entries.map((e) {
              final i = e.key;
              final s = e.value;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: i == 0 ? const Color(0x0A1A1714) : Colors.transparent,
                  border: Border.all(color: i == 0 ? SW.ink : SW.rule),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(s, style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: i == 0 ? SW.ink : SW.inkMute)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class AgeScreen extends StatelessWidget {
  const AgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StepFrame(
      step: 2, total: 5,
      jpHeading: '年齢層',
      enHeading: 'How old are you?',
      sub: 'So we pace reviews to fit your day, not someone else\'s.',
      onCta: () => context.go('/onboarding/goal'),
      child: ListView(
        children: const [
          RadioRow(en: 'Under 18', jp: '十代', meta: 'U18'),
          RadioRow(en: '18 – 24', jp: '二十代前半', meta: 'YOUNG'),
          RadioRow(en: '25 – 34', jp: '二十・三十代', meta: 'ADULT', selected: true),
          RadioRow(en: '35 – 44', jp: '三十・四十代', meta: 'MID'),
          RadioRow(en: '45 and over', jp: '四十五歳以上', meta: 'SENIOR', last: true),
        ],
      ),
    );
  }
}

class GoalScreen extends StatelessWidget {
  const GoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final goals = [
      {'k': '漫', 'en': 'Anime & manga', 'jp': 'アニメ・漫画', 'sel': true},
      {'k': '旅', 'en': 'Travel to Japan', 'jp': '日本へ旅行', 'sel': false},
      {'k': '業', 'en': 'Career & work', 'jp': '仕事のため', 'sel': false},
      {'k': '試', 'en': 'Pass the JLPT', 'jp': '能力試験', 'sel': false},
      {'k': '脳', 'en': 'Brain training', 'jp': '脳トレ', 'sel': false},
    ];

    return StepFrame(
      step: 3, total: 5,
      jpHeading: '学ぶ理由',
      enHeading: 'Why are you learning Japanese?',
      sub: 'Sentences and example texts will be tuned to this.',
      onCta: () => context.go('/onboarding/experience'),
      child: ListView.builder(
        itemCount: goals.length,
        itemBuilder: (ctx, i) {
          final g = goals[i];
          final sel = g['sel'] as bool;
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
            decoration: BoxDecoration(border: i == 0 ? null : const Border(top: BorderSide(color: SW.rule))),
            child: Row(
              children: [
                SizedBox(
                  width: 52, height: 52,
                  child: Center(child: Text(g['k'] as String, style: TextStyle(fontFamily: SW.serifJP, fontSize: 38, color: sel ? SW.shu : SW.ink, height: 1))),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(g['en'] as String, style: const TextStyle(fontFamily: SW.serif, fontSize: 17, color: SW.ink, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 2),
                      Text(g['jp'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: SW.inkMute)),
                    ],
                  ),
                ),
                if (sel)
                  const Hanko('選', size: 36, tilt: -4, fontSize: 18),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final levels = [
      {'en': 'Complete beginner', 'jp': '初心者', 'bars': 1, 'sub': 'I don\'t know any kana yet.', 'sel': false},
      {'en': 'I know some kana', 'jp': '仮名既習', 'bars': 2, 'sub': 'Hiragana and katakana feel familiar.', 'sel': true},
      {'en': 'JLPT N5 or higher', 'jp': '中級以上', 'bars': 4, 'sub': 'Levels 1 – 5 will be auto-mastered.', 'sel': false},
    ];

    return StepFrame(
      step: 4, total: 5,
      jpHeading: '今の実力',
      enHeading: 'Where are you starting from?',
      sub: 'Honest answers mean fewer wasted reviews.',
      onCta: () => context.go('/onboarding/commitment'),
      child: ListView.separated(
        itemCount: levels.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (ctx, i) {
          final l = levels[i];
          final sel = l['sel'] as bool;
          final bars = l['bars'] as int;
          return Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: sel ? const Color(0x081A1714) : Colors.transparent,
              border: Border.all(color: sel ? SW.ink : SW.rule),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l['en'] as String, style: const TextStyle(fontFamily: SW.serif, fontSize: 17, color: SW.ink, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 2),
                        Text(l['jp'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: SW.inkMute)),
                      ],
                    ),
                    Row(
                      children: List.generate(5, (bi) => Container(
                        width: 10, height: 14,
                        margin: const EdgeInsets.only(left: 3),
                        color: bi < bars ? (sel ? SW.ink : SW.inkSoft) : SW.ruleSoft,
                      )),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(l['sub'] as String, style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute, height: 1.45)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class CommitmentScreen extends StatelessWidget {
  const CommitmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final times = [
      {'n': '5', 'jp': '五分', 'cards': '~12 cards', 'sub': 'Coffee-break daily.', 'sel': false},
      {'n': '15', 'jp': '十五分', 'cards': '~36 cards', 'sub': 'The sweet spot.', 'sel': true},
      {'n': '30', 'jp': '三十分', 'cards': '~72 cards', 'sub': 'Serious progress.', 'sel': false},
    ];

    return StepFrame(
      step: 5, total: 5,
      jpHeading: '一日の目標',
      enHeading: 'How much time per day?',
      sub: 'Five honest minutes beats thirty you\'ll never start.',
      cta: 'Personalize my path · 完了',
      onCta: () => context.go('/onboarding/personalizing'),
      child: Column(
        children: [
          Row(
            children: times.map((t) {
              final sel = t['sel'] as bool;
              return Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: t['n'] == '30' ? 0 : 8),
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  decoration: BoxDecoration(
                    color: sel ? const Color(0x081A1714) : Colors.transparent,
                    border: Border.all(color: sel ? SW.ink : SW.rule),
                  ),
                  child: Column(
                    children: [
                      Text(t['n'] as String, style: const TextStyle(fontFamily: SW.serif, fontSize: 44, color: SW.ink, height: 1, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 4),
                      Text('MIN · ${t['jp']}', style: const TextStyle(fontFamily: SW.sans, fontSize: 10, color: SW.inkMute, letterSpacing: 1.2)),
                      const SizedBox(height: 10),
                      Text(t['cards'] as String, style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 0.4)),
                      const SizedBox(height: 6),
                      Text(t['sub'] as String, textAlign: TextAlign.center, style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 11.5, color: SW.inkMute, height: 1.35)),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 28),
          const Rule(),
          const SizedBox(height: 18),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Eyebrow('Daily reminder'),
                  SizedBox(height: 8),
                  Text('A gentle nudge at 21:00', style: TextStyle(fontFamily: SW.serif, fontSize: 17, color: SW.ink, fontWeight: FontWeight.w500)),
                  SizedBox(height: 4),
                  Text('夜の九時に一度だけ', style: TextStyle(fontFamily: SW.serifJP, fontStyle: FontStyle.italic, fontSize: 12, color: SW.inkMute)),
                ],
              ),
              Container(
                width: 44, height: 26,
                decoration: BoxDecoration(color: SW.ink, borderRadius: BorderRadius.circular(999)),
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.all(3),
                child: Container(width: 20, height: 20, decoration: const BoxDecoration(color: SW.paper, shape: BoxShape.circle)),
              ),
            ],
          ),

          const SizedBox(height: 22),
          LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              return SizedBox(
                height: 28,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(left: 0, right: 0, top: 13, child: Container(height: 1, color: SW.rule)),
                    ...List.generate(17, (i) => Positioned(
                      left: (i / 16) * w, top: 9,
                      child: Container(width: 1, height: 9, color: SW.ruleSoft)
                    )),
                    Positioned(left: 0, top: 13, child: Container(width: w * (15/16), height: 1, color: SW.ink)),
                    Positioned(left: w * (15/16) - 8, top: 6, child: Container(
                      width: 16, height: 16,
                      decoration: BoxDecoration(color: SW.paper, shape: BoxShape.circle, border: Border.all(color: SW.ink, width: 1.5)),
                    )),
                  ],
                ),
              );
            }
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('06:00', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight)),
              Text('21:00', style: TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.ink, fontWeight: FontWeight.w500)),
              Text('22:00', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight)),
            ],
          ),
        ],
      ),
    );
  }
}


// ─────────────────────────────────────────────────────────────────────
// 06 — Personalizing loader
// ─────────────────────────────────────────────────────────────────────
class PersonalizingScreen extends StatelessWidget {
  const PersonalizingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: Column(
          children: [
            // Top progress
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  SizedBox(width: 30),
                  Text('05 / 05',
                      style: TextStyle(
                          fontFamily: SW.mono,
                          fontSize: 11,
                          color: SW.inkMute,
                          letterSpacing: 1.6)),
                  SizedBox(width: 30),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
              child: Row(
                children: List.generate(
                    5,
                    (i) => Expanded(
                        child: Container(
                            margin: EdgeInsets.only(right: i < 4 ? 4 : 0),
                            height: 1.5,
                            color: SW.ink))),
              ),
            ),

            // Hero
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Eyebrow('One moment, Yuzu'),
                    const SizedBox(height: 14),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(
                            fontFamily: SW.serif,
                            fontSize: 30,
                            color: SW.ink,
                            height: 1.2,
                            fontWeight: FontWeight.w500),
                        children: [
                          TextSpan(text: 'Stamping your\n'),
                          TextSpan(
                              text: 'manga-fluent',
                              style: TextStyle(color: SW.shu)),
                          TextSpan(text: ' path.'),
                        ],
                      ),
                    ),

                    // Stamps
                    Container(
                      margin: const EdgeInsets.only(top: 40),
                      height: 200,
                      width: double.infinity,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Faint paper card
                          Transform.translate(
                            offset: const Offset(0, -10),
                            child: Transform.rotate(
                              angle: -2 * 3.14159 / 180,
                              child: Container(
                                width: 220,
                                height: 160,
                                decoration: BoxDecoration(
                                  color: SW.glass,
                                  border: Border.all(color: SW.rule),
                                  boxShadow: const [
                                    BoxShadow(
                                        color: Color(0x0F1A1714),
                                        blurRadius: 24,
                                        offset: Offset(0, 8))
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Top paper card
                          Transform.translate(
                            offset: const Offset(0, -16),
                            child: Transform.rotate(
                              angle: 1.5 * 3.14159 / 180,
                              child: Container(
                                width: 220,
                                height: 160,
                                decoration: BoxDecoration(
                                  color: SW.paper,
                                  border: Border.all(color: SW.rule),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Text('個人化中…',
                                          style: TextStyle(
                                              fontFamily: SW.serifJP,
                                              fontSize: 13,
                                              color: SW.inkMute,
                                              letterSpacing: 1.2)),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16.0),
                                      child: Text(
                                          'Yuzu · 25 – 34 · 漫画\n15 min · 21:00',
                                          style: TextStyle(
                                              fontFamily: SW.serif,
                                              fontSize: 16,
                                              color: SW.ink,
                                              height: 1.4)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Stamps
                          const Positioned(
                              left: 40,
                              top: 30,
                              child:
                                  Hanko('初', size: 56, tilt: -8, fontSize: 26)),
                          const Positioned(
                              right: 60,
                              top: 80,
                              child:
                                  Hanko('道', size: 48, tilt: 5, fontSize: 22)),
                          const Positioned(
                              left: 100,
                              top: 130,
                              child:
                                  Hanko('始', size: 42, tilt: -3, fontSize: 20)),
                        ],
                      ),
                    ),

                    // Cycling caption
                    const SizedBox(height: 8),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(
                            fontFamily: SW.serif,
                            fontStyle: FontStyle.italic,
                            fontSize: 14,
                            color: SW.inkMute,
                            height: 1.5),
                        children: [
                          TextSpan(
                              text:
                                  'Building a knowledge graph of 1,200 kanji…\n'),
                          TextSpan(
                              text: 'tuning sentences for anime & manga…',
                              style: TextStyle(color: SW.inkLight)),
                        ],
                      ),
                    ),

                    // Progress hairline
                    const SizedBox(height: 28),
                    SizedBox(
                      width: 200,
                      height: 1,
                      child: Stack(
                        children: [
                          Container(color: SW.rule),
                          FractionallySizedBox(
                              widthFactor: 0.72,
                              child: Container(color: SW.ink)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('0:02 / 0:03',
                        style: TextStyle(
                            fontFamily: SW.mono,
                            fontSize: 10,
                            color: SW.inkLight,
                            letterSpacing: 1.8)),
                  ],
                ),
              ),
            ),

            // Bottom CTA
            Stack(
              alignment: Alignment.center,
              children: [
                const Positioned(
                    right: 24, top: -20, child: VertLabel('準備中', size: 10)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: PillBtn(
                    primary: true,
                    onTap: () => context.go('/onboarding/paywall'),
                    child: const Text('Continue · 次へ'),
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
// 07 — Paywall
// ─────────────────────────────────────────────────────────────────────
class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final features = [
      {'k': '読', 'en': 'All 60 levels', 'sub': 'Unlocked, not gated.'},
      {'k': '無', 'en': 'Unlimited reviews', 'sub': 'No 5-hearts ceiling.'},
      {'k': '採', 'en': 'AI card mining', 'sub': 'Mine any text, unlimited.'},
      {'k': '文', 'en': '∞ example sentences', 'sub': 'i+1 generated for you.'},
      {
        'k': '図',
        'en': 'Knowledge graph',
        'sub': 'See the why behind every kanji.'
      },
      {
        'k': '鈴',
        'en': 'Smart reminders',
        'sub': 'When you\'re likely to forget.'
      },
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: Column(
          children: [
            // Top: close + meta
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => context.go('/home'),
                    child: const Text('✕',
                        style: TextStyle(
                            fontFamily: SW.sans,
                            fontSize: 13,
                            color: SW.inkMute)),
                  ),
                  const Text('KANTAN · MASTER',
                      style: TextStyle(
                          fontFamily: SW.mono,
                          fontSize: 10,
                          color: SW.inkMute,
                          letterSpacing: 1.8)),
                  Container(
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: SW.rule)),
                    ),
                    child: const Text('Restore',
                        style: TextStyle(
                            fontFamily: SW.sans,
                            fontSize: 12,
                            color: SW.inkMute)),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Personalized headline
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Hanko('漫', size: 36, tilt: -6, fontSize: 18),
                            const SizedBox(height: 16),
                            RichText(
                              text: const TextSpan(
                                style: TextStyle(
                                    fontFamily: SW.serif,
                                    fontSize: 34,
                                    color: SW.ink,
                                    height: 1.12,
                                    fontWeight: FontWeight.w500),
                                children: [
                                  TextSpan(
                                      text:
                                          'Your manga-fluent\npath is ready,\n'),
                                  TextSpan(
                                      text: 'Yuzu',
                                      style: TextStyle(
                                          fontStyle: FontStyle.italic,
                                          color: SW.shu)),
                                  TextSpan(text: '.'),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Seven free days. Cancel any time. Less than a coffee a month.',
                              style: TextStyle(
                                  fontFamily: SW.serif,
                                  fontStyle: FontStyle.italic,
                                  fontSize: 14,
                                  color: SW.inkMute,
                                  height: 1.5),
                            ),
                          ],
                        ),
                        const Positioned(
                            right: 0,
                            top: 4,
                            child: VertLabel('体験版', size: 11)),
                      ],
                    ),
                  ),

                  // Price card
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: SW.glass,
                        border: Border.all(color: SW.ink),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Eyebrow('Annual master · 年間',
                                      color: SW.inkSoft),
                                  const SizedBox(height: 8),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.baseline,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: const [
                                      Text('\$59',
                                          style: TextStyle(
                                              fontFamily: SW.serif,
                                              fontSize: 44,
                                              fontWeight: FontWeight.w500,
                                              color: SW.ink,
                                              height: 1)),
                                      Text('.99',
                                          style: TextStyle(
                                              fontFamily: SW.serif,
                                              fontSize: 18,
                                              color: SW.inkMute)),
                                      SizedBox(width: 4),
                                      Text('/ year',
                                          style: TextStyle(
                                              fontFamily: SW.sans,
                                              fontSize: 12,
                                              color: SW.inkMute)),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                      '\$5 / mo · billed yearly · cancel any time',
                                      style: TextStyle(
                                          fontFamily: SW.mono,
                                          fontSize: 10.5,
                                          color: SW.inkLight,
                                          letterSpacing: 0.6)),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                    border: Border.all(color: SW.shu)),
                                child: const Text('SAVE 50%',
                                    style: TextStyle(
                                        fontFamily: SW.mono,
                                        fontSize: 10,
                                        color: SW.shu,
                                        letterSpacing: 1.4)),
                              ),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Rule(),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('7 days free',
                                      style: TextStyle(
                                          fontFamily: SW.serif,
                                          fontSize: 15,
                                          color: SW.ink,
                                          fontWeight: FontWeight.w500)),
                                  SizedBox(height: 2),
                                  Text('Then \$59.99 on June 2.',
                                      style: TextStyle(
                                          fontFamily: SW.sans,
                                          fontSize: 11,
                                          color: SW.inkMute)),
                                ],
                              ),
                              const Text('NO CHARGE TODAY',
                                  style: TextStyle(
                                      fontFamily: SW.mono,
                                      fontSize: 10,
                                      color: SW.inkMute,
                                      letterSpacing: 1.0)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Features — hairline grid
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 2.8,
                        crossAxisSpacing: 0,
                        mainAxisSpacing: 0,
                      ),
                      itemCount: features.length,
                      itemBuilder: (context, i) {
                        final f = features[i];
                        final isLeft = i % 2 == 0;
                        return Container(
                          padding: EdgeInsets.only(
                              top: 12,
                              bottom: 12,
                              left: isLeft ? 0 : 14,
                              right: isLeft ? 14 : 0),
                          decoration: BoxDecoration(
                            border: Border(
                              top: const BorderSide(color: SW.rule),
                              right: isLeft
                                  ? const BorderSide(color: SW.rule)
                                  : BorderSide.none,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(f['k']!,
                                  style: const TextStyle(
                                      fontFamily: SW.serifJP,
                                      fontSize: 22,
                                      color: SW.ink,
                                      height: 1.1)),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(f['en']!,
                                        style: const TextStyle(
                                            fontFamily: SW.serif,
                                            fontSize: 13,
                                            color: SW.ink,
                                            fontWeight: FontWeight.w500,
                                            height: 1.25)),
                                    const SizedBox(height: 2),
                                    Text(f['sub']!,
                                        style: const TextStyle(
                                            fontFamily: SW.sans,
                                            fontSize: 10.5,
                                            color: SW.inkLight,
                                            height: 1.3)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  // Testimonial
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Hanko('声', size: 40, tilt: 3, fontSize: 20),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                '"Six months in, I read my first volume of Yotsuba without a dictionary. The graded reader made it feel inevitable."',
                                style: TextStyle(
                                    fontFamily: SW.serif,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 14,
                                    color: SW.inkSoft,
                                    height: 1.5),
                              ),
                              SizedBox(height: 6),
                              Text('ML · annual master, day 184',
                                  style: TextStyle(
                                      fontFamily: SW.sans,
                                      fontSize: 11,
                                      color: SW.inkLight,
                                      letterSpacing: 0.4)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Bottom CTAs
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: Column(
                children: [
                  PillBtn(
                    primary: true,
                    onTap: () => context.go('/home'),
                    child: const Text('Start 7-day free trial'),
                  ),
                  const SizedBox(height: 14),
                  GestureDetector(
                    onTap: () => context.go('/home'),
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(
                            fontFamily: SW.sans,
                            fontSize: 12,
                            color: SW.inkMute),
                        children: [
                          TextSpan(text: 'Maybe later · '),
                          TextSpan(
                              text: 'continue free, levels 1 – 3',
                              style: TextStyle(
                                  decoration: TextDecoration.underline,
                                  decorationColor: SW.rule)),
                        ],
                      ),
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
