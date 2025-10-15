import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const ProfileCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFD8C0),
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 3,
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFC26E96)),
        title: Text(
          title,
          style: GoogleFonts.nunito(
            fontWeight: FontWeight.bold,
            color: const Color(0xFFC26E96),
          ),
        ),
        subtitle: Text(
          value,
          style: GoogleFonts.nunito(color: const Color(0xFF6B7280)),
        ),
        trailing: const Icon(Icons.arrow_forward_ios,
            size: 16, color: Color(0xFFC26E96)),
      ),
    );
  }
}
