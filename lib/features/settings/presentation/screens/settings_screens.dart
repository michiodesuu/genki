import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/sw_theme.dart';

// ─────────────────────────────────────────────────────────────────────
// Shared atoms for Settings
// ─────────────────────────────────────────────────────────────────────
class SetSectionHeader extends StatelessWidget {
  final String jp;
  final String en;
  final String? meta;
  
  const SetSectionHeader({super.key, required this.jp, required this.en, this.meta});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Eyebrow(en),
              const SizedBox(width: 6),
              Text('· $jp', style: const TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: SW.inkLight)),
            ],
          ),
          if (meta != null)
            Text(meta!, style: const TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.2)),
        ],
      ),
    );
  }
}

class NavRow extends StatelessWidget {
  final String k;
  final String label;
  final String? value;
  final String? sub;
  final bool last;
  final bool danger;
  final VoidCallback? onClick;

  const NavRow({
    super.key,
    required this.k,
    required this.label,
    this.value,
    this.sub,
    this.last = false,
    this.danger = false,
    this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        decoration: BoxDecoration(
          border: last ? null : const Border(bottom: BorderSide(color: SW.rule)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 30, height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(border: Border.all(color: SW.rule)),
              child: Text(k, style: TextStyle(fontFamily: SW.serifJP, fontSize: 18, color: danger ? SW.shu : SW.ink)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(fontFamily: SW.serif, fontSize: 14.5, color: danger ? SW.shu : SW.ink, fontWeight: FontWeight.w500, height: 1.2)),
                  if (sub != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(sub!, style: const TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight, height: 1.35)),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Row(
              children: [
                if (value != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(value!, style: const TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.inkMute, letterSpacing: 0.4)),
                  ),
                const Text('›', style: TextStyle(fontFamily: SW.sans, fontSize: 14, color: SW.inkLight)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ToggleRow extends StatelessWidget {
  final String label;
  final String jp;
  final bool on;

  const ToggleRow({super.key, required this.label, required this.jp, required this.on});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.ink, fontWeight: FontWeight.w500)),
              const SizedBox(height: 2),
              Text(jp, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: SW.inkMute)),
            ],
          ),
          CupertinoSwitch(
            value: on,
            onChanged: (v) {},
            activeColor: SW.ink,
          ),
        ],
      ),
    );
  }
}

class IdentityCard extends StatelessWidget {
  final bool inline;
  const IdentityCard({super.key, this.inline = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: inline ? EdgeInsets.zero : const EdgeInsets.fromLTRB(22, 14, 22, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: SW.glass,
        border: Border.all(color: SW.rule),
        boxShadow: const [BoxShadow(color: Colors.transparent)],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64, height: 64,
                decoration: BoxDecoration(
                  color: SW.ink,
                  shape: BoxShape.circle,
                  border: Border.all(color: SW.paper, width: 2),
                  boxShadow: const [BoxShadow(color: SW.ink, spreadRadius: 1.5)],
                ),
                alignment: Alignment.center,
                child: const Text('柚', style: TextStyle(fontFamily: SW.serifJP, fontSize: 32, fontWeight: FontWeight.w500, color: SW.paper)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: const [
                          Text('Yuzu', style: TextStyle(fontFamily: SW.serif, fontSize: 22, color: SW.ink, fontWeight: FontWeight.w500, letterSpacing: -0.1)),
                          SizedBox(width: 8),
                          Text('柚 · ゆず', style: TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: SW.inkMute)),
                        ],
                      ),
                      const SizedBox(height: 2),
                      const Text('yuzu@kantan.jp · joined Dec 4, 2025', style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(border: Border.all(color: SW.shu)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text('達人', style: TextStyle(fontFamily: SW.serifJP, fontSize: 12, color: SW.shu)),
                            SizedBox(width: 6),
                            Text('MASTER · ANNUAL', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.shu, letterSpacing: 1.4)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Transform.scale(scaleX: 1.15, child: const Rule()),
          ),
          Row(
            children: [
              _buildStat('Lvl', '12', 'of 60', false),
              _buildStat('Day streak', '34', '+2 grace', true),
              _buildStat('Cards', '218', '142 mastered', true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String k, String v, String sub, bool borderLeft) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          border: borderLeft ? const Border(left: BorderSide(color: SW.rule)) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(k.toUpperCase(), style: const TextStyle(fontFamily: SW.sans, fontSize: 9, color: SW.inkLight, letterSpacing: 1.4)),
            const SizedBox(height: 4),
            Text(v, style: const TextStyle(fontFamily: SW.serif, fontSize: 20, color: SW.ink, fontWeight: FontWeight.w500, letterSpacing: -0.2)),
            const SizedBox(height: 2),
            Text(sub, style: const TextStyle(fontFamily: SW.sans, fontSize: 10, color: SW.inkLight)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 01 — Settings hub
// ─────────────────────────────────────────────────────────────────────
class SettingsHubScreen extends StatelessWidget {
  const SettingsHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => context.go('/home'), child: const Text('‹ Home', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                  const Eyebrow('Settings · 設定'),
                  GestureDetector(onTap: () => context.go('/home'), child: const Text('Done', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                ],
              ),
            ),
            const IdentityCard(),

            const SetSectionHeader(en: 'Account', jp: 'アカウント'),
            NavRow(k: '人', label: 'Profile', sub: 'Name, goal, experience level', onClick: () => context.go('/settings/profile')),
            NavRow(k: '達', label: 'Subscription', value: 'Master', sub: 'Annual · renews Dec 4', last: true, onClick: () => context.go('/settings/subscription')),

            const SetSectionHeader(en: 'Learning', jp: '学習'),
            NavRow(k: '練', label: 'Review preferences', value: 'FSRS · 90%', sub: 'SRS engine, retention target, limits', onClick: () => context.go('/settings/review-prefs')),
            NavRow(k: '鈴', label: 'Notifications', value: '21:00', sub: 'Daily reminder · streak risk', last: true, onClick: () => context.go('/settings/notifications')),

            const SetSectionHeader(en: 'App', jp: 'アプリ'),
            NavRow(k: '紙', label: 'Appearance', value: 'Washi', sub: 'Theme · paper tone · font', onClick: () => context.go('/settings/appearance')),
            NavRow(k: '鍵', label: 'Privacy & security', sub: 'Face ID · data export · connected devices', onClick: () => context.go('/settings/privacy')),
            NavRow(k: '本', label: 'About', value: 'v 2.4.0', sub: 'Credits · legal · feedback', last: true, onClick: () => context.go('/settings/about')),

            const SizedBox(height: 18),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 22), child: Rule()),
            NavRow(k: '出', label: 'Sign out · 退出', sub: 'Yuzu · yuzu@kantan.jp', last: true, danger: true, onClick: () => context.go('/onboarding/welcome')),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('簡単', style: TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: SW.inkLight, letterSpacing: 0.6)),
                  SizedBox(width: 6),
                  Text('KANTAN.JP · v2.4.0 · 2026', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 1.2)),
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
// 02 — Account / Edit profile
// ─────────────────────────────────────────────────────────────────────
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fields = [
      {'k': '名', 'label': 'Display name', 'jp': '名前', 'value': 'Yuzu', 'meta': null},
      {'k': '凡', 'label': 'Pronounced', 'jp': '読み方', 'value': 'YOO-zoo · 柚', 'meta': null},
      {'k': '電', 'label': 'Email', 'jp': '電子', 'value': 'yuzu@kantan.jp', 'meta': 'verified ✓'},
      {'k': '鍵', 'label': 'Password', 'jp': '暗証', 'value': '••••••••', 'meta': 'changed 30d ago'},
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('‹ Settings', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                  const Eyebrow('Profile · 個人'),
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('Save', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.ink, fontWeight: FontWeight.w500))),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 96, height: 96,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 96, height: 96,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle, color: SW.ink,
                            border: Border.all(color: SW.paper, width: 2),
                            boxShadow: const [
                              BoxShadow(color: SW.ink, spreadRadius: 1.5),
                              BoxShadow(color: Color(0x141A1714), blurRadius: 24, offset: Offset(0, 12))
                            ],
                          ),
                          alignment: Alignment.center,
                          child: const Text('柚', style: TextStyle(fontFamily: SW.serifJP, fontSize: 48, fontWeight: FontWeight.w500, color: SW.paper)),
                        ),
                        Positioned(
                          bottom: -2, right: -2,
                          child: Container(
                            width: 28, height: 28,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: SW.paper, border: Border.all(color: SW.ink, width: 1.5)),
                            alignment: Alignment.center,
                            child: const Text('筆', style: TextStyle(fontFamily: SW.serifJP, fontSize: 14, color: SW.ink)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.only(bottom: 1),
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.ink))),
                    child: const Text('Pick a kanji · 字を選ぶ', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.ink)),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 0),
              child: Column(
                children: fields.map((f) => Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
                  child: Row(
                    children: [
                      Container(
                        width: 30, height: 30,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(border: Border.all(color: SW.rule)),
                        child: Text(f['k'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 16, color: SW.ink)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(text: '${f['label']} · ', style: const TextStyle(fontFamily: SW.sans, fontSize: 12, fontWeight: FontWeight.w600, color: SW.inkLight, letterSpacing: 1.2)),
                                  TextSpan(text: f['jp'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 12, color: SW.inkMute)),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(f['value'] as String, style: const TextStyle(fontFamily: SW.serif, fontSize: 15, color: SW.ink, fontWeight: FontWeight.w500)),
                                if (f['meta'] != null)
                                  Text(f['meta'] as String, style: const TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkLight, letterSpacing: 1.0)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )).toList(),
              ),
            ),

            const SetSectionHeader(en: 'Learner context', jp: '学習者像', meta: 'FROM ONBOARDING'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: const [
                  NavRow(k: '目', label: 'Goal', value: 'Anime & manga', sub: 'Sentences will favor casual register'),
                  NavRow(k: '級', label: 'Starting level', value: 'Some kana', sub: 'Levels 1 – 5 auto-mastered'),
                  NavRow(k: '刻', label: 'Daily commitment', value: '15 min · 21:00', sub: 'Reminder hour and target', last: true),
                ],
              ),
            ),

            const SizedBox(height: 18),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 22), child: Rule()),
            const NavRow(k: '削', label: 'Delete account · 削除', sub: 'Permanent · cannot be undone', last: true, danger: true),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 03 — Subscription
// ─────────────────────────────────────────────────────────────────────
class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('‹ Settings', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                  const Eyebrow('Master · 達人'),
                  const Text('Help', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(border: Border.all(color: SW.ink), color: SW.paper),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Eyebrow('Active plan · 現行', color: SW.shu),
                        const SizedBox(height: 8),
                        const Text('Annual Master', style: TextStyle(fontFamily: SW.serif, fontSize: 28, color: SW.ink, fontWeight: FontWeight.w500, height: 1.18)),
                        const SizedBox(height: 4),
                        const Text('All levels, unlimited everything, since Dec 4.', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute)),
                        Padding(padding: const EdgeInsets.symmetric(vertical: 16), child: Transform(transform: Matrix4.identity()..scale(1.15), child: const Rule())),
                        Row(
                          children: [
                            _buildPlanStat('\$59.99', 'per year', 'next: Dec 4, 2026', false),
                            _buildPlanStat('184', 'days remaining', 'on this term', true),
                            _buildPlanStat('\$0.16', 'per day', 'less than coffee', true),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Positioned(top: -10, right: 14, child: Hanko('達', size: 40, tilt: -5, fontSize: 20)),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Your benefits', jp: '特典', meta: 'UNLIMITED · 無制限'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  _buildBenefitRow('読', 'All 60 levels', 'fully unlocked', '12 / 60 reached', false),
                  _buildBenefitRow('無', 'Unlimited reviews', 'no hearts ceiling', '3,842 this year', false),
                  _buildBenefitRow('採', 'Unlimited mining', 'AI card extraction', '218 cards mined', false),
                  _buildBenefitRow('文', '∞ example sentences', 'i+1 GraphRAG', '1,920 generated', true),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  border: Border.all(color: SW.shu, style: BorderStyle.solid),
                  color: const Color(0x0AB73A2A),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Eyebrow('One-time · 一生分', color: SW.shu),
                        SizedBox(height: 4),
                        Text('Switch to Lifetime · \$299', style: TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.ink, fontWeight: FontWeight.w500)),
                        SizedBox(height: 2),
                        Text('Break-even at year 5 · pay once, study forever', style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkMute)),
                      ],
                    ),
                    const Text('→', style: TextStyle(fontFamily: SW.sans, fontSize: 16, color: SW.shu)),
                  ],
                ),
              ),
            ),

            const SetSectionHeader(en: 'Manage', jp: '管理'),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  NavRow(k: '替', label: 'Switch to monthly', sub: '\$9.99/mo · cancel any time'),
                  NavRow(k: '鈴', label: 'Restore purchase', sub: 'If you upgraded on another device'),
                  NavRow(k: '領', label: 'Billing history', value: '11 invoices'),
                  NavRow(k: '止', label: 'Cancel subscription', sub: 'Continues until Dec 4, 2026', last: true),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanStat(String v, String k, String sub, bool borderLeft) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(border: borderLeft ? const Border(left: BorderSide(color: SW.rule)) : null),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(v, style: const TextStyle(fontFamily: SW.serif, fontSize: 18, color: SW.ink, fontWeight: FontWeight.w500, letterSpacing: -0.1)),
            const SizedBox(height: 4),
            Text(k, style: const TextStyle(fontFamily: SW.sans, fontSize: 10, color: SW.inkMute, letterSpacing: 0.4)),
            const SizedBox(height: 2),
            Text(sub, style: const TextStyle(fontFamily: SW.sans, fontSize: 9.5, color: SW.inkLight)),
          ],
        ),
      ),
    );
  }

  Widget _buildBenefitRow(String k, String label, String sub, String used, bool last) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(border: last ? null : const Border(bottom: BorderSide(color: SW.rule))),
      child: Row(
        children: [
          Container(
            width: 28, height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(border: Border.all(color: SW.rule)),
            child: Text(k, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 14, color: SW.ink)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontFamily: SW.serif, fontSize: 13.5, color: SW.ink, fontWeight: FontWeight.w500)),
                const SizedBox(height: 1.5),
                Text(sub, style: const TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight)),
              ],
            ),
          ),
          Text(used, style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 0.6)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 04 — Privacy & security
// ─────────────────────────────────────────────────────────────────────
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final devices = [
      {'k': '今', 'en': 'iPhone 15 · this device', 'sub': 'Tokyo · just now', 'current': true},
      {'k': '机', 'en': 'MacBook Pro', 'sub': 'Tokyo · 4 hours ago', 'current': false},
      {'k': '帳', 'en': 'iPad mini', 'sub': 'Yokohama · 6 days ago', 'current': false},
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('‹ Settings', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                  const Eyebrow('Privacy · 安全'),
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('Done', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Hanko('密', size: 56, tilt: -4, fontSize: 28),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Eyebrow('Encrypted at rest · AES-256'),
                          SizedBox(height: 6),
                          Text('Your review history never leaves this device unencrypted.', style: TextStyle(fontFamily: SW.serif, fontSize: 17, color: SW.ink, fontWeight: FontWeight.w500, height: 1.3)),
                          SizedBox(height: 6),
                          Text('Keys live in iOS Keychain, gated by Face ID · sync uses SPKI-pinned TLS.', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12, color: SW.inkMute, height: 1.5)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Lock', jp: '施錠'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  const ToggleRow(label: 'Face ID on open', jp: '顔認証で開く', on: true),
                  const ToggleRow(label: 'Hide content in app switcher', jp: 'プレビュー隠す', on: true),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Auto-lock after', style: TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.ink, fontWeight: FontWeight.w500)),
                            SizedBox(height: 2),
                            Text('自動施錠', style: TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: SW.inkMute)),
                          ],
                        ),
                        Row(
                          children: ['immediately', '1m', '5m', '15m', 'never'].asMap().entries.map((e) {
                            final i = e.key;
                            final v = e.value;
                            final selected = i == 1;
                            return Container(
                              margin: const EdgeInsets.only(left: 3),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                              decoration: BoxDecoration(
                                color: selected ? SW.ink : Colors.transparent,
                                border: Border.all(color: selected ? SW.ink : SW.rule),
                              ),
                              child: Text(v, style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: selected ? SW.paper : SW.inkMute, letterSpacing: 0.6)),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Your data', jp: 'データ'),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  NavRow(k: '出', label: 'Export everything', value: 'JSON · 4.2 MB', sub: 'All cards, reviews, mined sources'),
                  NavRow(k: '入', label: 'Import from Anki', sub: '.apkg · cards arrive as new'),
                  NavRow(k: '掃', label: 'Clear AI sentence cache', value: '1,920 cached', sub: 'Frees ~80 MB · regenerated on demand', last: true),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Devices', jp: '端末', meta: '3 SIGNED IN'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: devices.asMap().entries.map((e) {
                  final i = e.key;
                  final d = e.value;
                  final current = d['current'] as bool;
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(border: i == devices.length - 1 ? null : const Border(bottom: BorderSide(color: SW.rule))),
                    child: Row(
                      children: [
                        Container(
                          width: 28, height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: current ? const Color(0x0FB73A2A) : Colors.transparent,
                            border: Border.all(color: current ? SW.shu : SW.rule),
                          ),
                          child: Text(d['k'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 14, color: SW.ink)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(d['en'] as String, style: const TextStyle(fontFamily: SW.serif, fontSize: 13.5, color: SW.ink, fontWeight: FontWeight.w500)),
                              const SizedBox(height: 1.5),
                              Text(d['sub'] as String, style: const TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight)),
                            ],
                          ),
                        ),
                        current
                            ? const Text('THIS DEVICE', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.shu, letterSpacing: 1.4))
                            : Container(
                                padding: const EdgeInsets.only(bottom: 1),
                                decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.shu))),
                                child: const Text('Sign out', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.shu)),
                              ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 18),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 22), child: Rule()),
            const NavRow(k: '全', label: 'Sign out everywhere · 全退出', sub: 'Forces re-auth on all devices', last: true, danger: true),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

class SettingCaps extends StatelessWidget {
  final String label;
  final String jp;
  final List<String> options;
  final int sel;
  final bool last;

  const SettingCaps({
    super.key,
    required this.label,
    required this.jp,
    required this.options,
    required this.sel,
    this.last = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(border: last ? null : const Border(bottom: BorderSide(color: SW.rule))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.ink, fontWeight: FontWeight.w500)),
              const SizedBox(height: 2),
              Text(jp, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: SW.inkMute)),
            ],
          ),
          Row(
            children: options.asMap().entries.map((e) {
              final i = e.key;
              final v = e.value;
              final selected = i == sel;
              return Container(
                margin: const EdgeInsets.only(left: 3),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: selected ? SW.ink : Colors.transparent,
                  border: Border.all(color: selected ? SW.ink : SW.rule),
                ),
                child: Text(v, style: TextStyle(fontFamily: SW.mono, fontSize: 11, color: selected ? SW.paper : SW.inkMute, letterSpacing: 0.4)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class SettingRow extends StatelessWidget {
  final String label;
  final String jp;
  final String value;
  final double sliderPct;

  const SettingRow({
    super.key,
    required this.label,
    required this.jp,
    required this.value,
    required this.sliderPct,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.ink, fontWeight: FontWeight.w500)),
              Text(value, style: const TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.inkMute, letterSpacing: 0.4)),
            ],
          ),
          const SizedBox(height: 2),
          Text(jp, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: SW.inkMute)),
          const SizedBox(height: 14),
          SizedBox(
            height: 16,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(left: 0, right: 0, top: 7, height: 1, child: Container(color: SW.rule)),
                Positioned(left: 0, top: 7, height: 1, width: MediaQuery.of(context).size.width * sliderPct / 100, child: Container(color: SW.ink)),
                Positioned(
                  left: MediaQuery.of(context).size.width * sliderPct / 100 - 8,
                  top: 0,
                  width: 16,
                  height: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: SW.paper,
                      border: Border.all(color: SW.ink, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 05 — Learning preferences
// ─────────────────────────────────────────────────────────────────────
class ReviewPrefsScreen extends StatelessWidget {
  const ReviewPrefsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final engines = [
      {'k': 'fsrs', 'name': 'FSRS',    'jp': '現行', 'sub': 'Modern memory model · default', 'sel': true},
      {'k': 'sm2',  'name': 'SM-2',    'jp': '古典', 'sub': 'Classic SuperMemo, 1987', 'sel': false},
      {'k': 'wk',   'name': 'WaniKani', 'jp': '段階', 'sub': 'Named-stage progression', 'sel': false},
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('‹ Settings', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                  const Eyebrow('Review · 復習'),
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('Done', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Eyebrow('SRS engine · 算法'),
                  const SizedBox(height: 12),
                  ...engines.map((e) {
                    final sel = e['sel'] as bool;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: sel ? const Color(0x081A1714) : Colors.transparent,
                        border: Border.all(color: sel ? SW.ink : SW.rule),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 18, height: 18,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: sel ? SW.shu : Colors.transparent,
                              border: Border.all(color: sel ? SW.shu : SW.ink),
                              boxShadow: sel ? const [BoxShadow(color: SW.paper, spreadRadius: -3.5)] : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(e['name'] as String, style: const TextStyle(fontFamily: SW.serif, fontSize: 16, color: SW.ink, fontWeight: FontWeight.w500)),
                                    const SizedBox(width: 8),
                                    Text(e['jp'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 12, color: SW.inkMute)),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(e['sub'] as String, style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12, color: SW.inkMute)),
                              ],
                            ),
                          ),
                          if (sel)
                            const Text('CURRENT', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.ink, letterSpacing: 1.4)),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Target retention', jp: '目標保持率', meta: 'FSRS'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: const [
                      Flexible(child: Text('Higher retention = more frequent reviews.', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute))),
                      Text('90%', style: TextStyle(fontFamily: SW.serif, fontSize: 28, color: SW.ink, fontWeight: FontWeight.w500, letterSpacing: -0.1)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 32,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(left: 0, right: 0, top: 15, height: 1, child: Container(color: SW.rule)),
                        Positioned(left: 0, top: 15, height: 1, width: MediaQuery.of(context).size.width * 0.66 - 44, child: Container(color: SW.ink)),
                        ...[80, 85, 90, 95].asMap().entries.map((e) {
                          final i = e.key;
                          final v = e.value;
                          final selected = i == 2;
                          return Positioned(
                            left: (MediaQuery.of(context).size.width - 44) * (i / 3) - (selected ? 9 : 5),
                            top: 0,
                            child: Column(
                              children: [
                                Container(
                                  width: selected ? 18 : 10,
                                  height: selected ? 18 : 10,
                                  margin: EdgeInsets.only(top: selected ? 6 : 10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: selected ? SW.paper : SW.ink,
                                    border: selected ? Border.all(color: SW.ink, width: 1.5) : null,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text('$v%', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: selected ? SW.ink : SW.inkLight, letterSpacing: 0.6)),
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

            const SetSectionHeader(en: 'Daily caps', jp: '一日の上限'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: const [
                  SettingCaps(jp: '復習', label: 'Reviews', options: ['10', '20', '50', '∞'], sel: 1),
                  SettingCaps(jp: '新規', label: 'New cards', options: ['5', '10', '20'], sel: 1, last: true),
                ],
              ),
            ),

            const SetSectionHeader(en: 'During review', jp: '復習中'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: const [
                  ToggleRow(label: 'Show reading after meaning', jp: '意味の後で読み', on: true),
                  ToggleRow(label: 'Generate i+1 sentences', jp: '例文を生成', on: true),
                  ToggleRow(label: 'Auto-play stroke animation', jp: '筆順を自動再生', on: false),
                  ToggleRow(label: 'Haptics on rating', jp: '採点時に振動', on: true),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Leech threshold', jp: '難敵基準'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Flexible(
                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(text: 'misses ÷ streak ≥ ', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute, height: 1.5)),
                          TextSpan(text: '1.50', style: TextStyle(fontFamily: SW.mono, fontSize: 13, color: SW.ink, fontStyle: FontStyle.normal)),
                          TextSpan(text: ' flags a leech.', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute, height: 1.5)),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: ['1.0', '1.5', '2.0', '3.0'].asMap().entries.map((e) {
                      final i = e.key;
                      final v = e.value;
                      final selected = i == 1;
                      return Container(
                        margin: const EdgeInsets.only(left: 3),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                        decoration: BoxDecoration(
                          color: selected ? SW.ink : Colors.transparent,
                          border: Border.all(color: selected ? SW.ink : SW.rule),
                        ),
                        child: Text(v, style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: selected ? SW.paper : SW.inkMute, letterSpacing: 0.4)),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 06 — Notifications
// ─────────────────────────────────────────────────────────────────────
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('‹ Settings', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                  const Eyebrow('Notifications · 鈴'),
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('Done', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Hanko('鈴', size: 56, tilt: -4, fontSize: 28),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Eyebrow('Daily reminder · 毎日'),
                          const SizedBox(height: 6),
                          RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(text: 'One gentle bell at ', style: TextStyle(fontFamily: SW.serif, fontSize: 17, color: SW.ink, fontWeight: FontWeight.w500, height: 1.3)),
                                TextSpan(text: '21:00', style: TextStyle(fontFamily: SW.serif, fontSize: 17, color: SW.shu, fontWeight: FontWeight.w500, height: 1.3)),
                                TextSpan(text: ' if you haven\'t studied yet.', style: TextStyle(fontFamily: SW.serif, fontSize: 17, color: SW.ink, fontWeight: FontWeight.w500, height: 1.3)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text('We won\'t buzz a streak you\'ve already saved.', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12, color: SW.inkMute, height: 1.5)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: const [
                      Eyebrow('Reminder time'),
                      Text('21:00', style: TextStyle(fontFamily: SW.serif, fontSize: 28, color: SW.ink, fontWeight: FontWeight.w500, letterSpacing: -0.1)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 28,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(left: 0, right: 0, top: 13, height: 1, child: Container(color: SW.rule)),
                        ...List.generate(17, (i) {
                          return Positioned(
                            left: (MediaQuery.of(context).size.width - 44) * (i / 16),
                            top: 9,
                            width: 1, height: 9,
                            child: Container(color: SW.ruleSoft),
                          );
                        }),
                        Positioned(left: 0, top: 13, height: 1, width: (MediaQuery.of(context).size.width - 44) * (15 / 16), child: Container(color: SW.ink)),
                        Positioned(
                          left: (MediaQuery.of(context).size.width - 44) * (15 / 16) - 8,
                          top: 6,
                          width: 16, height: 16,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: SW.paper,
                              border: Border.all(color: SW.ink, width: 1.5),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('06:00', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight)),
                      Text('12:00', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight)),
                      Text('18:00', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight)),
                      Text('23:00', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight)),
                    ],
                  ),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Tell me about', jp: '通知の種類'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: const [
                  ToggleRow(label: 'Daily reminder', jp: '毎日のお知らせ', on: true),
                  ToggleRow(label: 'Streak at risk', jp: '連続記録の危機', on: true),
                  ToggleRow(label: 'Hearts refilled', jp: '心が満ちた', on: false),
                  ToggleRow(label: 'Mining done in background', jp: '採掘の完了', on: true),
                  ToggleRow(label: 'Weekly progress digest', jp: '週報', on: false),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Quiet hours', jp: '無音時間'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  const ToggleRow(label: 'Respect quiet hours', jp: '夜は静かに', on: true),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Range', style: TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.ink, fontWeight: FontWeight.w500)),
                            SizedBox(height: 2),
                            Text('時間帯', style: TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: SW.inkMute)),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(border: Border.all(color: SW.rule)),
                              child: const Text('22:30', style: TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.ink, letterSpacing: 0.4)),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text('→', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute)),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(border: Border.all(color: SW.rule)),
                              child: const Text('06:30', style: TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.ink, letterSpacing: 0.4)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SW.glass,
                  border: Border.all(color: SW.rule), 
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 30, height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(border: Border.all(color: SW.rule)),
                      child: const Text('許', style: TextStyle(fontFamily: SW.serifJP, fontSize: 14, color: SW.ink)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('System permission · granted', style: TextStyle(fontFamily: SW.serif, fontSize: 13, color: SW.ink, fontWeight: FontWeight.w500)),
                          SizedBox(height: 2),
                          Text('iOS allows notifications. Tap to disable system-wide.', style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight, height: 1.45)),
                        ],
                      ),
                    ),
                    const Align(
                      alignment: Alignment.center,
                      child: Text('›', style: TextStyle(fontFamily: SW.sans, fontSize: 14, color: SW.inkLight)),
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
}

// ─────────────────────────────────────────────────────────────────────
// 07 — Appearance
// ─────────────────────────────────────────────────────────────────────
class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themes = [
      {'k': 'washi', 'name': 'Washi · 和紙', 'sub': 'Default · warm paper', 'bg': SW.paper, 'ink': SW.ink, 'sel': true},
      {'k': 'sumi',  'name': 'Sumi · 墨', 'sub': 'Night · ink on dark', 'bg': const Color(0xFF1A1714), 'ink': const Color(0xFFF1ECE0), 'sel': false},
      {'k': 'auto',  'name': 'Auto · 自動', 'sub': 'Follows your system', 'bg': const Color(0xFF1A1714), 'ink': SW.ink, 'auto': true, 'sel': false},
    ];

    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('‹ Settings', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                  const Eyebrow('Appearance · 体裁'),
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('Done', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Eyebrow('Theme · 色調'),
                  const SizedBox(height: 12),
                  Row(
                    children: themes.map((t) {
                      final sel = t['sel'] as bool;
                      final auto = t['auto'] == true;
                      return Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            border: Border.all(color: sel ? SW.ink : SW.rule),
                            borderRadius: BorderRadius.circular(4),
                            boxShadow: sel ? const [
                              BoxShadow(color: SW.ink, spreadRadius: 1),
                              BoxShadow(color: SW.paper, spreadRadius: -1),
                            ] : null,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(3),
                            child: Column(
                              children: [
                                Container(
                                  height: 80,
                                  decoration: auto
                                      ? const BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: [Color(0xFFF1ECE0), Color(0xFF1A1714)],
                                            stops: [0.5, 0.5],
                                          ),
                                        )
                                      : BoxDecoration(color: t['bg'] as Color),
                                  child: Stack(
                                    children: [
                                      Center(child: Text('金', style: TextStyle(fontFamily: SW.serifJP, fontSize: 38, color: t['ink'] as Color, fontWeight: FontWeight.w500, height: 1))),
                                      if (sel)
                                        Positioned(
                                          top: 4, right: 4,
                                          child: Container(
                                            width: 16, height: 16,
                                            decoration: const BoxDecoration(shape: BoxShape.circle, color: SW.shu),
                                            alignment: Alignment.center,
                                            child: const Icon(Icons.check, size: 10, color: Color(0xFFF1ECE0)),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                  color: SW.paper,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(t['name'] as String, style: const TextStyle(fontFamily: SW.serif, fontSize: 12, color: SW.ink, fontWeight: FontWeight.w500)),
                                      const SizedBox(height: 2),
                                      Text(t['sub'] as String, style: const TextStyle(fontFamily: SW.sans, fontSize: 9.5, color: SW.inkLight)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Paper tone', jp: '紙の色', meta: 'WITHIN WASHI'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                children: [
                  {'c': SW.paper, 'name': 'Washi', 'sel': true},
                  {'c': SW.glass, 'name': 'Deep', 'sel': false},
                  {'c': const Color(0xFFE9D9B8), 'name': 'Ochre', 'sel': false},
                  {'c': const Color(0xFFE8E3D5), 'name': 'Bone', 'sel': false},
                  {'c': const Color(0xFFEDE8DA), 'name': 'Mist', 'sel': false},
                ].map((s) {
                  final sel = s['sel'] as bool;
                  return Expanded(
                    child: Column(
                      children: [
                        Container(
                          height: 44,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: s['c'] as Color,
                            border: Border.all(color: sel ? SW.ink : SW.rule),
                            boxShadow: sel ? const [
                              BoxShadow(color: SW.ink, spreadRadius: 1),
                              BoxShadow(color: SW.paper, spreadRadius: -1),
                            ] : null,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(s['name'] as String, style: const TextStyle(fontFamily: SW.sans, fontSize: 10, color: SW.inkMute, letterSpacing: 0.4)),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SetSectionHeader(en: 'Type', jp: '字体'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: SW.glass,
                      border: Border.all(color: SW.rule),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('PREVIEW', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.6)),
                        SizedBox(height: 6),
                        Text('桜前線が東北を北上中', style: TextStyle(fontFamily: SW.serifJP, fontSize: 22, color: SW.ink, height: 1.4, fontWeight: FontWeight.w500)),
                        SizedBox(height: 4),
                        Text('The cherry-blossom front moves north', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),
                  const Eyebrow('Japanese face'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      {'k': 'mincho', 'label': 'Shippori Mincho', 'sample': '明朝', 'sel': true},
                      {'k': 'noto', 'label': 'Noto Serif JP', 'sample': '明朝', 'sel': false},
                      {'k': 'kosugi', 'label': 'Kosugi Maru', 'sample': '丸ゴ', 'sel': false},
                    ].map((f) {
                      final sel = f['sel'] as bool;
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: sel ? const Color(0x0A1A1714) : Colors.transparent,
                          border: Border.all(color: sel ? SW.ink : SW.rule),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(f['sample'] as String, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 16, color: SW.ink, fontWeight: FontWeight.w500)),
                            const SizedBox(width: 8),
                            Text(f['label'] as String, style: const TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.ink, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 16),
                  const SettingRow(label: 'Base font size', jp: '文字', value: '17 pt', sliderPct: 48),
                ],
              ),
            ),

            const SetSectionHeader(en: 'Behavior', jp: '挙動'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: const [
                  ToggleRow(label: 'Reduce motion', jp: '動き控えめ', on: false),
                  ToggleRow(label: 'High-contrast hairlines', jp: '高彩度の罫線', on: false),
                  ToggleRow(label: 'Color-blind glyph mode', jp: '記号置き換え', on: false),
                ],
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 08 — About & support
// ─────────────────────────────────────────────────────────────────────
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(onTap: () => context.go('/settings/hub'), child: const Text('‹ Settings', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute))),
                  const Eyebrow('About · 概要'),
                  const Text('Share', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 28, 22, 0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    children: const [
                      Text('簡\n単', textAlign: TextAlign.center, style: TextStyle(fontFamily: SW.serifJP, fontSize: 96, color: SW.ink, height: 0.92, fontWeight: FontWeight.w500)),
                      SizedBox(height: 14),
                      Text('KANTAN.JP', style: TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.inkMute, letterSpacing: 2.2)),
                      SizedBox(height: 4),
                      Text('Japanese, one quiet card at a time.', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute)),
                    ],
                  ),
                  const Positioned(right: 30, top: 24, child: Hanko('朱', size: 44, tilt: -7, fontSize: 22)),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 28, 22, 0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(border: Border.all(color: SW.rule), color: SW.glass),
                child: Row(
                  children: [
                    ['v 2.4.0', 'app', 'shipped May 21'],
                    ['2026.5', 'build', 'production'],
                    ['2.0.1', 'schema', 'migrated 03-04'],
                  ].asMap().entries.map((e) {
                    final i = e.key;
                    final v = e.value;
                    return Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(border: i == 0 ? null : const Border(left: BorderSide(color: SW.rule))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(v[0], style: const TextStyle(fontFamily: SW.mono, fontSize: 14, color: SW.ink, letterSpacing: 0.4)),
                            const SizedBox(height: 4),
                            Text(v[1].toUpperCase(), style: const TextStyle(fontFamily: SW.sans, fontSize: 9, color: SW.inkLight, letterSpacing: 1.2)),
                            const SizedBox(height: 2),
                            Text(v[2], style: const TextStyle(fontFamily: SW.sans, fontSize: 9.5, color: SW.inkLight)),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SetSectionHeader(en: 'Built on the shoulders of', jp: '先人に感謝'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  {'k': '間', 'label': 'WaniKani', 'sub': 'level-gated stage progression'},
                  {'k': '記', 'label': 'Anki + SM-2', 'sub': 'the original SRS'},
                  {'k': '波', 'label': 'FSRS', 'sub': 'Jarrett Ye · DSR memory model'},
                  {'k': '型', 'label': 'KanjiVG', 'sub': 'stroke-order SVG data'},
                  {'k': '文', 'label': 'Aozora Bunko', 'sub': 'public-domain literature'},
                ].asMap().entries.map((e) {
                  final i = e.key;
                  final p = e.value;
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(border: i == 4 ? null : const Border(bottom: BorderSide(color: SW.rule))),
                    child: Row(
                      children: [
                        Container(
                          width: 28, height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(border: Border.all(color: SW.rule)),
                          child: Text(p['k']!, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 14, color: SW.ink)),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p['label']!, style: const TextStyle(fontFamily: SW.serif, fontSize: 13.5, color: SW.ink, fontWeight: FontWeight.w500)),
                            const SizedBox(height: 1.5),
                            Text(p['sub']!, style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 11, color: SW.inkLight)),
                          ],
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SetSectionHeader(en: 'Help · Legal', jp: '支援・法的'),
            const NavRow(k: '助', label: 'Help center · よくある質問', sub: '40+ articles · search the docs'),
            const NavRow(k: '信', label: 'Send feedback · 連絡', sub: 'reach the two-person team'),
            const NavRow(k: '評', label: 'Rate kantan.jp on the App Store', sub: 'leave a review · 4.8 ★'),
            const NavRow(k: '約', label: 'Terms of service · 利用規約'),
            const NavRow(k: '秘', label: 'Privacy policy · プライバシー', last: true),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
              child: Column(
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 11, color: SW.inkLight, height: 1.6),
                      children: [
                        TextSpan(text: 'Made by a small team in Tokyo · designed in Sumi & Washi · set in '),
                        TextSpan(text: 'Shippori Mincho', style: TextStyle(fontStyle: FontStyle.normal)),
                        TextSpan(text: ', '),
                        TextSpan(text: 'Geist', style: TextStyle(fontStyle: FontStyle.normal)),
                        TextSpan(text: ' & '),
                        TextSpan(text: 'Geist Mono', style: TextStyle(fontStyle: FontStyle.normal)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('© 2026 · TOKYO · ALL CARDS LIVE LOCAL', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkLight, letterSpacing: 1.8)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

