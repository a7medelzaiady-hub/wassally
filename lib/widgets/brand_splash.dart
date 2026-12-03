import 'package:flutter/material.dart';

/// شاشة التحميل الأولى بنفس لون ولوجو شاشة البداية بتاعة أندرويد
/// (android/app/src/main/res/values/colors.xml → wasally_splash)، فالانتقال من
/// شاشة النظام لـFlutter ما يبانش فيه وميض أبيض (#326).
///
/// الخلفية (بنفسجي + موج برتقاني + خط توصيل) صورة واحدة خفيفة
/// `assets/images/splash_bg.webp`، وفوقها اللوجو جوه دايرة بحلقتين برتقاني بيلفّوا،
/// هالة ضوء بتنبض، ولمعة بتعدّي على اللوجو، ودايرة تحميل.
class BrandSplash extends StatefulWidget {
  const BrandSplash({super.key});

  /// لازم يفضل نفس قيمة `wasally_splash` في الأندرويد.
  static const color = Color(0xFF452080);

  @override
  State<BrandSplash> createState() => _BrandSplashState();
}

class _BrandSplashState extends State<BrandSplash> with TickerProviderStateMixin {
  late final AnimationController _spin =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 3200))..repeat();
  late final AnimationController _pulse =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..repeat(reverse: true);
  late final AnimationController _intro =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();

  @override
  void dispose() {
    _spin.dispose();
    _pulse.dispose();
    _intro.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final s = (size.width * 0.54).clamp(150.0, 230.0);
    return Scaffold(
      backgroundColor: BrandSplash.color,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/splash_bg.webp',
            fit: BoxFit.cover,
            gaplessPlayback: true,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: size.height * 0.13),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FadeTransition(
                    opacity: _intro,
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.6, end: 1).animate(
                        CurvedAnimation(parent: _intro, curve: Curves.easeOutBack),
                      ),
                      child: _logoStage(s),
                    ),
                  ),
                  const SizedBox(height: 40),
                  const SizedBox(
                    width: 30,
                    height: 30,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      color: Color(0xFFFF8A2A),
                      backgroundColor: Color(0x40FFB15C),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'جاري تحميل التطبيق ...',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      shadows: [Shadow(color: Color(0x66000000), blurRadius: 8)],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _logoStage(double s) {
    final box = s + 52;
    return SizedBox(
      width: box,
      height: box,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // هالة ضوء برتقاني بتنبض
          OverflowBox(
            maxWidth: s * 1.7,
            maxHeight: s * 1.7,
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (_, _) => Container(
                width: s * 1.7,
                height: s * 1.7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Color.fromRGBO(255, 154, 61, 0.22 + 0.14 * _pulse.value),
                      const Color.fromRGBO(255, 122, 26, 0.06),
                      const Color.fromRGBO(255, 122, 26, 0),
                    ],
                    stops: const [0, 0.55, 1],
                  ),
                ),
              ),
            ),
          ),
          // حلقتين برتقاني بيلفّوا عكس بعض
          Opacity(
            opacity: 0.45,
            child: RotationTransition(
              turns: Tween<double>(begin: 1, end: 0).animate(_spin),
              child: CustomPaint(size: Size.square(s + 48), painter: const _RingPainter()),
            ),
          ),
          RotationTransition(
            turns: _spin,
            child: CustomPaint(size: Size.square(s + 24), painter: const _RingPainter()),
          ),
          // اللوجو جوه دايرة بنفسجي
          Container(
            width: s,
            height: s,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                center: Alignment(-0.3, -0.4),
                colors: [Color(0xFF6E3BC4), Color(0xFF3A1872)],
              ),
              border: Border.all(color: const Color(0xB3FFB15C), width: 2),
              boxShadow: const [
                BoxShadow(color: Color(0x73000000), blurRadius: 40, offset: Offset(0, 20)),
                BoxShadow(color: Color(0x59FF7A1A), blurRadius: 60),
              ],
            ),
            child: ClipOval(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    'assets/images/wasally_logo_light.png',
                    width: s * 0.7,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                  // لمعة بتعدّي على اللوجو
                  AnimatedBuilder(
                    animation: _spin,
                    builder: (_, _) => Align(
                      alignment: Alignment(-1.6 + _spin.value * 3.6, 0),
                      child: Transform.rotate(
                        angle: 0.32,
                        child: Container(
                          width: s * 0.28,
                          height: s * 1.5,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0x00FFFFFF), Color(0x40FFFFFF), Color(0x00FFFFFF)],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// حلقة رفيعة بتدرّج برتقاني (جزئين منوّرين والباقي شفاف) — بتلف بـRotationTransition.
class _RingPainter extends CustomPainter {
  const _RingPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..shader = const SweepGradient(
        colors: [
          Color(0x00FF7A1A),
          Color(0xFFFFD08A),
          Color(0xFFFF7A1A),
          Color(0x00FF7A1A),
          Color(0x00FF7A1A),
          Color(0xFFFFD08A),
          Color(0xFFE5620A),
          Color(0x00FF7A1A),
        ],
        stops: [0.08, 0.18, 0.27, 0.37, 0.58, 0.66, 0.75, 0.85],
      ).createShader(rect);
    canvas.drawCircle(rect.center, size.width / 2 - 2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
