import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../widgets/fade_in.dart';

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _barAnimation;

  final List<Map<String, dynamic>> _stats = [
    {'label': 'Years Experience', 'value': '1+', 'icon': Icons.work_outline},
    {'label': 'Projects Deployed', 'value': '10+', 'icon': Icons.rocket_launch},
    {'label': 'AWS Services', 'value': '15+', 'icon': Icons.cloud_outlined},
    {'label': 'Pipelines Built', 'value': '20+', 'icon': Icons.account_tree_outlined},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _barAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    return FadeIn(
      duration: const Duration(milliseconds: 800),
      child: Container(
        padding: EdgeInsets.all(isMobile ? 24.0 : 60.0),
        color: const Color(0xFF0D1117),
        child: Column(
          children: [
            _SectionHeader(title: 'About Me'),
            const SizedBox(height: 50),

            // Stats Row
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 16,
              runSpacing: 16,
              children: _stats.asMap().entries.map((e) {
                return FadeIn(
                  duration: const Duration(milliseconds: 600),
                  delay: 0.1 * e.key,
                  child: _StatCard(stat: e.value),
                );
              }).toList(),
            ),

            const SizedBox(height: 50),

            // About card with animated border
            FadeIn(
              duration: const Duration(milliseconds: 800),
              delay: 0.4,
              child: _AnimatedBorderCard(
                child: Column(
                  children: [
                    // Terminal-style header
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: const BoxDecoration(
                        color: Color(0xFF161B22),
                        borderRadius:
                        BorderRadius.vertical(top: Radius.circular(10)),
                      ),
                      child: Row(
                        children: [
                          _dot(const Color(0xFFFF5F57)),
                          const SizedBox(width: 6),
                          _dot(const Color(0xFFFFBD2E)),
                          const SizedBox(width: 6),
                          _dot(const Color(0xFF28C840)),
                          const SizedBox(width: 12),
                          Text(
                            'about.sh',
                            style: GoogleFonts.spaceMono(
                              fontSize: 12,
                              color: const Color(0xFF8B949E),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(28),
                      decoration: const BoxDecoration(
                        color: Color(0xFF0D1117),
                        borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(10)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '\$who Am I',
                            style: GoogleFonts.spaceMono(
                              fontSize: 14,
                              color: const Color(0xFF238636),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'DevOps Engineer with 1+ years of experience in building CI/CD '
                                'pipelines, deploying cloud infrastructure on AWS, and managing '
                                'containerized environments using Docker and Kubernetes. '
                                'Passionate about automation, infrastructure-as-code, and '
                                'delivering reliable, scalable systems.',
                            style: GoogleFonts.spaceMono(
                              fontSize: 14,
                              color: const Color(0xFFC9D1D9),
                              height: 1.8,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            '\$location',
                            style: GoogleFonts.spaceMono(
                              fontSize: 14,
                              color: const Color(0xFF238636),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Tiruppur, Tamil Nadu, India',
                            style: GoogleFonts.spaceMono(
                              fontSize: 14,
                              color: const Color(0xFF58A6FF),
                            ),
                          ),
                        ],
                      ),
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

  Widget _dot(Color color) => Container(
    width: 12,
    height: 12,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

class _StatCard extends StatefulWidget {
  final Map<String, dynamic> stat;
  const _StatCard({required this.stat});

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard>
    with SingleTickerProviderStateMixin {
  bool _hovering = false;
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _scale = Tween<double>(begin: 1, end: 1.05)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _hovering = true);
        _ctrl.forward();
      },
      onExit: (_) {
        setState(() => _hovering = false);
        _ctrl.reverse();
      },
      child: ScaleTransition(
        scale: _scale,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 10),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
          decoration: BoxDecoration(
            color: const Color(0xFF161B22),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hovering
                  ? const Color(0xFF58A6FF)
                  : const Color(0xFF30363D),
              width: 1.5,
            ),
            boxShadow: _hovering
                ? [
              BoxShadow(
                color: const Color(0xFF58A6FF).withOpacity(0.2),
                blurRadius: 20,
              )
            ]
                : [],
          ),
          child: Column(
            children: [
              Icon(widget.stat['icon'],
                  color: const Color(0xFF58A6FF), size: 26),
              const SizedBox(height: 8),
              Text(
                widget.stat['value'],
                style: GoogleFonts.spaceMono(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF58A6FF),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.stat['label'],
                style: GoogleFonts.spaceMono(
                  fontSize: 11,
                  color: const Color(0xFF8B949E),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedBorderCard extends StatefulWidget {
  final Widget child;
  const _AnimatedBorderCard({required this.child});

  @override
  State<_AnimatedBorderCard> createState() => _AnimatedBorderCardState();
}

class _AnimatedBorderCardState extends State<_AnimatedBorderCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 4))
      ..repeat();
    _anim = Tween<double>(begin: 0, end: 1).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: SweepGradient(
              center: Alignment.center,
              startAngle: 0,
              endAngle: 2 * math_pi,
              transform: GradientRotation(_anim.value * 2 * math_pi),
              colors: const [
                Color(0xFF58A6FF),
                Color(0xFF238636),
                Color(0xFF30363D),
                Color(0xFF30363D),
                Color(0xFF58A6FF),
              ],
            ),
          ),
          padding: const EdgeInsets.all(1.5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(11),
            child: widget.child,
          ),
        );
      },
    );
  }
}

// ignore: constant_identifier_names
const math_pi = 3.14159265358979;

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: GoogleFonts.spaceMono(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: const Color(0xFFC9D1D9),
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: 60,
          height: 3,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF58A6FF), Color(0xFF238636)],
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}