import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../widgets/fade_in.dart';

class CertificationsSection extends StatelessWidget {
  const CertificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final certifications = [
      {
        'title': 'Cloud and DevOps Program',
        'issuer': 'Edureka',
        'icon': FontAwesomeIcons.cloud,
        'color': const Color(0xFF58A6FF),
        'year': '2024',
      },
      {
        'title': 'PGDCA',
        'issuer': 'Post Graduate Diploma in Computer Applications',
        'icon': FontAwesomeIcons.graduationCap,
        'color': const Color(0xFF238636),
        'year': '2023',
      },
    ];

    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    return Container(
      padding: EdgeInsets.all(isMobile ? 24.0 : 60.0),
      color: const Color(0xFF0D1117),
      child: Column(
        children: [
          _SectionHeader(title: 'Certifications'),
          const SizedBox(height: 50),
          ...certifications.asMap().entries.map((entry) {
            return FadeIn(
              duration: const Duration(milliseconds: 600),
              delay: 0.15 * entry.key,
              child: _CertCard(cert: entry.value),
            );
          }).toList(),
        ],
      ),
    );
  }
}

class _CertCard extends StatefulWidget {
  final Map<String, dynamic> cert;
  const _CertCard({required this.cert});

  @override
  State<_CertCard> createState() => _CertCardState();
}

class _CertCardState extends State<_CertCard>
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
    final color = widget.cert['color'] as Color;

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
          padding: const EdgeInsets.only(bottom: 20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF161B22),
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
            child: ResponsiveRowColumn(
              layout: ResponsiveBreakpoints.of(context).isMobile
                  ? ResponsiveRowColumnType.COLUMN
                  : ResponsiveRowColumnType.ROW,
              columnCrossAxisAlignment: CrossAxisAlignment.start,
              rowCrossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ResponsiveRowColumnItem(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: color.withOpacity(_hovering ? 0.2 : 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: FaIcon(
                      widget.cert['icon'] as IconData,
                      size: 28,
                      color: color,
                    ),
                  ),
                ),
                ResponsiveRowColumnItem(
                  child: const SizedBox(width: 20, height: 12),
                ),
                ResponsiveRowColumnItem(
                  rowFlex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.cert['title'] as String,
                        style: GoogleFonts.spaceMono(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFC9D1D9),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.cert['issuer'] as String,
                        style: GoogleFonts.spaceMono(
                          fontSize: 13,
                          color: const Color(0xFF8B949E),
                        ),
                      ),
                    ],
                  ),
                ),
                ResponsiveRowColumnItem(
                  child: const SizedBox(width: 20, height: 12),
                ),
                ResponsiveRowColumnItem(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: color.withOpacity(0.4)),
                        ),
                        child: Text(
                          widget.cert['year'] as String,
                          style: GoogleFonts.spaceMono(
                            fontSize: 12,
                            color: color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      FaIcon(
                        FontAwesomeIcons.certificate,
                        size: 16,
                        color: color.withOpacity(0.5),
                      ),
                    ],
                  ),
                ),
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