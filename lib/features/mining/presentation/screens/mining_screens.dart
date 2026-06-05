import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/sw_theme.dart';

// ─────────────────────────────────────────────────────────────────────
// Data models
// ─────────────────────────────────────────────────────────────────────
enum SourceIcon { text, url, pdf, img, yt }

enum DocStatus { done, processing, error }

class MiningDoc {
  final SourceIcon icon;
  final String title, jp;
  final int cards;
  final String when;
  final DocStatus status;
  const MiningDoc({
    required this.icon,
    required this.title,
    required this.jp,
    required this.cards,
    required this.when,
    required this.status,
  });
}

class MiningCard {
  final String front, reading, meaning, tag;
  bool selected;
  MiningCard({
    required this.front,
    required this.reading,
    required this.meaning,
    required this.tag,
    this.selected = true,
  });
}

const _sourceGlyph = {
  SourceIcon.text: '文',
  SourceIcon.url:  '網',
  SourceIcon.pdf:  '冊',
  SourceIcon.img:  '絵',
  SourceIcon.yt:   '動',
};

const _sampleDocs = [
  MiningDoc(icon: SourceIcon.url,  title: 'NHK Web Easy · 桜前線が…', jp: 'ニュース',   cards: 18, when: '2h ago',    status: DocStatus.done),
  MiningDoc(icon: SourceIcon.text, title: 'Vol. 4 ch. 12 — Yotsuba',   jp: '漫画台詞',  cards: 32, when: 'Yesterday', status: DocStatus.done),
  MiningDoc(icon: SourceIcon.yt,   title: 'podcast · 田中さんの日常',   jp: '字幕抽出',  cards: 11, when: '2 days',    status: DocStatus.done),
  MiningDoc(icon: SourceIcon.text, title: 'Job description draft',     jp: 'ビジネス',  cards: 7,  when: 'May 22',     status: DocStatus.processing),
  MiningDoc(icon: SourceIcon.pdf,  title: 'JLPT N4 mock answers',      jp: '模試',      cards: 0,  when: 'May 20',     status: DocStatus.error),
];

// ─────────────────────────────────────────────────────────────────────
// Shared atoms
// ─────────────────────────────────────────────────────────────────────
Widget _statusDot(DocStatus status) {
  final Color color;
  final bool outlined;
  switch (status) {
    case DocStatus.done:       color = SW.ink;     outlined = false; break;
    case DocStatus.processing: color = SW.inkMute; outlined = true;  break;
    case DocStatus.error:      color = SW.shu;     outlined = false; break;
  }
  return Container(
    width: 7, height: 7,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: outlined ? Colors.transparent : color,
      border: outlined ? Border.all(color: color) : null,
    ),
  );
}

String _statusLabel(DocStatus s) => switch (s) {
  DocStatus.done       => 'DONE',
  DocStatus.processing => 'PROCESSING',
  DocStatus.error      => 'ERROR',
};

// ─────────────────────────────────────────────────────────────────────
// DocRow — source library list item
// ─────────────────────────────────────────────────────────────────────
class _DocRow extends StatelessWidget {
  final MiningDoc doc;
  final bool last;
  const _DocRow({required this.doc, this.last = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      decoration: last ? null : const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
      child: Row(
        children: [
          SizedBox(
            width: 32, height: 32,
            child: Center(
              child: Text(_sourceGlyph[doc.icon]!, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 22, color: SW.ink, height: 1)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doc.title,
                  style: const TextStyle(fontFamily: SW.serif, fontSize: 15, color: SW.ink, fontWeight: FontWeight.w500, height: 1.3),
                  maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Row(children: [
                  Text(doc.jp, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: SW.inkMute)),
                  const Text(' · ', style: TextStyle(fontSize: 11, color: SW.inkLight)),
                  Text('${doc.cards} cards', style: const TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.inkLight)),
                ]),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(doc.when, style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 0.6)),
              const SizedBox(height: 6),
              Row(children: [
                _statusDot(doc.status),
                const SizedBox(width: 6),
                Text(_statusLabel(doc.status), style: const TextStyle(fontFamily: SW.sans, fontSize: 10, color: SW.inkLight, letterSpacing: 0.8)),
              ]),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// MineModal — shared bottom-sheet frame used by steps 1-3
// ─────────────────────────────────────────────────────────────────────
class _MineModal extends StatelessWidget {
  final int step;
  final int total;
  final String jpTitle;
  final String title;
  final Widget child;
  final VoidCallback? onCancel;

  const _MineModal({
    required this.step,
    required this.total,
    required this.jpTitle,
    required this.title,
    required this.child,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.ink.withOpacity(0.32),
      body: Column(
        children: [
          // Scrim tap-to-close area
          GestureDetector(
            onTap: onCancel ?? () => Navigator.maybePop(context),
            child: const SizedBox(height: 28, width: double.infinity),
          ),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: SW.paper,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                boxShadow: [BoxShadow(color: Color(0x301A1714), blurRadius: 32, offset: Offset(0, -8))],
              ),
              child: WashiBg(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Handle
                    const SizedBox(height: 10),
                    Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: SW.rule, borderRadius: BorderRadius.circular(4)))),
                    // Top bar
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: onCancel ?? () => Navigator.maybePop(context),
                            child: const Text('Cancel', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                          ),
                          Text(
                            '${step.toString().padLeft(2,'0')} / ${total.toString().padLeft(2,'0')}',
                            style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.8),
                          ),
                          const SizedBox(width: 40),
                        ],
                      ),
                    ),
                    // Progress hairlines
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                      child: Row(
                        children: List.generate(total, (i) => Expanded(
                          child: Container(
                            margin: EdgeInsets.only(right: i < total - 1 ? 4 : 0),
                            height: 1.5,
                            color: i < step ? SW.ink : SW.ruleSoft,
                          ),
                        )),
                      ),
                    ),
                    // Title block
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 28, 22, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(jpTitle, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 13, color: SW.inkMute, letterSpacing: 1.8)),
                          const SizedBox(height: 8),
                          Text(title, style: const TextStyle(fontFamily: SW.serif, fontSize: 28, color: SW.ink, fontWeight: FontWeight.w500, height: 1.15, letterSpacing: -0.1)),
                        ],
                      ),
                    ),
                    // Content
                    Expanded(child: child),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// SegmentedControl — Paste / URL / Image tabs
// ─────────────────────────────────────────────────────────────────────
class _SegmentedControl extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;
  const _SegmentedControl({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    const tabs = [('Paste · 文', 0), ('URL · 網', 1), ('Image · 絵', 2)];
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(border: Border.all(color: SW.rule), borderRadius: BorderRadius.circular(999)),
      child: Row(
        children: tabs.map((t) {
          final sel = t.$2 == selected;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(t.$2),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: sel ? SW.ink : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                ),
                alignment: Alignment.center,
                child: Text(
                  t.$1,
                  style: TextStyle(fontFamily: SW.sans, fontSize: 11.5, fontWeight: FontWeight.w500, color: sel ? SW.paper : SW.inkMute, letterSpacing: 0.4),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 01 — Mining Home
// ─────────────────────────────────────────────────────────────────────
class MiningHomeScreen extends StatelessWidget {
  const MiningHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.paper,
      body: SafeArea(
        child: WashiBg(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              // Top nav
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.maybePop(context),
                      child: const Text('‹ Home', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                    ),
                    const Eyebrow('Mining · 採掘'),
                    const Text('⋯', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                  ],
                ),
              ),

              // Hero — quota display
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Eyebrow('Today\'s quota · 本日'),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // Big number
                            const Text('2', style: TextStyle(fontFamily: SW.serif, fontSize: 104, color: SW.ink, height: 0.9, fontWeight: FontWeight.w500)),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12, left: 8),
                              child: const Text('/ 3', style: TextStyle(fontFamily: SW.serif, fontSize: 36, color: SW.inkMute, fontStyle: FontStyle.italic)),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 14, left: 8),
                              child: const Text('mines\nremaining', style: TextStyle(fontFamily: SW.serif, fontSize: 16, color: SW.ink, height: 1.2)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        // Quota bars
                        Row(
                          children: [
                            Expanded(child: Container(height: 2, color: SW.ink)),
                            const SizedBox(width: 6),
                            Expanded(child: Container(height: 2, color: SW.ink)),
                            const SizedBox(width: 6),
                            Expanded(child: Container(height: 2, color: SW.ruleSoft)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('USED 01', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 0.8)),
                            Text('USED 02', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 0.8)),
                            Text('RESETS 00:00', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.ink, letterSpacing: 0.8)),
                          ],
                        ),
                      ],
                    ),
                    const Positioned(
                      right: 0, top: 0,
                      child: VertLabel('採掘・無料枠', size: 11),
                    ),
                  ],
                ),
              ),

              // CTA
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
                child: Column(
                  children: [
                    PillBtn(
                      primary: true,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MineInputScreen())),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Mine new cards · 採掘する'),
                          SizedBox(width: 8),
                          Icon(Icons.add, color: SW.paper, size: 18),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Paste any Japanese text · or a URL · or an image',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight, letterSpacing: 0.2),
                    ),
                  ],
                ),
              ),

              // Rule
              const Padding(
                padding: EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Rule(),
              ),

              // Source library header
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: const [
                    Text('Source library', style: TextStyle(fontFamily: SW.serif, fontSize: 18, color: SW.ink, fontWeight: FontWeight.w500)),
                    Text('14 DOCS · 218 CARDS', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.0)),
                  ],
                ),
              ),

              // Doc list
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                child: Column(
                  children: _sampleDocs.asMap().entries.map((e) =>
                    _DocRow(doc: e.value, last: e.key == _sampleDocs.length - 1),
                  ).toList(),
                ),
              ),

              // See all
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                child: Center(
                  child: Container(
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
                    padding: const EdgeInsets.only(bottom: 2),
                    child: const Text('See all 14 documents →', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 02 — Mine Input (Text / URL / Image — single screen with tabs)
// ─────────────────────────────────────────────────────────────────────
class MineInputScreen extends StatefulWidget {
  const MineInputScreen({super.key});
  @override
  State<MineInputScreen> createState() => _MineInputScreenState();
}

class _MineInputScreenState extends State<MineInputScreen> {
  int _tab = 0;
  final _textCtrl = TextEditingController(
    text: '桜前線が東北を北上中です。\n福島県では今週末に満開の見頃を迎えました。\n多くの花見客が公園を訪れ、家族や友人と\nのんびりとした時間を過ごしていました…',
  );
  final _urlCtrl = TextEditingController(text: 'www3.nhk.or.jp/news/easy/k101…');

  bool _skipKana    = true;
  bool _tagJlpt     = true;
  bool _inclGrammar = false;

  @override
  void dispose() {
    _textCtrl.dispose();
    _urlCtrl.dispose();
    super.dispose();
  }

  void _proceed() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const MineExtractingScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return _MineModal(
      step: 1,
      total: 3,
      jpTitle: _tab == 0 ? '原文を貼る' : _tab == 1 ? 'ウェブから採る' : '画像から採る',
      title: _tab == 0 ? 'Paste a Japanese passage.'
           : _tab == 1 ? 'Mine from a URL.'
           : 'Extract from an image.',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SegmentedControl(selected: _tab, onChanged: (v) => setState(() => _tab = v)),
            const SizedBox(height: 16),
            Expanded(child: _tab == 0 ? _buildTextInput() : _tab == 1 ? _buildUrlInput() : _buildImageInput()),
          ],
        ),
      ),
    );
  }

  // ── Text tab ──────────────────────────────────────────────
  Widget _buildTextInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Text area
        Expanded(
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(color: SW.paperDeep, border: Border.all(color: SW.rule)),
                child: TextField(
                  controller: _textCtrl,
                  maxLines: null,
                  expands: true,
                  style: const TextStyle(fontFamily: SW.serifJP, fontSize: 17, color: SW.ink, height: 1.95),
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.fromLTRB(16, 14, 16, 36),
                    border: InputBorder.none,
                    hintText: 'ここに日本語テキストを貼り付けてください…',
                    hintStyle: TextStyle(fontFamily: SW.serifJP, fontSize: 15, color: SW.inkLight),
                  ),
                ),
              ),
              // Character count
              Positioned(
                right: 12, bottom: 10,
                child: ValueListenableBuilder(
                  valueListenable: _textCtrl,
                  builder: (_, v, __) => Text(
                    '${v.text.length} / 5,000 chars',
                    style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 0.8),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Options
        Wrap(
          spacing: 16, runSpacing: 8,
          children: [
            _option('Skip kana-only', _skipKana,    (v) => setState(() => _skipKana    = v)),
            _option('Tag JLPT level', _tagJlpt,     (v) => setState(() => _tagJlpt     = v)),
            _option('Include grammar', _inclGrammar, (v) => setState(() => _inclGrammar = v)),
          ],
        ),
        const SizedBox(height: 16),
        _extractBtn('~18 expected', 'Uses 1 of 2 remaining mines today'),
      ],
    );
  }

  // ── URL tab ───────────────────────────────────────────────
  Widget _buildUrlInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // URL input — underline style
        Container(
          padding: const EdgeInsets.only(bottom: 12),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.ink))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('HTTPS · URL', style: TextStyle(fontFamily: SW.mono, fontSize: 11, color: SW.inkLight, letterSpacing: 0.8)),
              const SizedBox(height: 6),
              TextField(
                controller: _urlCtrl,
                keyboardType: TextInputType.url,
                style: const TextStyle(fontFamily: SW.mono, fontSize: 16, color: SW.ink, letterSpacing: 0.2),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  hintText: 'https://…',
                  hintStyle: TextStyle(fontFamily: SW.mono, fontSize: 16, color: SW.inkLight),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        // Fetched preview card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: SW.paperDeep, border: Border.all(color: SW.rule)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('網', style: TextStyle(fontFamily: SW.serifJP, fontSize: 16, color: SW.ink)),
                  const SizedBox(width: 8),
                  const Text('NHK NEWS WEB EASY · NEWS', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.2)),
                  const Spacer(),
                  _statusDot(DocStatus.done),
                  const SizedBox(width: 6),
                  const Text('FETCHED', style: TextStyle(fontFamily: SW.sans, fontSize: 10, color: SW.inkLight, letterSpacing: 0.8)),
                ],
              ),
              const SizedBox(height: 10),
              const Text('桜前線、東北を北上中', style: TextStyle(fontFamily: SW.serifJP, fontSize: 19, color: SW.ink, fontWeight: FontWeight.w500, height: 1.35)),
              const SizedBox(height: 4),
              const Text('The cherry-blossom front moves north through Tōhoku', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 13, color: SW.inkMute)),
              const Rule(color: SW.rule),
              const SizedBox(height: 8),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('312 CHARS · 47 UNIQUE WORDS', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 0.8)),
                  Text('READING · 2 MIN', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 0.8)),
                ],
              ),
            ],
          ),
        ),
        const Spacer(),
        _extractBtn('~18 expected', 'We\'ll skip paywalls and ads automatically'),
      ],
    );
  }

  // ── Image tab ─────────────────────────────────────────────
  Widget _buildImageInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: SW.rule, style: BorderStyle.solid),
                color: SW.paperDeep,
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('絵', style: TextStyle(fontFamily: SW.serifJP, fontSize: 48, color: SW.inkLight)),
                  SizedBox(height: 12),
                  Text('Tap to select image', style: TextStyle(fontFamily: SW.serif, fontSize: 14, color: SW.inkMute)),
                  SizedBox(height: 4),
                  Text('JPEG · PNG · HEIC', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 1.0)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        _extractBtn('Depends on image', 'OCR then extracts vocabulary'),
      ],
    );
  }

  Widget _option(String label, bool value, ValueChanged<bool> onChanged) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 14, height: 14,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(3),
              color: value ? SW.ink : Colors.transparent,
              border: Border.all(color: value ? SW.ink : SW.inkMute),
            ),
            child: value
              ? const Icon(Icons.check, color: SW.paper, size: 10)
              : null,
          ),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkSoft)),
        ],
      ),
    );
  }

  Widget _extractBtn(String expected, String sub) {
    return Column(
      children: [
        PillBtn(
          primary: true,
          onTap: _proceed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('採', style: TextStyle(fontFamily: SW.serifJP, fontSize: 14, color: SW.paper)),
              const SizedBox(width: 6),
              Text('Extract cards · $expected'),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(sub, textAlign: TextAlign.center, style: const TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight)),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 03 — Extracting (animated progress)
// ─────────────────────────────────────────────────────────────────────
class MineExtractingScreen extends StatefulWidget {
  const MineExtractingScreen({super.key});
  @override
  State<MineExtractingScreen> createState() => _MineExtractingScreenState();
}

class _MineExtractingScreenState extends State<MineExtractingScreen>
    with TickerProviderStateMixin {
  late AnimationController _progressCtrl;
  late Animation<double>   _progress;
  int _currentStep = 2; // which step is active (0-indexed)
  Timer? _stepTimer;

  final _steps = [
    (jp: '走査', en: 'Tokenizing the passage'),
    (jp: '照合', en: 'Cross-checking your lexicon'),
    (jp: '抽出', en: 'Extracting candidate cards'),
    (jp: '校正', en: 'Adding readings & glosses'),
  ];

  @override
  void initState() {
    super.initState();
    _progressCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 4));
    _progress = CurvedAnimation(parent: _progressCtrl, curve: Curves.easeInOut);
    _progressCtrl.forward();

    // Advance steps
    int step = 0;
    _stepTimer = Timer.periodic(const Duration(milliseconds: 900), (t) {
      if (!mounted) { t.cancel(); return; }
      setState(() => _currentStep = math.min(step++, _steps.length - 1));
      if (step >= _steps.length) {
        t.cancel();
        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MinePreviewScreen()));
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _progressCtrl.dispose();
    _stepTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _MineModal(
      step: 2,
      total: 3,
      jpTitle: '解析中',
      title: 'Reading the passage…',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
        child: Column(
          children: [
            // Paper stack with Hanko stamp
            SizedBox(
              width: 220, height: 180,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Back card
                  Positioned.fill(
                    child: Transform.translate(
                      offset: const Offset(0, 18),
                      child: Transform.rotate(
                        angle: -2 * math.pi / 180,
                        child: Container(
                          decoration: BoxDecoration(color: SW.paperDeep, border: Border.all(color: SW.rule)),
                        ),
                      ),
                    ),
                  ),
                  // Front card
                  Positioned.fill(
                    child: Transform.translate(
                      offset: const Offset(0, 12),
                      child: Transform.rotate(
                        angle: 1.5 * math.pi / 180,
                        child: Container(
                          decoration: BoxDecoration(
                            color: SW.paper,
                            border: Border.all(color: SW.rule),
                            boxShadow: const [BoxShadow(color: Color(0x0F1A1714), blurRadius: 16, offset: Offset(0, 6))],
                          ),
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('原文', style: TextStyle(fontFamily: SW.serifJP, fontSize: 12, color: SW.inkMute, letterSpacing: 1.0)),
                              const SizedBox(height: 6),
                              const Text(
                                '桜前線が東北を北上中です。福島県では今週末に満開の見頃を迎えました…',
                                style: TextStyle(fontFamily: SW.serifJP, fontSize: 11, color: SW.ink, height: 1.7),
                                maxLines: 5, overflow: TextOverflow.fade,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Hanko stamp
                  const Positioned(right: -4, top: 100, child: Hanko('採', size: 52, tilt: -7, fontSize: 24)),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Progress bar
            SizedBox(
              width: 220,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedBuilder(
                    animation: _progress,
                    builder: (_, __) => Stack(
                      children: [
                        Container(height: 1.5, color: SW.ruleSoft),
                        FractionallySizedBox(
                          widthFactor: _progress.value,
                          child: Container(height: 1.5, color: SW.ink),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'STEP ${(_currentStep + 1).toString().padLeft(2,'0')} / ${_steps.length.toString().padLeft(2,'0')}',
                        style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkLight, letterSpacing: 1.0),
                      ),
                      AnimatedBuilder(
                        animation: _progress,
                        builder: (_, __) => Text(
                          '${(_progress.value * 100).round()}%',
                          style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.ink, letterSpacing: 0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // Steps list
            Column(
              children: _steps.asMap().entries.map((e) {
                final i = e.key;
                final s = e.value;
                final isDone = i < _currentStep;
                final isCur  = i == _currentStep;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: TextStyle(
                      fontFamily: SW.serif,
                      fontSize: 14,
                      color: isDone ? SW.inkMute : isCur ? SW.ink : SW.inkLight,
                      fontStyle: isCur ? FontStyle.italic : FontStyle.normal,
                      decoration: isDone ? TextDecoration.lineThrough : TextDecoration.none,
                      decorationColor: SW.inkLight,
                    ),
                    child: Row(
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: isDone
                            ? _statusDot(DocStatus.done)
                            : isCur
                              ? _statusDot(DocStatus.processing)
                              : Container(width: 7, height: 7, decoration: const BoxDecoration(shape: BoxShape.circle, color: SW.ruleSoft)),
                        ),
                        const SizedBox(width: 12),
                        Text(s.jp, style: const TextStyle(fontFamily: SW.serifJP, color: SW.inkMute, fontSize: 13, fontStyle: FontStyle.normal)),
                        const SizedBox(width: 8),
                        Expanded(child: Text(s.en)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const Spacer(),
            const Text(
              'You can leave this screen — we\'ll notify when ready',
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute, letterSpacing: 0.4),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 04 — Preview extracted cards (fully interactive)
// ─────────────────────────────────────────────────────────────────────
class MinePreviewScreen extends StatefulWidget {
  const MinePreviewScreen({super.key});
  @override
  State<MinePreviewScreen> createState() => _MinePreviewScreenState();
}

class _MinePreviewScreenState extends State<MinePreviewScreen> {
  final List<MiningCard> _cards = [
    MiningCard(front: '桜前線',   reading: 'さくらぜんせん', meaning: 'cherry-blossom front',  tag: 'N3'),
    MiningCard(front: '北上',     reading: 'ほくじょう',     meaning: 'going north, ascending', tag: 'N2'),
    MiningCard(front: '満開',     reading: 'まんかい',       meaning: 'in full bloom',          tag: 'N3'),
    MiningCard(front: '見頃',     reading: 'みごろ',         meaning: 'best time to view',      tag: 'N2'),
    MiningCard(front: '花見客',   reading: 'はなみきゃく',   meaning: 'cherry-blossom viewer',  tag: 'N2', selected: false),
    MiningCard(front: 'のんびり', reading: '—',             meaning: 'leisurely, at ease',      tag: 'N4'),
  ];

  int get _keepCount => _cards.where((c) => c.selected).length;

  void _save() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MineDoneScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return _MineModal(
      step: 2,
      total: 3,
      jpTitle: '抽出結果 · ${_cards.length}枚',
      title: '${_cards.length} new cards from\nthis article.',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Meta bar
            Row(
              children: [
                const Text('網', style: TextStyle(fontFamily: SW.serifJP, fontSize: 14, color: SW.ink)),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text('nhk.or.jp · 桜前線、東北を北上中',
                    style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute),
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(border: Border.all(color: SW.shu)),
                  child: Text('$_keepCount KEEP', style: const TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.shu, letterSpacing: 1.0)),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Card list
            Expanded(
              child: Container(
                decoration: BoxDecoration(border: Border.all(color: SW.rule)),
                child: ListView.builder(
                  itemCount: _cards.length,
                  itemBuilder: (ctx, i) {
                    final c = _cards[i];
                    return GestureDetector(
                      onTap: () => setState(() => c.selected = !c.selected),
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 150),
                        opacity: c.selected ? 1.0 : 0.42,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                            color: c.selected ? Colors.transparent : SW.ink.withOpacity(0.02),
                            border: i < _cards.length - 1 ? const Border(bottom: BorderSide(color: SW.rule)) : null,
                          ),
                          child: Row(
                            children: [
                              // Checkbox
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: 18, height: 18,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  color: c.selected ? SW.ink : Colors.transparent,
                                  border: Border.all(color: c.selected ? SW.ink : SW.rule),
                                ),
                                child: c.selected
                                  ? const Icon(Icons.check, color: SW.paper, size: 12)
                                  : null,
                              ),
                              const SizedBox(width: 12),
                              // Kanji front
                              SizedBox(
                                width: 78,
                                child: Text(c.front, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 22, color: SW.ink, height: 1.0, fontWeight: FontWeight.w500)),
                              ),
                              // Reading + meaning
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(c.reading, style: const TextStyle(fontFamily: SW.serifJP, fontSize: 12, color: SW.inkMute, letterSpacing: 0.6)),
                                    const SizedBox(height: 2),
                                    Text(c.meaning,
                                      style: const TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12.5, color: SW.inkSoft),
                                      maxLines: 1, overflow: TextOverflow.ellipsis),
                                  ],
                                ),
                              ),
                              // JLPT tag
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                decoration: BoxDecoration(border: Border.all(color: SW.rule)),
                                child: Text(c.tag, style: const TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkMute, letterSpacing: 1.2)),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Deck destination
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Add to deck', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute, letterSpacing: 0.4)),
                GestureDetector(
                  onTap: () {},
                  child: const Row(
                    children: [
                      Text('採掘 · AI Mined', style: TextStyle(fontFamily: SW.serif, fontSize: 13, color: SW.ink, fontWeight: FontWeight.w500)),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, color: SW.ink, size: 18),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // CTA
            PillBtn(
              primary: true,
              onTap: _keepCount > 0 ? _save : null,
              child: Text('Save $_keepCount cards · 保存する'),
            ),
            const SizedBox(height: 10),
            const Text('Each card links back to its source paragraph', textAlign: TextAlign.center, style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkLight)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// 05 — Done (receipt)
// ─────────────────────────────────────────────────────────────────────
class MineDoneScreen extends StatelessWidget {
  const MineDoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final receipt = [
      ('Cards saved',  '5'),
      ('Source',       '網 · NHK Web Easy'),
      ('Deck',         '採掘 · AI Mined'),
      ('Daily quota',  '1 / 3 left'),
    ];

    return _MineModal(
      step: 3,
      total: 3,
      jpTitle: '完了',
      title: 'Five cards stamped\ninto your deck.',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
        child: Column(
          children: [
            // Big Hanko
            const Hanko('採', size: 92, tilt: -4, fontSize: 46),
            const SizedBox(height: 18),
            const Text(
              'Each one is linked to the paragraph it came from — tap View context during review to jump back.',
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 14, color: SW.inkMute, height: 1.5),
            ),

            const SizedBox(height: 26),

            // Receipt
            Container(
              decoration: BoxDecoration(color: SW.paperDeep, border: Border.all(color: SW.rule)),
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('RECEIPT · 領収', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.2)),
                      Text('05/26 · 14:22',  style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 0.8)),
                    ],
                  ),
                  const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Rule()),
                  ...receipt.map((r) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(r.$1, style: const TextStyle(fontFamily: SW.serif, fontSize: 13.5, color: SW.inkMute)),
                        Text(r.$2, style: const TextStyle(fontFamily: SW.serif, fontSize: 13.5, color: SW.ink, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  )),
                ],
              ),
            ),

            const Spacer(),

            PillBtn(
              primary: true,
              onTap: () {
                // Navigate to review session
                Navigator.popUntil(context, (r) => r.isFirst);
              },
              child: const Text('Review now · 復習する'),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MineInputScreen())),
                  child: Container(
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
                    padding: const EdgeInsets.only(bottom: 2),
                    child: const Text('Mine another · 続けて採る', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute)),
                  ),
                ),
                const Text(' · ', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute)),
                GestureDetector(
                  onTap: () => Navigator.popUntil(context, (r) => r.isFirst),
                  child: Container(
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
                    padding: const EdgeInsets.only(bottom: 2),
                    child: const Text('Done', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute)),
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
// 06 — Quota exceeded paywall sheet
// ─────────────────────────────────────────────────────────────────────
class MineQuotaExceededScreen extends StatelessWidget {
  const MineQuotaExceededScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SW.ink.withOpacity(0.42),
      body: Column(
        children: [
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
            child: const SizedBox(height: 130, width: double.infinity),
          ),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: SW.paper,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                boxShadow: [BoxShadow(color: Color(0x381A1714), blurRadius: 32, offset: Offset(0, -8))],
              ),
              child: WashiBg(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    const SizedBox(height: 10),
                    Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: SW.rule, borderRadius: BorderRadius.circular(4)))),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.maybePop(context),
                            child: const Text('✕', style: TextStyle(fontFamily: SW.sans, fontSize: 13, color: SW.inkMute)),
                          ),
                          const Text('QUOTA · 上限', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.shu, letterSpacing: 1.8)),
                          const SizedBox(width: 30),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Hanko('満', size: 44, tilt: -6, fontSize: 22),
                          const SizedBox(height: 16),
                          RichText(
                            text: const TextSpan(
                              style: TextStyle(fontFamily: SW.serif, fontSize: 28, color: SW.ink, fontWeight: FontWeight.w500, height: 1.18, letterSpacing: -0.1),
                              children: [
                                TextSpan(text: 'You\'ve used today\'s '),
                                TextSpan(text: 'three', style: TextStyle(color: SW.shu)),
                                TextSpan(text: ' free mines.'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'The counter resets at midnight — or upgrade for unlimited mining as part of Master.',
                            style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 14, color: SW.inkMute, height: 1.5),
                          ),

                          const SizedBox(height: 22),
                          // Quota bars — all spent
                          Row(children: List.generate(3, (i) => Expanded(
                            child: Container(margin: EdgeInsets.only(right: i < 2 ? 6 : 0), height: 2, color: SW.shu),
                          ))),
                          const SizedBox(height: 8),
                          const Align(
                            alignment: Alignment.centerRight,
                            child: Text('RESETS IN 09H 38M', style: TextStyle(fontFamily: SW.mono, fontSize: 10, color: SW.inkMute, letterSpacing: 1.0)),
                          ),
                        ],
                      ),
                    ),

                    // Upgrade card
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(color: SW.paperDeep, border: Border.all(color: SW.ink)),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Eyebrow('Master · 達人'),
                                  SizedBox(height: 6),
                                  Text('Unlimited mining', style: TextStyle(fontFamily: SW.serif, fontSize: 22, color: SW.ink, fontWeight: FontWeight.w500)),
                                  SizedBox(height: 4),
                                  Text('plus 60 levels, all reviews, AI sentences', style: TextStyle(fontFamily: SW.serif, fontStyle: FontStyle.italic, fontSize: 12.5, color: SW.inkMute)),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                RichText(text: const TextSpan(children: [
                                  TextSpan(text: '\$5', style: TextStyle(fontFamily: SW.serif, fontSize: 24, color: SW.ink, fontWeight: FontWeight.w500)),
                                  TextSpan(text: '/mo', style: TextStyle(fontFamily: SW.sans, fontSize: 11, color: SW.inkMute)),
                                ])),
                                const SizedBox(height: 2),
                                const Text('BILLED YEARLY', style: TextStyle(fontFamily: SW.mono, fontSize: 9, color: SW.inkLight, letterSpacing: 1.0)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // CTAs
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                      child: Column(
                        children: [
                          PillBtn(
                            primary: true,
                            onTap: () {},
                            child: const Text('Start 7-day free trial'),
                          ),
                          const SizedBox(height: 14),
                          GestureDetector(
                            onTap: () => Navigator.maybePop(context),
                            child: Container(
                              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: SW.rule))),
                              padding: const EdgeInsets.only(bottom: 2),
                              child: const Text('Wait until midnight', style: TextStyle(fontFamily: SW.sans, fontSize: 12, color: SW.inkMute)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
