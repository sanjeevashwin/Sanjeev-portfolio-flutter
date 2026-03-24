import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../widgets/fade_in.dart';

class ExperienceSection extends StatefulWidget {
  const ExperienceSection({super.key});

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _lineController;
  late Animation<double> _lineAnimation;

  final List<Map<String, dynamic>> _experiences = [
    {
      'company': 'Bright UI Technologies',
      'position': 'Junior DevOps Engineer',
      'period': 'Oct 2025 – Present',
      'current': true,
      'color': const Color(0xFF238636),
      'responsibilities': [
        'Built CI/CD pipelines with GitHub Actions',
        'Managed secure secrets and repository security',
        'Deployed applications to AWS EC2',
        'Collaborated with development teams',
      ],
    },
    {
      'company': 'Ezio Solutions',
      'position': 'Junior DevOps Engineer',
      'period': 'Sep 2024 – Oct 2025',
      'current': false,
      'color': const Color(0xFF58A6FF),
      'responsibilities': [
        'Managed AWS infrastructure',
        'Built Jenkins pipelines',
        'Docker containerization',
        'Git version control',
      ],
    },
    {
      'company': 'Infinijith Apps & Technologies',
      'position': 'DevOps Intern',
      'period': 'Jan 2024 – Aug 2024',
      'current': false,
      'color': const Color(0xFF8B949E),
      'responsibilities': [
        'Docker containerization',
        'Jenkins pipelines',
        'Deployment automation',
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _lineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _lineAnimation =
        CurvedAnimation(parent: _lineController, curve: Curves.easeOut);

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _lineController.forward();
    });
  }

  @override
  void dispose() {
    _lineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    return Container(
      padding: EdgeInsets.all(isMobile ? 24.0 : 60.0),
      color: const Color(0xFF161B22),
      child: Column(
        children: [
          _SectionHeader(title: 'Experience'),
          const SizedBox(height: 60),
          Stack(
            children: [
              // Animated timeline line - hidden on mobile
              if (!ResponsiveBreakpoints.of(context).isMobile)
                Positioned(
                  left: MediaQuery.of(context).size.width / 2 - 60,
                  top: 0,
                  bottom: 0,
                  width: 2,
                  child: AnimatedBuilder(
                    animation: _lineAnimation,
                    builder: (context, _) {
                      return FractionallySizedBox(
                        heightFactor: _lineAnimation.value,
                        alignment: Alignment.topCenter,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xFF58A6FF),
                                Color(0xFF238636),
                                Color(0xFF30363D),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              // Experience cards
              Column(
                children: _experiences.asMap().entries.map((entry) {
                  final index = entry.key;
                  final exp = entry.value;
                  final isMobile = ResponsiveBreakpoints.of(context).isMobile;

                  return FadeIn(
                    duration: const Duration(milliseconds: 600),
                    delay: 0.2 * index,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 50),
                      child: isMobile
                          ? _ExperienceCard(
                              experience: exp,
                              alignment: Alignment.centerLeft,
                            )
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                if (index % 2 == 0) ...[
                                  Expanded(
                                    child: _ExperienceCard(
                                      experience: exp,
                                      alignment: Alignment.centerRight,
                                    ),
                                  ),
                                  _TimelineNode(
                                    color: exp['color'] as Color,
                                    current: exp['current'] as bool,
                                  ),
                                  const Expanded(child: SizedBox()),
                                ] else ...[
                                  const Expanded(child: SizedBox()),
                                  _TimelineNode(
                                    color: exp['color'] as Color,
                                    current: exp['current'] as bool,
                                  ),
                                  Expanded(
                                    child: _ExperienceCard(
                                      experience: exp,
                                      alignment: Alignment.centerLeft,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimelineNode extends StatefulWidget {
  final Color color;
  final bool current;
  const _TimelineNode({required this.color, required this.current});

  @override
  State<_TimelineNode> createState() => _TimelineNodeState();
}

class _TimelineNodeState extends State<_TimelineNode>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500))
      ..repeat(reverse: true);
    _pulse = Tween<double>(begin: 1.0, end: 1.5)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: Center(
        child: widget.current
            ? AnimatedBuilder(
          animation: _pulse,
          builder: (context, _) {
            return Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 28 * _pulse.value,
                  height: 28 * _pulse.value,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.color
                        .withOpacity(0.3 / _pulse.value),
                  ),
                ),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        widget.color,
                        widget.color.withOpacity(0.7)
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: widget.color.withOpacity(0.5),
                        blurRadius: 10,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                ),
              ],
            );
          },
        )
            : Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.color.withOpacity(0.4),
            border: Border.all(color: widget.color, width: 2),
          ),
        ),
      ),
    );
  }
}

class _ExperienceCard extends StatefulWidget {
  final Map<String, dynamic> experience;
  final Alignment alignment;
  const _ExperienceCard(
      {required this.experience, required this.alignment});

  @override
  State<_ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<_ExperienceCard>
    with SingleTickerProviderStateMixin {
  bool _hovering = false;
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _scale = Tween<double>(begin: 1, end: 1.02)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.experience['color'] as Color;
    final isCurrent = widget.experience['current'] as bool;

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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1117),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _hovering ? color : const Color(0xFF30363D),
                width: 1.5,
              ),
              boxShadow: _hovering
                  ? [
                BoxShadow(
                  color: color.withOpacity(0.2),
                  blurRadius: 20,
                )
              ]
                  : [],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.experience['company'] as String,
                        style: GoogleFonts.spaceMono(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ),
                    if (isCurrent)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFF238636).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: const Color(0xFF238636).withOpacity(0.5)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF238636),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Current',
                              style: GoogleFonts.spaceMono(
                                fontSize: 10,
                                color: const Color(0xFF238636),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  widget.experience['position'] as String,
                  style: GoogleFonts.spaceMono(
                    fontSize: 14,
                    color: const Color(0xFFC9D1D9),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.experience['period'] as String,
                  style: GoogleFonts.spaceMono(
                    fontSize: 12,
                    color: const Color(0xFF8B949E),
                  ),
                ),
                const SizedBox(height: 16),
                ...(widget.experience['responsibilities'] as List<String>)
                    .map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '▹ ',
                        style: TextStyle(
                          color: color,
                          fontSize: 14,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          r,
                          style: GoogleFonts.spaceMono(
                            fontSize: 13,
                            color: const Color(0xFFC9D1D9),
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ))
                    .toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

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