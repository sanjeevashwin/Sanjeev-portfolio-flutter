import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../widgets/fade_in.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {
        'name': 'Coylejax Deployment',
        'description': 'Full-stack app deployment with automated CI/CD and reverse proxy.',
        'technologies': ['AWS EC2', 'GitHub Actions', 'Nginx', 'MongoDB Atlas'],
        'icon': FontAwesomeIcons.server,
        'color': const Color(0xFF58A6FF),
        'tag': 'Production',
      },
      {
        'name': 'Plexusehr Referral App',
        'description': 'Secure healthcare referral system with encrypted data pipeline.',
        'technologies': ['AWS VPC', 'Docker', 'AWS CodePipeline', 'KMS'],
        'icon': FontAwesomeIcons.database,
        'color': const Color(0xFF238636),
        'tag': 'Healthcare',
      },
      {
        'name': 'ST Engineers Website',
        'description': 'Corporate web deployment with automated systemd service management.',
        'technologies': ['PHP on EC2', 'MySQL', 'systemd', 'Apache'],
        'icon': FontAwesomeIcons.globe,
        'color': const Color(0xFFE3B341),
        'tag': 'Corporate',
      },
      {
        'name': 'AI Applications Deployment',
        'description': 'Containerized AI apps with SSL termination and load balancing.',
        'technologies': ['Docker', 'AWS EC2', 'Nginx', 'SSL/TLS'],
        'icon': FontAwesomeIcons.robot,
        'color': const Color(0xFFBC8CFF),
        'tag': 'AI/ML',
      },
    ];

    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    return Container(
      padding: EdgeInsets.all(isMobile ? 24.0 : 60.0),
      color: const Color(0xFF0D1117),
      child: Column(
        children: [
          _SectionHeader(title: 'Projects'),
          const SizedBox(height: 50),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: ResponsiveBreakpoints.of(context).isMobile ? 1 : 2,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              childAspectRatio: ResponsiveBreakpoints.of(context).isMobile ? 1.3 : 1.15,
            ),
            itemCount: projects.length,
            itemBuilder: (context, index) {
              return FadeIn(
                duration: const Duration(milliseconds: 600),
                delay: 0.12 * index,
                child: _ProjectCard(project: projects[index]),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  const _ProjectCard({required this.project});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard>
    with SingleTickerProviderStateMixin {
  bool _hovering = false;
  late AnimationController _ctrl;
  late Animation<double> _scale;
  late Animation<double> _elevation;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 250));
    _scale = Tween<double>(begin: 1, end: 1.03)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _elevation = Tween<double>(begin: 0, end: 20)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.project['color'] as Color;
    return MouseRegion(
      onEnter: (_) {
        setState(() => _hovering = true);
        _ctrl.forward();
      },
      onExit: (_) {
        setState(() => _hovering = false);
        _ctrl.reverse();
      },
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, child) {
          return Transform.scale(
            scale: _scale.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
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
                    color: color.withOpacity(0.25),
                    blurRadius: _elevation.value * 2,
                    spreadRadius: 0,
                    offset: Offset(0, _elevation.value / 3),
                  )
                ]
                    : [],
              ),
              child: child,
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color
                        .withOpacity(_hovering ? 0.2 : 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: FaIcon(widget.project['icon'] as IconData,
                      size: 22, color: color),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: color.withOpacity(0.4), width: 1),
                  ),
                  child: Text(
                    widget.project['tag'] as String,
                    style: GoogleFonts.spaceMono(
                      fontSize: 11,
                      color: color,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              widget.project['name'] as String,
              style: GoogleFonts.spaceMono(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFC9D1D9),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.project['description'] as String,
              style: GoogleFonts.spaceMono(
                fontSize: 12,
                color: const Color(0xFF8B949E),
                height: 1.6,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            // Divider
            Container(
              height: 1,
              color: const Color(0xFF30363D),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children:
                (widget.project['technologies'] as List<String>)
                    .map((tech) => _TechBadge(tech: tech, color: color))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TechBadge extends StatelessWidget {
  final String tech;
  final Color color;
  const _TechBadge({required this.tech, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1117),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFF30363D)),
      ),
      child: Text(
        tech,
        style: GoogleFonts.spaceMono(
          fontSize: 11,
          color: color,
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