import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../widgets/fade_in.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback? onViewProjects;
  final VoidCallback? onContactMe;
  final VoidCallback? onResume;

  const HeroSection({
    super.key,
    this.onViewProjects,
    this.onContactMe,
    this.onResume,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _orbitController;
  late AnimationController _pulseController;
  late AnimationController _glowController;
  late AnimationController _particleController;

  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _glowController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0D1117),
            Color(0xFF0A1628),
            Color(0xFF0D1117),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Animated background particles
          AnimatedBuilder(
            animation: _particleController,
            builder: (context, _) {
              return CustomPaint(
                size: Size.infinite,
                painter: ParticlePainter(_particleController.value),
              );
            },
          ),
          // Grid overlay
          CustomPaint(
            size: Size.infinite,
            painter: GridPainter(),
          ),
          // Main content
          Center(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                // Animated avatar with orbiting ring
                FadeIn(
                  duration: const Duration(milliseconds: 800),
                  delay: 0,
                  child: AnimatedBuilder(
                    animation: Listenable.merge(
                        [_pulseAnimation, _glowAnimation, _orbitController]),
                    builder: (context, _) {
                      return Transform.scale(
                        scale: _pulseAnimation.value,
                        child: SizedBox(
                          width: 200,
                          height: 200,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Outer glow ring
                              Container(
                                width: 190,
                                height: 190,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF58A6FF)
                                          .withOpacity(_glowAnimation.value),
                                      blurRadius: 40,
                                      spreadRadius: 10,
                                    ),
                                  ],
                                ),
                              ),
                              // Orbiting dots
                              ...List.generate(6, (i) {
                                final angle = _orbitController.value *
                                    2 *
                                    math.pi +
                                    (i * math.pi / 3);
                                return Transform.translate(
                                  offset: Offset(
                                    85 * math.cos(angle),
                                    85 * math.sin(angle),
                                  ),
                                  child: Container(
                                    width: i % 2 == 0 ? 8 : 5,
                                    height: i % 2 == 0 ? 8 : 5,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: i % 2 == 0
                                          ? const Color(0xFF58A6FF)
                                          : const Color(0xFF238636),
                                    ),
                                  ),
                                );
                              }),
                              // Avatar circle
                              Container(
                                width: 150,
                                height: 150,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Color(0xFF58A6FF),
                                      Color(0xFF238636)
                                    ],
                                  ),
                                  border: Border.all(
                                    color: const Color(0xFF58A6FF)
                                        .withOpacity(0.5),
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(
                                  FontAwesomeIcons.cloud,
                                  size: 60,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 30),
                // Name with shimmer effect
                FadeIn(
                  duration: const Duration(milliseconds: 800),
                  delay: 0.2,
                  child: _ShimmerText(
                    text: 'Sanjeev R',
                    style: GoogleFonts.spaceMono(
                      fontSize: 52,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFC9D1D9),
                      letterSpacing: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Animated role badge
                FadeIn(
                  duration: const Duration(milliseconds: 800),
                  delay: 0.4,
                  child: AnimatedBuilder(
                    animation: _glowAnimation,
                    builder: (context, _) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: const Color(0xFF58A6FF)
                                .withOpacity(0.6 + _glowAnimation.value * 0.4),
                            width: 1.5,
                          ),
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF58A6FF)
                                  .withOpacity(0.1 + _glowAnimation.value * 0.1),
                              const Color(0xFF238636)
                                  .withOpacity(0.1 + _glowAnimation.value * 0.1),
                            ],
                          ),
                        ),
                        child: Text(
                          '⚡ DevOps Engineer',
                          style: GoogleFonts.spaceMono(
                            fontSize: 18,
                            color: const Color(0xFF58A6FF),
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                FadeIn(
                  duration: const Duration(milliseconds: 800),
                  delay: 0.6,
                  child: AnimatedTextKit(
                    animatedTexts: [
                      TypewriterAnimatedText(
                        '> Cloud Infrastructure',
                        textStyle: GoogleFonts.spaceMono(
                          fontSize: 16,
                          color: const Color(0xFF238636),
                        ),
                        speed: const Duration(milliseconds: 60),
                      ),
                      TypewriterAnimatedText(
                        '> CI/CD Pipelines',
                        textStyle: GoogleFonts.spaceMono(
                          fontSize: 16,
                          color: const Color(0xFF238636),
                        ),
                        speed: const Duration(milliseconds: 60),
                      ),
                      TypewriterAnimatedText(
                        '> Kubernetes & Docker',
                        textStyle: GoogleFonts.spaceMono(
                          fontSize: 16,
                          color: const Color(0xFF238636),
                        ),
                        speed: const Duration(milliseconds: 60),
                      ),
                      TypewriterAnimatedText(
                        '> AWS Automation',
                        textStyle: GoogleFonts.spaceMono(
                          fontSize: 16,
                          color: const Color(0xFF238636),
                        ),
                        speed: const Duration(milliseconds: 60),
                      ),
                    ],
                    repeatForever: true,
                    pause: const Duration(milliseconds: 1000),
                  ),
                ),
                const SizedBox(height: 40),
                FadeIn(
                  duration: const Duration(milliseconds: 800),
                  delay: 0.8,
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    runSpacing: 12,
                    children: [
                      _AnimatedHeroButton(
                        text: 'View Projects',
                        color: const Color(0xFF238636),
                        icon: FontAwesomeIcons.folderOpen,
                        onPressed: widget.onViewProjects ?? () {},
                      ),
                      _AnimatedHeroButton(
                        text: 'Contact Me',
                        color: const Color(0xFF58A6FF),
                        icon: FontAwesomeIcons.envelope,
                        onPressed: widget.onContactMe ?? () {},
                      ),
                      _AnimatedHeroButton(
                        text: 'Resume',
                        color: const Color(0xFF8B949E),
                        icon: FontAwesomeIcons.download,
                        onPressed: widget.onResume ?? () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          )],
      ),
    );
  }

}

class _ShimmerText extends StatefulWidget {
  final String text;
  final TextStyle style;
  const _ShimmerText({required this.text, required this.style});

  @override
  State<_ShimmerText> createState() => _ShimmerTextState();
}

class _ShimmerTextState extends State<_ShimmerText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(seconds: 3))
      ..repeat();
    _animation = Tween<double>(begin: -1, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: const [
                Color(0xFFC9D1D9),
                Color(0xFFFFFFFF),
                Color(0xFF58A6FF),
                Color(0xFFFFFFFF),
                Color(0xFFC9D1D9),
              ],
              stops: [
                0.0,
                (_animation.value - 0.1).clamp(0.0, 1.0),
                _animation.value.clamp(0.0, 1.0),
                (_animation.value + 0.1).clamp(0.0, 1.0),
                1.0,
              ],
            ).createShader(bounds);
          },
          child: Text(widget.text, style: widget.style),
        );
      },
    );
  }
}

class _AnimatedHeroButton extends StatefulWidget {
  final String text;
  final Color color;
  final IconData icon;
  final VoidCallback onPressed;

  const _AnimatedHeroButton({
    required this.text,
    required this.color,
    required this.icon,
    required this.onPressed,
  });

  @override
  State<_AnimatedHeroButton> createState() => _AnimatedHeroButtonState();
}

class _AnimatedHeroButtonState extends State<_AnimatedHeroButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  bool _hovering = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.07).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _hovering = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _hovering = false);
        _controller.reverse();
      },
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: _hovering
                ? [
              BoxShadow(
                color: widget.color.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 2,
              )
            ]
                : [],
          ),
          child: ElevatedButton.icon(
            onPressed: widget.onPressed,
            icon: FaIcon(widget.icon, size: 14),
            label: Text(
              widget.text,
              style: GoogleFonts.spaceMono(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.color,
              foregroundColor: Colors.white,
              padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
          ),
        ),
      ),
    );
  }
}

class ParticlePainter extends CustomPainter {
  final double progress;
  final List<_Particle> _particles = [];

  ParticlePainter(this.progress) {
    final rng = math.Random(42);
    for (int i = 0; i < 60; i++) {
      _particles.add(_Particle(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        size: rng.nextDouble() * 2 + 0.5,
        speed: rng.nextDouble() * 0.3 + 0.05,
        opacity: rng.nextDouble() * 0.5 + 0.1,
        color: i % 3 == 0
            ? const Color(0xFF58A6FF)
            : i % 3 == 1
            ? const Color(0xFF238636)
            : const Color(0xFF8B949E),
      ));
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in _particles) {
      final dy = (p.y + progress * p.speed) % 1.0;
      final paint = Paint()
        ..color = p.color.withOpacity(p.opacity)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(
        Offset(p.x * size.width, dy * size.height),
        p.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(ParticlePainter oldDelegate) => true;
}

class _Particle {
  final double x, y, size, speed, opacity;
  final Color color;
  _Particle(
      {required this.x,
        required this.y,
        required this.size,
        required this.speed,
        required this.opacity,
        required this.color});
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF58A6FF).withOpacity(0.04)
      ..strokeWidth = 1;
    const spacing = 60.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}