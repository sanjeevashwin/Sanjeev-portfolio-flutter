import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import '../sections/about_section.dart';
import '../sections/certifications_section.dart';
import '../sections/contact_section.dart';
import '../sections/experience_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';


class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _certificationsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 768;
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: isMobile
            ? IconButton(
                icon: const Icon(Icons.menu, color: Color(0xFFC9D1D9)),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              )
            : null,
        title: Text(
          'Sanjeev R',
          style: GoogleFonts.robotoMono(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF58A6FF),
          ),
        ),
        actions: isMobile
            ? []
            : [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildNavButton('About', () => _scrollToSection(_aboutKey)),
                      _buildNavButton('Skills', () => _scrollToSection(_skillsKey)),
                      _buildNavButton('Experience', () => _scrollToSection(_experienceKey)),
                      _buildNavButton('Projects', () => _scrollToSection(_projectsKey)),
                      _buildNavButton('Contact', () => _scrollToSection(_contactKey)),
                    ],
                  ),
                ),
              ],
      ),
      drawer: isMobile
          ? Drawer(
              backgroundColor: const Color(0xFF161B22),
              child: SafeArea(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    ListTile(
                      title: const Text('About'),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_aboutKey);
                      },
                    ),
                    ListTile(
                      title: const Text('Skills'),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_skillsKey);
                      },
                    ),
                    ListTile(
                      title: const Text('Experience'),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_experienceKey);
                      },
                    ),
                    ListTile(
                      title: const Text('Projects'),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_projectsKey);
                      },
                    ),
                    ListTile(
                      title: const Text('Contact'),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection(_contactKey);
                      },
                    ),
                  ],
                ),
              ),
            )
          : null,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            HeroSection(
              key: _heroKey,
              onViewProjects: () => _scrollToSection(_projectsKey),
              onContactMe: () => _scrollToSection(_contactKey),
              onResume: () => _launchResume(),
            ),
            AboutSection(key: _aboutKey),
            SkillsSection(key: _skillsKey),
            ExperienceSection(key: _experienceKey),
            ProjectsSection(key: _projectsKey),
            CertificationsSection(key: _certificationsKey),
            ContactSection(key: _contactKey),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(String text, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: GoogleFonts.inter(
            color: const Color(0xFFC9D1D9),
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  void _scrollToSection(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) return;

    // Delay ensures drawer close animation finishes before measuring offsets.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final box = targetContext.findRenderObject();
      if (box is RenderBox) {
        final offset = box.localToGlobal(Offset.zero);
        final double target = (_scrollController.offset + offset.dy - kToolbarHeight)
            .clamp(0.0, _scrollController.position.maxScrollExtent);
        _scrollController.animateTo(
          target,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _launchEmail(String email) async {
    final Uri uri = Uri(scheme: 'mailto', path: email);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  void _launchResume() async {
    // Open bundled PDF from /assets (served by Flutter Web build).
    // On web we must use an absolute URL including the current origin.
    final Uri uri;
    if (kIsWeb) {
      uri = Uri.base.resolve('assets/Sanjeev_DevOps_Engineer.pdf');
    } else {
      uri = Uri.parse('assets/Sanjeev_DevOps_Engineer.pdf');
    }

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
