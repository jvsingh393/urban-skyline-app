import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../theme/colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _call() async {
    final url = Uri.parse('tel:+919599662633');
    if (await canLaunchUrl(url)) await launchUrl(url);
  }

  void _email() async {
    final url = Uri.parse('mailto:theurbanskylinerealty@gmail.com?subject=Property Enquiry');
    if (await canLaunchUrl(url)) await launchUrl(url);
  }

  void _openMaps() async {
    _launchUrl('https://maps.app.goo.gl/AvKgQgaA5p5p2y5P7');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: AppColors.navy,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.navy, AppColors.navyLight],
                      ),
                    ),
                  ),
                  // Decorative circles
                  Positioned(
                    right: -40,
                    top: -30,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withOpacity(0.08), width: 40),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'ABOUT US',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: AppColors.gold,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 3,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Building Dreams,\nOne Home at a Time',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Story
                  _SectionTitle('Our Story'),
                  const SizedBox(height: 12),
                  Text(
                    'Urban Skyline Pvt. Ltd. was founded with a singular vision — to make premium real estate accessible to discerning buyers in Gurgaon and Delhi NCR. Over 15 years, we have evolved from a boutique consultancy to one of the most trusted names in luxury residential real estate.',
                    style: GoogleFonts.inter(fontSize: 14, color: AppColors.textDark, height: 1.7),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Based in Gurgaon, we proudly serve a diverse clientele, from first-time buyers to seasoned investors, delivering unmatched value across the city\'s most sought-after residential and commercial locations.',
                    style: GoogleFonts.inter(fontSize: 14, color: AppColors.textDark, height: 1.7),
                  ),
                  const SizedBox(height: 32),

                  // Leadership
                  _SectionTitle('Leadership'),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.navy, AppColors.navyLight],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(60),
                          child: CachedNetworkImage(
                            imageUrl: 'https://piqhnzjecgepxaxhpyva.supabase.co/storage/v1/object/sign/Urban%20Skyline%20Realty/Shubham%20Photo.png?token=eyJraWQiOiJzdG9yYWdlLXVybC1zaWduaW5nLWtleV85ZmQ3ODZhNC1hNTI3LTRjOGEtYTFjNy04OGYwNDMyYjQ3ODIiLCJhbGciOiJIUzI1NiJ9.eyJ1cmwiOiJVcmJhbiBTa3lsaW5lIFJlYWx0eS9TaHViaGFtIFBob3RvLnBuZyIsImlhdCI6MTc2NzEwMDkzNSwiZXhwIjoxNzk4NjM2OTM1fQ.AcRoqJci4WCXR1kYJ24F9ihcD_8k42efb-8x3zCTEgQ',
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                            placeholder: (_, __) => Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.1),
                              ),
                              child: const Center(child: CircularProgressIndicator(color: AppColors.gold)),
                            ),
                            errorWidget: (_, __, ___) => Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.15),
                              ),
                              child: Center(
                                child: Text(
                                  'SB',
                                  style: GoogleFonts.playfairDisplay(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Shubham Bansal',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Director, Urban Skyline Pvt Ltd',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.gold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'With over 8 years of experience in Gurgaon\'s real estate market, Shubham Bansal leads Urban Skyline with a vision to transform how people experience property investment. His deep understanding of market dynamics and commitment to client satisfaction has established Urban Skyline as a trusted name in luxury real estate.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: Colors.white.withOpacity(0.8),
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Stats — Achievements & Recognition
                  _SectionTitle('Achievements & Recognition'),
                  const SizedBox(height: 16),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.3,
                    children: const [
                      _StatCard(value: '500+', label: 'Properties Sold', subtitle: 'Successfully closed transactions', icon: Icons.home_rounded),
                      _StatCard(value: '15+', label: 'Years Experience', subtitle: 'In luxury real estate', icon: Icons.calendar_today_rounded),
                      _StatCard(value: '500+Cr', label: 'Sales Volume', subtitle: 'Total transaction value', icon: Icons.trending_up_rounded),
                      _StatCard(value: '98%', label: 'Client Satisfaction', subtitle: 'Happy client rate', icon: Icons.star_rounded),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Core Principles
                  _SectionTitle('Core Principles'),
                  const SizedBox(height: 12),
                  _MissionCard(
                    icon: Icons.verified_rounded,
                    title: 'Integrity',
                    desc: 'We believe in transparent, ethical practices that earn trust and build lasting relationships.',
                  ),
                  const SizedBox(height: 10),
                  _MissionCard(
                    icon: Icons.insights_rounded,
                    title: 'Expertise',
                    desc: 'With in-depth market insights and years of experience, we offer our clients a strategic edge in every transaction.',
                  ),
                  const SizedBox(height: 10),
                  _MissionCard(
                    icon: Icons.person_pin_rounded,
                    title: 'Personalised Service',
                    desc: 'No two clients are the same—and neither are their needs. We tailor our services to match your unique goals and preferences.',
                  ),
                  const SizedBox(height: 32),

                  // Contact info
                  _SectionTitle('Visit Us'),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.borderGray),
                    ),
                    child: Column(
                      children: [
                        _InfoRow(
                          icon: Icons.location_on_rounded,
                          text: 'Shop No.194, 1st Floor, Paras Quartier, Sector 2, Gwal Pahari, Gurugram, Haryana 122003',
                          onTap: _openMaps,
                        ),
                        const Divider(height: 20),
                        _InfoRow(
                          icon: Icons.access_time_rounded,
                          text: 'Mon–Fri: 8AM–8PM · Sat–Sun: 9AM–9PM',
                        ),
                        const Divider(height: 20),
                        _InfoRow(
                          icon: Icons.phone_rounded,
                          text: '+91-9599662633',
                          onTap: _call,
                        ),
                        const Divider(height: 20),
                        _InfoRow(
                          icon: Icons.email_rounded,
                          text: 'theurbanskylinerealty@gmail.com',
                          onTap: _email,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 20)),
        const SizedBox(height: 4),
        Container(height: 3, width: 32, color: AppColors.gold),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final String subtitle;
  final IconData icon;
  const _StatCard({required this.value, required this.label, required this.subtitle, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.navy, AppColors.navyLight],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: AppColors.gold, size: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white,
                ),
              ),
              Text(
                label,
                style: GoogleFonts.inter(fontSize: 11, color: Colors.white.withOpacity(0.9), fontWeight: FontWeight.w600),
              ),
              Text(
                subtitle,
                style: GoogleFonts.inter(fontSize: 10, color: Colors.white.withOpacity(0.6)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MissionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const _MissionCard({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.navy.withOpacity(0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.navy, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.navy)),
                const SizedBox(height: 4),
                Text(desc, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textDark, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onTap;
  const _InfoRow({required this.icon, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.navy),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: onTap != null ? AppColors.navy : AppColors.textDark,
                height: 1.4,
                decoration: onTap != null ? TextDecoration.underline : null,
              ),
            ),
          ),
          if (onTap != null)
            const Icon(Icons.chevron_right, size: 16, color: AppColors.textLight),
        ],
      ),
    );
  }
}
