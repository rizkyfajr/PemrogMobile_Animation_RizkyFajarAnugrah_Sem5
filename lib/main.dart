import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const AnimationsApp());

class AnimationsApp extends StatelessWidget {
  const AnimationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chapter 9 - Animations Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const AnimationsHome(),
    );
  }
}

class AnimationsHome extends StatelessWidget {
  const AnimationsHome({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <_DemoItem>[
      _DemoItem('Implicit Animations', 'AnimatedContainer, Opacity, Positioned, Scale, Rotation', const ImplicitAnimationsPage()),
      _DemoItem('TweenAnimationBuilder', 'Custom implicit animation (scale + color + radius)', const TweenBuilderPage()),
      _DemoItem('Explicit Animation', 'AnimationController + Tween + CurvedAnimation + AnimatedBuilder', const ExplicitAnimationPage()),
      _DemoItem('Curves & Interval', 'Built-in curves + custom curve + Interval', const CurvesIntervalPage()),
      _DemoItem('Hero Animation', 'Basic hero + advanced flightShuttleBuilder', const HeroSourcePage()),
      _DemoItem('Performance Tips', 'RepaintBoundary + rebuild minimization + dispose reminder', const PerformanceTipsPage()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Animations (Chapter 9)'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final item = items[i];
          return Card(
            child: ListTile(
              title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(item.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => item.page),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DemoItem {
  final String title;
  final String subtitle;
  final Widget page;
  _DemoItem(this.title, this.subtitle, this.page);
}

/// =======================================================
/// 1) IMPLICIT ANIMATIONS DEMO
/// =======================================================
class ImplicitAnimationsPage extends StatefulWidget {
  const ImplicitAnimationsPage({super.key});

  @override
  State<ImplicitAnimationsPage> createState() => _ImplicitAnimationsPageState();
}

class _ImplicitAnimationsPageState extends State<ImplicitAnimationsPage> {
  bool _expanded = false;
  bool _visible = true;
  bool _isTopLeft = true;
  bool _isLarge = false;
  bool _rotated = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Implicit Animations')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle('AnimatedContainer (tap box)'),
          const SizedBox(height: 10),
          Center(
            child: GestureDetector(
              onTap: () => setState(() => _expanded = !_expanded),
              child: AnimatedContainer(
                duration: const Duration(seconds: 1),
                curve: Curves.easeInOut,
                width: _expanded ? 280 : 110,
                height: _expanded ? 280 : 110,
                decoration: BoxDecoration(
                  color: _expanded ? Colors.blue : Colors.red,
                  borderRadius: BorderRadius.circular(_expanded ? 50 : 10),
                ),
                child: Center(
                  child: Text(
                    _expanded ? 'Expanded' : 'Tap me',
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),

          _sectionTitle('AnimatedOpacity'),
          const SizedBox(height: 10),
          Row(
            children: [
              ElevatedButton(
                onPressed: () => setState(() => _visible = !_visible),
                child: Text(_visible ? 'Fade out' : 'Fade in'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AnimatedOpacity(
                  opacity: _visible ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.indigo.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.indigo.withOpacity(0.35)),
                    ),
                    alignment: Alignment.center,
                    child: const Text('This widget fades'),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          _sectionTitle('AnimatedPositioned (inside Stack)'),
          const SizedBox(height: 10),
          SizedBox(
            height: 180,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  top: _isTopLeft ? 18 : 90,
                  left: _isTopLeft ? 18 : 190,
                  child: GestureDetector(
                    onTap: () => setState(() => _isTopLeft = !_isTopLeft),
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: const Text('Tap', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          _sectionTitle('AnimatedScale'),
          const SizedBox(height: 10),
          Row(
            children: [
              ElevatedButton(
                onPressed: () => setState(() => _isLarge = !_isLarge),
                child: Text(_isLarge ? 'Scale 1.0' : 'Scale 1.5'),
              ),
              const SizedBox(width: 18),
              AnimatedScale(
                scale: _isLarge ? 1.5 : 1.0,
                duration: const Duration(milliseconds: 400),
                child: const Icon(Icons.favorite, size: 44),
              ),
            ],
          ),
          const SizedBox(height: 28),

          _sectionTitle('AnimatedRotation'),
          const SizedBox(height: 10),
          Row(
            children: [
              ElevatedButton(
                onPressed: () => setState(() => _rotated = !_rotated),
                child: Text(_rotated ? 'Reset' : 'Rotate'),
              ),
              const SizedBox(width: 18),
              AnimatedRotation(
                turns: _rotated ? 0.5 : 0.0,
                duration: const Duration(milliseconds: 600),
                child: const Icon(Icons.refresh, size: 44),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// =======================================================
/// 2) TWEEN ANIMATION BUILDER (CUSTOM IMPLICIT)
/// =======================================================
class TweenBuilderPage extends StatefulWidget {
  const TweenBuilderPage({super.key});

  @override
  State<TweenBuilderPage> createState() => _TweenBuilderPageState();
}

class _TweenBuilderPageState extends State<TweenBuilderPage> {
  double _target = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TweenAnimationBuilder')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Text(
              'Geser slider, animasi bakal ngejar nilai target.\n'
              'Ini contoh fleksibel buat properti yang nggak ada widget implicit khususnya.',
              style: TextStyle(color: Colors.black.withOpacity(0.65)),
            ),
            const SizedBox(height: 18),
            Slider(
              value: _target,
              onChanged: (v) => setState(() => _target = v),
            ),
            const SizedBox(height: 18),
            TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 800),
              tween: Tween(begin: 0.0, end: _target),
              curve: Curves.elasticOut,
              builder: (context, value, child) {
                final color = Color.lerp(Colors.red, Colors.blue, value)!;
                final radius = BorderRadius.circular(value * 50);
                final scale = 0.8 + (value * 0.8);

                return Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.9),
                      borderRadius: radius,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      value.toStringAsFixed(2),
                      style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
                    ),
                  ),
                );
              },
            ),
            const Spacer(),
            _hintCard(
              'Catatan',
              'Kalau animasi kamu "janky", biasanya ada kerjaan berat yang ikut jalan tiap frame.\n'
              'Triknya: pre-calc di luar builder dan bikin widget tree tetap tipis.',
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// 3) EXPLICIT ANIMATION DEMO
/// - AnimationController + Tween + CurvedAnimation + AnimatedBuilder
/// =======================================================
class ExplicitAnimationPage extends StatefulWidget {
  const ExplicitAnimationPage({super.key});

  @override
  State<ExplicitAnimationPage> createState() => _ExplicitAnimationPageState();
}

class _ExplicitAnimationPageState extends State<ExplicitAnimationPage>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _rotation;
  late final Animation<Color?> _color;
  late final Animation<BorderRadius?> _radius;
  late final Animation<Alignment> _align;

  bool _playing = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _rotation = Tween<double>(begin: 0.0, end: 1.0).animate(curved);
    _color = ColorTween(begin: Colors.red, end: Colors.blue).animate(_controller);
    _radius = BorderRadiusTween(
      begin: BorderRadius.circular(6),
      end: BorderRadius.circular(60),
    ).animate(_controller);

    _align = AlignmentTween(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).animate(curved);

    _controller.addStatusListener((status) {
      // Biar status gampang dipantau kalau kamu butuh
      // completed / dismissed / forward / reverse
      // (biasa dipakai buat chaining animasi)
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // penting (hindari memory leak)
    super.dispose();
  }

  void _toggle() {
    setState(() => _playing = !_playing);
    if (_playing) {
      _controller.repeat(reverse: true);
    } else {
      _controller.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explicit Animation')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _hintCard(
              'Yang beda dari implicit',
              'Explicit itu kamu pegang kontrol penuh: start/stop/repeat/reverse, sequencing, interval, dsb.',
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _toggle,
              child: Text(_playing ? 'Stop' : 'Play (repeat reverse)'),
            ),
            const SizedBox(height: 16),

            // Biar gak repaints ke seluruh halaman (contoh sederhana)
            RepaintBoundary(
              child: SizedBox(
                height: 260,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final angle = _rotation.value * 2 * math.pi;
                    return Align(
                      alignment: _align.value,
                      child: Transform.rotate(
                        angle: angle,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: _color.value ?? Colors.blue,
                            borderRadius: _radius.value,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const Spacer(),
            Text(
              'Tip: kalau cuma butuh 1 controller, biasanya pakai SingleTickerProviderStateMixin.\n'
              'Di sini aku pakai TickerProviderStateMixin biar aman kalau kamu nanti nambah controller lagi.',
              style: TextStyle(color: Colors.black.withOpacity(0.6)),
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================================================
/// 4) CURVES + CUSTOM CURVE + INTERVAL
/// =======================================================
class CurvesIntervalPage extends StatefulWidget {
  const CurvesIntervalPage({super.key});

  @override
  State<CurvesIntervalPage> createState() => _CurvesIntervalPageState();
}

class _CurvesIntervalPageState extends State<CurvesIntervalPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _easeInPart;
  late final Animation<double> _bouncePart;
  late final Animation<double> _customCurve;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(duration: const Duration(seconds: 2), vsync: this);

    // Interval: 0.0 - 0.5 pakai easeIn
    _easeInPart = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
    );

    // Interval: 0.5 - 1.0 pakai bounceOut
    _bouncePart = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.5, 1.0, curve: Curves.bounceOut),
    );

    // Custom curve: sin(t*pi)
    _customCurve = CurvedAnimation(
      parent: _controller,
      curve: CustomSinCurve(),
    );

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Curves & Interval')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _hintCard(
              'Cara bacanya',
              'Satu controller, tapi kamu bisa "potong timeline"-nya.\n'
              'Awal animasi pake curve A, akhir animasi pake curve B.',
            ),
            const SizedBox(height: 16),
            Expanded(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Column(
                    children: [
                      _bar('Interval 0.0–0.5 (easeIn)', _easeInPart.value),
                      const SizedBox(height: 10),
                      _bar('Interval 0.5–1.0 (bounceOut)', _bouncePart.value),
                      const SizedBox(height: 10),
                      _bar('Custom curve (sin)', _customCurve.value),
                      const SizedBox(height: 18),
                      Text(
                        'controller: ${_controller.value.toStringAsFixed(2)}',
                        style: TextStyle(color: Colors.black.withOpacity(0.6)),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bar(String label, double v) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700))),
          const SizedBox(width: 12),
          SizedBox(
            width: 120,
            child: LinearProgressIndicator(value: v),
          ),
        ],
      ),
    );
  }
}

class CustomSinCurve extends Curve {
  @override
  double transform(double t) {
    return math.sin(t * math.pi);
  }
}

/// =======================================================
/// 5) HERO ANIMATION (BASIC + ADVANCED flightShuttleBuilder)
/// =======================================================
class HeroSourcePage extends StatelessWidget {
  const HeroSourcePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero Animation (Source)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _hintCard(
              'Hero itu simpel',
              'Tag sama + widget yang sama "dipindahin" antar halaman.',
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _heroCard(
                    context,
                    title: 'Basic Hero',
                    tag: 'hero-basic',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const HeroDestPage(mode: HeroMode.basic)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _heroCard(
                    context,
                    title: 'Advanced Hero',
                    tag: 'hero-advanced',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const HeroDestPage(mode: HeroMode.advanced)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _heroCard(BuildContext context, {required String title, required String tag, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
              const SizedBox(height: 14),
              Hero(
                tag: tag,
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(Icons.image, color: Colors.white, size: 34),
                ),
              ),
              const SizedBox(height: 8),
              Text('Tap to open', style: TextStyle(color: Colors.black.withOpacity(0.55))),
            ],
          ),
        ),
      ),
    );
  }
}

enum HeroMode { basic, advanced }

class HeroDestPage extends StatelessWidget {
  final HeroMode mode;
  const HeroDestPage({super.key, required this.mode});

  @override
  Widget build(BuildContext context) {
    final isAdvanced = mode == HeroMode.advanced;
    final tag = isAdvanced ? 'hero-advanced' : 'hero-basic';

    return Scaffold(
      appBar: AppBar(title: Text(isAdvanced ? 'Hero (Advanced)' : 'Hero (Basic)')),
      body: Center(
        child: Hero(
          tag: tag,
          flightShuttleBuilder: isAdvanced
              ? (flightContext, animation, flightDirection, fromHeroContext, toHeroContext) {
                  // Advanced: scale + rotate di tengah jalan
                  return AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) {
                      final t = animation.value;
                      return Transform.scale(
                        scale: 1.0 + (t * 0.5),
                        child: Transform.rotate(
                          angle: t * math.pi,
                          child: fromHeroContext.widget,
                        ),
                      );
                    },
                  );
                }
              : null,
          child: Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.85),
              borderRadius: BorderRadius.circular(36),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.image, color: Colors.white, size: 84),
          ),
        ),
      ),
    );
  }
}

/// =======================================================
/// 6) PERFORMANCE TIPS PAGE
/// =======================================================
class PerformanceTipsPage extends StatelessWidget {
  const PerformanceTipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Performance Tips')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _hintCard(
            '1) RepaintBoundary',
            'Pake ini buat "ngurung" area yang animasinya berat, biar nggak repaint satu layar.',
          ),
          const SizedBox(height: 12),
          _hintCard(
            '2) Minim rebuild',
            'Prefer AnimatedBuilder daripada setState terus-terusan untuk frame-by-frame.\n'
            'Kalau ada child yang nggak berubah, taruh di parameter child biar nggak ikut rebuild.',
          ),
          const SizedBox(height: 12),
          _hintCard(
            '3) Dispose controller',
            'Kalau AnimationController nggak di-dispose, lama-lama bisa bocor memory.',
          ),
          const SizedBox(height: 12),
          _hintCard(
            '4) Jangan kerja berat di loop animasi',
            'Kalau ada parsing JSON, load image, query DB, hitung berat—jangan ditaruh di builder animasi.',
          ),
        ],
      ),
    );
  }
}

/// =======================================================
/// SMALL UI HELPERS
/// =======================================================
Widget _sectionTitle(String text) {
  return Text(
    text,
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
  );
}

Widget _hintCard(String title, String text) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(text),
        ],
      ),
    ),
  );
}
