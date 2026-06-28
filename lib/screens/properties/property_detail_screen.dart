import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/property.dart';
import '../../theme/colors.dart';

class PropertyDetailScreen extends StatefulWidget {
  final Property property;
  const PropertyDetailScreen({super.key, required this.property});

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  int _currentImage = 0;
  bool _showEnquiryForm = false;
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _call() async {
    final url = Uri.parse('tel:+919599662633');
    if (await canLaunchUrl(url)) await launchUrl(url);
  }

  void _whatsApp() async {
    final msg = 'Hello, I am interested in ${widget.property.name} at ${widget.property.location}. Please share more details.';
    final url = Uri.parse('https://wa.me/919599662633?text=${Uri.encodeComponent(msg)}');
    if (await canLaunchUrl(url)) await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.property;
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Image gallery
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                backgroundColor: AppColors.navy,
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back_rounded, color: AppColors.navy),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      PageView.builder(
                        itemCount: p.galleryUrls.length,
                        onPageChanged: (i) => setState(() => _currentImage = i),
                        itemBuilder: (_, i) => CachedNetworkImage(
                          imageUrl: p.galleryUrls[i],
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(color: AppColors.lightGray),
                          errorWidget: (_, __, ___) => Container(
                            color: AppColors.lightGray,
                            child: const Icon(Icons.apartment, size: 80, color: AppColors.navy),
                          ),
                        ),
                      ),
                      // Page indicator
                      Positioned(
                        bottom: 16,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            p.galleryUrls.length,
                            (i) => AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: _currentImage == i ? 20 : 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: _currentImage == i ? AppColors.gold : Colors.white.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Price
                      Positioned(
                        top: 100,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppColors.navy,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            p.formattedPrice,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Container(
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.gold.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: AppColors.gold.withOpacity(0.4)),
                                  ),
                                  child: Text(
                                    p.type,
                                    style: GoogleFonts.inter(
                                      color: AppColors.gold,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              p.name,
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: AppColors.navy,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(Icons.location_on, size: 15, color: AppColors.textMid),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    p.address,
                                    style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMid),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Specs row
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        color: AppColors.offWhite,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _SpecItem(icon: Icons.bed_rounded, value: '${p.bhk} BHK', label: 'Bedrooms'),
                            _SpecItem(icon: Icons.bathtub_rounded, value: '${p.bathrooms}', label: 'Bathrooms'),
                            _SpecItem(icon: Icons.square_foot, value: '${p.sqft}', label: 'Sq. Ft.'),
                          ],
                        ),
                      ),

                      // Description
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _SectionTitle('About This Property'),
                            const SizedBox(height: 10),
                            Text(
                              p.description,
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: AppColors.textDark,
                                height: 1.7,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Highlights
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _SectionTitle('Highlights'),
                            const SizedBox(height: 12),
                            ...p.highlights.map((h) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.check_circle_rounded,
                                          size: 18, color: AppColors.gold),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(h,
                                            style: GoogleFonts.inter(fontSize: 14, color: AppColors.textDark)),
                                      ),
                                    ],
                                  ),
                                )),
                          ],
                        ),
                      ),

                      // Amenities
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _SectionTitle('Amenities'),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: p.amenities
                                  .map((a) => Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: AppColors.navy.withOpacity(0.06),
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(color: AppColors.navy.withOpacity(0.12)),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.check, size: 14, color: AppColors.navy),
                                            const SizedBox(width: 6),
                                            Text(
                                              a,
                                              style: GoogleFonts.inter(
                                                fontSize: 13,
                                                color: AppColors.navy,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ))
                                  .toList(),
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

          // Enquiry form sheet
          if (_showEnquiryForm) _EnquirySheet(
            formKey: _formKey,
            nameController: _nameController,
            phoneController: _phoneController,
            messageController: _messageController,
            propertyName: p.name,
            onClose: () => setState(() => _showEnquiryForm = false),
          ),

          // Bottom action bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Call
                  _ActionButton(
                    icon: Icons.phone_rounded,
                    label: 'Call',
                    color: AppColors.navy,
                    onTap: _call,
                  ),
                  const SizedBox(width: 8),
                  // WhatsApp
                  _ActionButton(
                    icon: Icons.chat_rounded,
                    label: 'WhatsApp',
                    color: AppColors.whatsAppGreen,
                    onTap: _whatsApp,
                  ),
                  const SizedBox(width: 8),
                  // Enquire
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () => setState(() => _showEnquiryForm = true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        'Enquire Now',
                        style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _SpecItem({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.navy, size: 24),
        const SizedBox(height: 6),
        Text(
          value,
          style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.navy),
        ),
        Text(label, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textMid)),
      ],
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
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Container(height: 2, width: 32, color: AppColors.gold),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _ActionButton({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

class _EnquirySheet extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController messageController;
  final String propertyName;
  final VoidCallback onClose;

  const _EnquirySheet({
    required this.formKey,
    required this.nameController,
    required this.phoneController,
    required this.messageController,
    required this.propertyName,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClose,
      child: Container(
        color: Colors.black54,
        alignment: Alignment.bottomCenter,
        child: GestureDetector(
          onTap: () {},
          child: Container(
            margin: const EdgeInsets.only(top: 80),
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Enquire about $propertyName',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.navy,
                          )),
                      GestureDetector(
                        onTap: onClose,
                        child: const Icon(Icons.close, color: AppColors.textMid),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Your Name', prefixIcon: Icon(Icons.person_outline)),
                    validator: (v) => v!.isEmpty ? 'Name is required' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_outlined)),
                    validator: (v) => v!.length < 10 ? 'Enter valid phone' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: messageController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Message (optional)',
                      alignLabelWithHint: true,
                      prefixIcon: Icon(Icons.message_outlined),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          // Submit via WhatsApp
                          final msg =
                              'Hi, I am ${nameController.text} (${phoneController.text}). I am interested in $propertyName. ${messageController.text}';
                          final url = Uri.parse('https://wa.me/919599662633?text=${Uri.encodeComponent(msg)}');
                          launchUrl(url, mode: LaunchMode.externalApplication);
                          onClose();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.navy,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        'Submit Enquiry',
                        style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
