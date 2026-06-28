import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../theme/colors.dart';
import '../../data/testimonials_data.dart';
import '../../models/testimonial.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  String _inquiryType = 'Buying';
  bool _submitted = false;

  final List<String> _inquiryTypes = ['Buying', 'Selling', 'Investing', 'General'];

  void _call() async {
    final url = Uri.parse('tel:+919599662633');
    if (await canLaunchUrl(url)) await launchUrl(url);
  }

  void _whatsApp() async {
    const message = 'Hello, I would like to enquire about your properties.';
    final url = Uri.parse('https://wa.me/919599662633?text=${Uri.encodeComponent(message)}');
    if (await canLaunchUrl(url)) await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  void _email() async {
    final url = Uri.parse('mailto:theurbanskylinerealty@gmail.com?subject=Property Enquiry');
    if (await canLaunchUrl(url)) await launchUrl(url);
  }

  void _openInstagram() async {
    final url = Uri.parse('https://www.instagram.com/theurbanskylinerealty/');
    if (await canLaunchUrl(url)) await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  void _openYouTube() async {
    final url = Uri.parse('https://www.youtube.com/@UrbanSkylineRealty');
    if (await canLaunchUrl(url)) await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  void _openGoogleBusiness() async {
    final url = Uri.parse('https://share.google/sFV1Qy24JKwwutij8');
    if (await canLaunchUrl(url)) await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  void _openMaps() async {
    final url = Uri.parse('https://maps.app.goo.gl/AvKgQgaA5p5p2y5P7');
    if (await canLaunchUrl(url)) await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final msg = 'Hi, I am ${_nameController.text} (${_phoneController.text}, ${_emailController.text}). '
          'Inquiry type: $_inquiryType. ${_messageController.text}';
      final url = Uri.parse('https://wa.me/919599662633?text=${Uri.encodeComponent(msg)}');
      launchUrl(url, mode: LaunchMode.externalApplication);
      setState(() => _submitted = true);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      appBar: AppBar(
        title: Text(
          'Contact Us',
          style: GoogleFonts.playfairDisplay(
            color: AppColors.navy, fontWeight: FontWeight.w700, fontSize: 22,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick CTA
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.navy, AppColors.navyLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Get in Touch',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Mon–Fri: 8AM–8PM · Sat–Sun: 9AM–9PM',
                    style: GoogleFonts.inter(fontSize: 12, color: Colors.white.withOpacity(0.7)),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickBtn(
                          icon: Icons.phone_rounded,
                          label: 'Call Now',
                          color: Colors.white.withOpacity(0.15),
                          onTap: _call,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QuickBtn(
                          icon: Icons.chat_rounded,
                          label: 'WhatsApp',
                          color: AppColors.whatsAppGreen,
                          onTap: _whatsApp,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QuickBtn(
                          icon: Icons.email_rounded,
                          label: 'Email',
                          color: Colors.white.withOpacity(0.15),
                          onTap: _email,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Office info
            _SectionTitle('Our Office'),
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
                  _ContactRow(Icons.location_on_rounded, 'Address',
                      'Shop No.194, 1st Floor, Paras Quartier, Sector 2, Gwal Pahari, Gurugram, Haryana 122003',
                      onTap: _openMaps),
                  const Divider(height: 20),
                  _ContactRow(Icons.phone_rounded, 'Phone', '+91-9599662633',
                      onTap: _call),
                  const Divider(height: 20),
                  _ContactRow(Icons.email_rounded, 'Email', 'theurbanskylinerealty@gmail.com',
                      onTap: _email),
                  const Divider(height: 20),
                  _ContactRow(Icons.access_time_rounded, 'Hours', 'Mon–Fri: 8AM–8PM · Sat–Sun: 9AM–9PM'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Social media
            _SectionTitle('Follow Us'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _SocialBtn(
                    icon: Icons.camera_alt_rounded,
                    label: 'Instagram',
                    handle: '@theurbanskylinerealty',
                    color: const Color(0xFFE1306C),
                    onTap: _openInstagram,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _SocialBtn(
                    icon: Icons.play_circle_fill_rounded,
                    label: 'YouTube',
                    handle: '@UrbanSkylineRealty',
                    color: const Color(0xFFFF0000),
                    onTap: _openYouTube,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _SocialBtn(
              icon: Icons.store_rounded,
              label: 'Google Business',
              handle: 'Urban Skyline Pvt Ltd',
              color: const Color(0xFF4285F4),
              onTap: _openGoogleBusiness,
            ),
            const SizedBox(height: 24),

            // Contact form
            _SectionTitle('Send a Message'),
            const SizedBox(height: 12),
            if (_submitted)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.success.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 40),
                    const SizedBox(height: 10),
                    Text(
                      'Message Sent!',
                      style: GoogleFonts.inter(
                        fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.success,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Our team will get back to you shortly.',
                      style: GoogleFonts.inter(fontSize: 13, color: AppColors.textDark),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => setState(() => _submitted = false),
                      child: const Text('Send Another'),
                    ),
                  ],
                ),
              )
            else
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.borderGray),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Full Name *',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        validator: (v) => v!.isEmpty ? 'Name is required' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Phone Number *',
                          prefixIcon: Icon(Icons.phone_outlined),
                        ),
                        validator: (v) => v!.length < 10 ? 'Enter valid phone number' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email Address',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: _inquiryType,
                        decoration: const InputDecoration(
                          labelText: 'Inquiry Type',
                          prefixIcon: Icon(Icons.category_outlined),
                        ),
                        items: _inquiryTypes
                            .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                            .toList(),
                        onChanged: (v) => setState(() => _inquiryType = v!),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _messageController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Message *',
                          alignLabelWithHint: true,
                          prefixIcon: Icon(Icons.message_outlined),
                        ),
                        validator: (v) => v!.isEmpty ? 'Please enter a message' : null,
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _submitForm,
                          icon: const Icon(Icons.send_rounded, size: 18),
                          label: Text(
                            'Send Message',
                            style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700),
                          ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 100),
          ],
        ),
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
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Container(height: 2, width: 32, color: AppColors.gold),
      ],
    );
  }
}

class _QuickBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _QuickBtn({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(height: 4),
            Text(label, style: GoogleFonts.inter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  const _ContactRow(this.icon, this.label, this.value, {this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.navy.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: AppColors.navy),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textMid, fontWeight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: onTap != null ? AppColors.navy : AppColors.textDark,
                    height: 1.4,
                    decoration: onTap != null ? TextDecoration.underline : null,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            const Padding(
              padding: EdgeInsets.only(top: 4),
              child: Icon(Icons.chevron_right, size: 16, color: AppColors.textLight),
            ),
        ],
      ),
    );
  }
}

class _SocialBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final String handle;
  final Color color;
  final VoidCallback onTap;
  const _SocialBtn({required this.icon, required this.label, required this.handle, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textBlack)),
                  Text(handle, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textMid), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: color, size: 18),
          ],
        ),
      ),
    );
  }
}
