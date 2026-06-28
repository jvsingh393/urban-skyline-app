import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../theme/colors.dart';

class WhatsAppFab extends StatelessWidget {
  const WhatsAppFab({super.key});

  void _openWhatsApp() async {
    const phone = '919599662633';
    const message = 'Hello, I am interested in your properties. Please share details.';
    final url = Uri.parse('https://wa.me/$phone?text=${Uri.encodeComponent(message)}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 64),
      child: FloatingActionButton(
        onPressed: _openWhatsApp,
        backgroundColor: AppColors.whatsAppGreen,
        elevation: 4,
        heroTag: 'whatsapp_fab',
        child: const Icon(Icons.chat_rounded, color: Colors.white, size: 26),
      ),
    );
  }
}
