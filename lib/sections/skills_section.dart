import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../widgets/fade_in.dart';

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final skills = {
    'Cloud': ['AWS', 'Azure'],
    'DevOps': ['Jenkins', 'GitHub Actions', 'AWS CodePipeline'],
    'Containers': ['Docker', 'Kubernetes'],
    'Monitoring': ['Prometheus', 'Grafana', 'Nagios'],
    'Automation': ['Ansible', 'Shell scripting'],
    'Networking': ['VPC', 'IAM', 'Security Groups'],
    'Servers': ['Nginx', 'Apache'],
    'Operating Systems': ['Linux', 'Windows', 'macOS'],
  };

  final icons = {
    'AWS': FontAwesomeIcons.aws,
    'Azure': FontAwesomeIcons.microsoft,
    'Jenkins': FontAwesomeIcons.jenkins,
    'GitHub Actions': FontAwesomeIcons.github,
    'AWS CodePipeline': FontAwesomeIcons.aws,
    'Docker': FontAwesomeIcons.docker,
    'Kubernetes': FontAwesomeIcons.dharmachakra,
    'Prometheus': FontAwesomeIcons.chartLine,
    'Grafana': FontAwesomeIcons.chartArea,
    'Nagios': FontAwesomeIcons.server,
    'Ansible': FontAwesomeIcons.cogs,
    'Shell scripting': FontAwesomeIcons.terminal,
    'VPC': FontAwesomeIcons.networkWired,
    'IAM': FontAwesomeIcons.userShield,
    'Security Groups': FontAwesomeIcons.shieldAlt,
    'Nginx': FontAwesomeIcons.server,
    'Apache': FontAwesomeIcons.server,
    'Linux': FontAwesomeIcons.linux,
    'Windows': FontAwesomeIcons.windows,
    'macOS': FontAwesomeIcons.apple,
  };

  // Category accent colors
  final categoryColors = {
    'Cloud': const Color(0xFF58A6FF),
    'DevOps': const Color(0xFF238636),
    'Containers': const Color(0xFF1F6FEB),
    'Monitoring': const Color(0xFFE3B341),
    'Automation': const Color(0xFFBC8CFF),
    'Networking': const Color(0xFF58A6FF),
    'Servers': const Color(0xFF56D364),
    'Operating Systems': const Color(0xFFF78166),
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    Future.delayed(const Duration(milliseconds: 200), () {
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
    final entries = skills.entries.toList();
    return FadeIn(
      duration: const Duration(milliseconds: 800),
      child: Container(
        // key: key,
        padding: const EdgeInsets.all(60.0),
        color: const Color(0xFF161B22),
        child: Column(
          children: [
            _SectionHeader(title: 'Skills'),
            const SizedBox(height: 50),
            ...entries.asMap().entries.map((mapEntry) {
              final index = mapEntry.key;
              final entry = mapEntry.value;
              final color =
                  categoryColors[entry.key] ?? const Color(0xFF58A6FF);
              return FadeIn(
                duration: const Duration(milliseconds: 600),
                delay: 0.08 * index,
                child: _SkillCategory(
                  category: entry.key,
                  skills: entry.value,
                  icons: icons,
                  color: color,
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

class _SkillCategory extends StatefulWidget {
  final String category;
  final List<String> skills;
  final Map<String, IconData> icons;
  final Color color;

  const _SkillCategory({
    required this.category,
    required this.skills,
    required this.icons,
    required this.color,
  });

  @override
  State<_SkillCategory> createState() => _SkillCategoryState();
}

class _SkillCategoryState extends State<_SkillCategory>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnim;
  bool _expanded = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    _expandAnim =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0D1117),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF30363D)),
        ),
        child: Column(
          children: [
            // Category header
            InkWell(
              onTap: () {
                setState(() => _expanded = !_expanded);
                _expanded ? _controller.forward() : _controller.reverse();
              },
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 24,
                      decoration: BoxDecoration(
                        color: widget.color,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      widget.category,
                      style: GoogleFonts.spaceMono(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: widget.color,
                        letterSpacing: 1,
                      ),
                    ),
                    const Spacer(),
                    AnimatedRotation(
                      turns: _expanded ? 0 : -0.25,
                      duration: const Duration(milliseconds: 300),
                      child: Icon(Icons.keyboard_arrow_down,
                          color: widget.color, size: 20),
                    ),
                  ],
                ),
              ),
            ),
            // Skill chips
            SizeTransition(
              sizeFactor: _expandAnim,
              child: Padding(
                padding:
                const EdgeInsets.fromLTRB(24, 0, 24, 20),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: widget.skills.asMap().entries.map((e) {
                    final icon =
                        widget.icons[e.value] ?? FontAwesomeIcons.circle;
                    return FadeIn(
                      duration: const Duration(milliseconds: 400),
                      delay: e.key * 0.05,
                      child: _SkillChip(
                        skill: e.value,
                        icon: icon,
                        color: widget.color,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillChip extends StatefulWidget {
  final String skill;
  final IconData icon;
  final Color color;

  const _SkillChip(
      {required this.skill, required this.icon, required this.color});

  @override
  State<_SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<_SkillChip>
    with SingleTickerProviderStateMixin {
  bool _hovering = false;
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 1, end: 1.08)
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
          padding:
          const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: _hovering
                ? widget.color.withOpacity(0.12)
                : const Color(0xFF161B22),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _hovering ? widget.color : const Color(0xFF30363D),
              width: 1.5,
            ),
            boxShadow: _hovering
                ? [
              BoxShadow(
                color: widget.color.withOpacity(0.25),
                blurRadius: 12,
              )
            ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(widget.icon,
                  size: 16,
                  color: _hovering
                      ? widget.color
                      : const Color(0xFF8B949E)),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  widget.skill,
                  style: GoogleFonts.spaceMono(
                    fontSize: 13,
                    color: _hovering
                        ? widget.color
                        : const Color(0xFFC9D1D9),
                    fontWeight: _hovering
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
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