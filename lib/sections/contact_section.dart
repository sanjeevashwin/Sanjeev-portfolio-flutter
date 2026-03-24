import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/fade_in.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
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
          _SectionHeader(title: 'Get In Touch'),
          const SizedBox(height: 20),
          FadeIn(
            duration: const Duration(milliseconds: 600),
            delay: 0.1,
            child: Text(
              "Have a project or want to work together?\nLet's connect!",
              textAlign: TextAlign.center,
              style: GoogleFonts.spaceMono(
                fontSize: 15,
                color: const Color(0xFF8B949E),
                height: 1.7,
              ),
            ),
          ),
          const SizedBox(height: 50),

          // Contact cards
          FadeIn(
            duration: const Duration(milliseconds: 600),
            delay: 0.2,
            child: _ContactCard(
              icon: FontAwesomeIcons.envelope,
              label: 'Email',
              value: 'sanjeevashwin045@gmail.com',
              color: const Color(0xFF58A6FF),
              onTap: () => _launchEmail('sanjeevashwin045@gmail.com'),
            ),
          ),
          const SizedBox(height: 16),
          FadeIn(
            duration: const Duration(milliseconds: 600),
            delay: 0.3,
            child: _ContactCard(
              icon: FontAwesomeIcons.linkedin,
              label: 'LinkedIn',
              value: 'linkedin.com/in/sanjeevramasamy',
              color: const Color(0xFF0A66C2),
              onTap: () =>
                  _launchUrl('https://linkedin.com/in/sanjeevramasamy'),
            ),
          ),

          const SizedBox(height: 60),

          // Animated CTA
          FadeIn(
            duration: const Duration(milliseconds: 600),
            delay: 0.5,
            child: AnimatedBuilder(
              animation: _glowAnimation,
              builder: (context, _) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF58A6FF)
                            .withOpacity(_glowAnimation.value * 0.4),
                        blurRadius: 30,
                        spreadRadius: 4,
                      )
                    ],
                  ),
                  child: _SendMessageButton(
                    onPressed: () => _launchEmail('sanjeevashwin045@gmail.com'),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 60),
          // Footer
          FadeIn(
            duration: const Duration(milliseconds: 600),
            delay: 0.6,
            child: Column(
              children: [
                Container(
                  height: 1,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Color(0xFF30363D),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Built with ',
                      style: GoogleFonts.spaceMono(
                        fontSize: 13,
                        color: const Color(0xFF8B949E),
                      ),
                    ),
                    const FaIcon(FontAwesomeIcons.heart,
                        size: 12, color: Color(0xFFF78166)),
                    Text(
                      ' by Sanjeev R · 2025',
                      style: GoogleFonts.spaceMono(
                        fontSize: 13,
                        color: const Color(0xFF8B949E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _launchEmail(String email) async {
    // Try to open Gmail directly first
    final Uri gmailUri = Uri.parse('https://mail.google.com/mail/?view=cm&to=$email&subject=Portfolio Contact&body=Hi Sanjeev, I came across your portfolio and wanted to connect...');
    
    if (await canLaunchUrl(gmailUri)) {
      await launchUrl(gmailUri, mode: LaunchMode.externalApplication);
    } else {
      // Fallback to default mail client
      final Uri mailtoUri = Uri(
        scheme: 'mailto',
        path: email,
        query: 'subject=Portfolio Contact&body=Hi Sanjeev, I came across your portfolio and wanted to connect...',
      );
      if (await canLaunchUrl(mailtoUri)) {
        await launchUrl(mailtoUri, mode: LaunchMode.externalApplication);
      }
    }
  }

  void _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }
}

class _ContactCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final VoidCallback onTap;

  const _ContactCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.onTap,
  });

  @override
  State<_ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<_ContactCard>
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
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1117),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _hovering
                    ? widget.color
                    : const Color(0xFF30363D),
                width: 1.5,
              ),
              boxShadow: _hovering
                  ? [
                BoxShadow(
                  color: widget.color.withOpacity(0.2),
                  blurRadius: 20,
                )
              ]
                  : [],
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: widget.color
                        .withOpacity(_hovering ? 0.2 : 0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: FaIcon(widget.icon,
                      size: 22, color: widget.color),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.label,
                        style: GoogleFonts.spaceMono(
                          fontSize: 12,
                          color: const Color(0xFF8B949E),
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.value,
                        style: GoogleFonts.spaceMono(
                          fontSize: 15,
                          color: _hovering
                              ? widget.color
                              : const Color(0xFFC9D1D9),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  transform: Matrix4.translationValues(
                      _hovering ? 4 : 0, 0, 0),
                  child: FaIcon(
                    FontAwesomeIcons.arrowRight,
                    size: 16,
                    color: _hovering
                        ? widget.color
                        : const Color(0xFF8B949E),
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

class _SendMessageButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _SendMessageButton({required this.onPressed});

  @override
  State<_SendMessageButton> createState() => _SendMessageButtonState();
}

class _SendMessageButtonState extends State<_SendMessageButton>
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
        child: ElevatedButton.icon(
          onPressed: widget.onPressed,
          icon: const FaIcon(FontAwesomeIcons.paperPlane, size: 16),
          label: Text(
            'Say Hello',
            style: GoogleFonts.spaceMono(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF58A6FF),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
                horizontal: 40, vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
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