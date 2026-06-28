import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../theme/colors.dart';
import '../../data/properties_data.dart';
import '../../data/testimonials_data.dart';
import '../../models/property.dart';
import '../widgets/property_card.dart';
import '../properties/property_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _goToPropertyDetail(BuildContext context, Property p) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PropertyDetailScreen(property: p)),
    );
  }

  void _call() async {
    final url = Uri.parse('tel:+919599662633');
    if (await canLaunchUrl(url)) await launchUrl(url);
  }

  void _whatsApp() async {
    const message = 'Hello, I would like to know more about your properties.';
    final url = Uri.parse('https://wa.me/919599662633?text=${Uri.encodeComponent(message)}');
    if (await canLaunchUrl(url)) await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _HeroSection(onCall: _call, onWhatsApp: _whatsApp)),
          SliverToBoxAdapter(child: _StatsSection()),
          SliverToBoxAdapter(child: _FeaturedPropertiesSection(
            onPropertyTap: (p) => _goToPropertyDetail(context, p),
          )),
          SliverToBoxAdapter(child: _AboutTeaser()),
          SliverToBoxAdapter(child: _TestimonialsPreview()),
          SliverToBoxAdapter(child: _ContactCTA(onCall: _call, onWhatsApp: _whatsApp)),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

// ─── Hero Section ──────────────────────────────────────
class _HeroSection extends StatelessWidget {
  final VoidCallback onCall;
  final VoidCallback onWhatsApp;
  const _HeroSection({required this.onCall, required this.onWhatsApp});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 480,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: 'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=1200&q=80',
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(
              decoration: const BoxDecoration(gradient: AppColors.navyGradient),
            ),
            errorWidget: (_, __, ___) => Container(
              decoration: const BoxDecoration(gradient: AppColors.navyGradient),
            ),
          ),
          Container(decoration: const BoxDecoration(gradient: AppColors.heroGradient)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.gold, width: 2),
                          color: Colors.white.withOpacity(0.1),
                        ),
                        child: Center(
                          child: Text(
                            'US',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'URBAN SKYLINE',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 2,
                            ),
                          ),
                          Text(
                            'PRIVATE LIMITED',
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              color: AppColors.gold,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Hero text
                  Text(
                    'Find Your\nDream Home in\nGurgaon & Delhi',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Premium Properties · Expert Guidance · 15+ Years of Trust',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.8),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _scrollToProperties,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('View Properties'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: onWhatsApp,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.chat, size: 16),
                            const SizedBox(width: 6),
                            Text(
                              'Chat',
                              style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _scrollToProperties() {}
}

// ─── Stats Section ─────────────────────────────────────
class _StatsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.navy,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Row(
        children: [
          _StatItem(value: '500+', label: 'Properties\nSold'),
          _Divider(),
          _StatItem(value: '15+', label: 'Years\nExperience'),
          _Divider(),
          _StatItem(value: '500+Cr', label: 'Sales\nVolume'),
          _Divider(),
          _StatItem(value: '98%', label: 'Client\nSatisfaction'),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.playfairDisplay(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppColors.gold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: Colors.white.withOpacity(0.7),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 40, color: Colors.white.withOpacity(0.2));
  }
}

// ─── Featured Properties ───────────────────────────────
class _FeaturedPropertiesSection extends StatelessWidget {
  final void Function(Property) onPropertyTap;
  const _FeaturedPropertiesSection({required this.onPropertyTap});

  @override
  Widget build(BuildContext context) {
    final featured = featuredProperties;
    return Padding(
      padding: const EdgeInsets.only(top: 36, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Featured Properties',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: 4),
                    Container(height: 3, width: 40, color: AppColors.gold),
                  ],
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'See All',
                    style: GoogleFonts.inter(
                      color: AppColors.navy,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 360,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: featured.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(right: index < featured.length - 1 ? 16 : 0),
                  child: PropertyCard(
                    property: featured[index],
                    onTap: () => onPropertyTap(featured[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── About Teaser ──────────────────────────────────────
class _AboutTeaser extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.navy, AppColors.navyLight],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Who We Are',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.gold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Gurgaon\'s Trusted\nReal Estate Partner',
            style: GoogleFonts.playfairDisplay(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Based in Gurgaon, we help families find their dream homes and investors uncover high-growth properties. We understand the challenges of today\'s market and guide you every step of the way.',
            style: GoogleFonts.inter(
              fontSize: 13,
              color: Colors.white.withOpacity(0.8),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.location_on, size: 14, color: AppColors.gold),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Paras Quartier, Sector 2, Gwal Pahari, Gurugram',
                  style: GoogleFonts.inter(fontSize: 12, color: Colors.white.withOpacity(0.7)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Testimonials Preview ──────────────────────────────
class _TestimonialsPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final preview = allTestimonials.take(2).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Wall of Love', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 4),
          Container(height: 3, width: 40, color: AppColors.gold),
          const SizedBox(height: 6),
          Text(
            'What our clients say',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          ...preview.map((t) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.borderGray),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColors.navy,
                            child: Text(
                              t.initials,
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t.name,
                                  style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  t.propertyName,
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: AppColors.textMid,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.star_rounded, color: AppColors.gold, size: 16),
                              const SizedBox(width: 2),
                              Text(
                                t.rating.toString(),
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '"${t.review}"',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.textDark,
                          height: 1.5,
                          fontStyle: FontStyle.italic,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

// ─── Contact CTA ───────────────────────────────────────
class _ContactCTA extends StatelessWidget {
  final VoidCallback onCall;
  final VoidCallback onWhatsApp;
  const _ContactCTA({required this.onCall, required this.onWhatsApp});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.goldXLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ready to find your\ndream property?',
            style: GoogleFonts.playfairDisplay(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Our experts are available Mon–Fri: 8AM–8PM · Sat–Sun: 9AM–9PM',
            style: GoogleFonts.inter(fontSize: 13, color: AppColors.textDark),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onCall,
                  icon: const Icon(Icons.phone, size: 16),
                  label: const Text('Call Now'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onWhatsApp,
                  icon: const Icon(Icons.chat, size: 16),
                  label: const Text('WhatsApp'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.whatsAppGreen,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
