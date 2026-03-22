import 'package:flutter/material.dart';
import 'package:nota/theme_helper.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Color(0xFF64748b)),
        backgroundColor: isDark ? Color(0xff030712) : Colors.grey[300],
        scrolledUnderElevation: 0, // This prevents the color change when scrolling
        title: Title(),
      ),
      backgroundColor: isDark ? Colors.black : Colors.white,
      body: SafeArea(child: Description()),
    );
  }
}

class Title extends StatelessWidget {
  const Title({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        'ABOUT',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xff64748b),
        ),
      ),
    );
  }
}

class Description extends StatelessWidget {
  const Description({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Container(
      width: MediaQuery.sizeOf(context).width,
      padding: EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nota',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: isDark? Color(0xff075985) : Color(0xff60a5fa),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "This application was born out of a technical curiosity to explore "
              "the boundaries of modern mobile development. While a 'Notes App' "
              "is a classic starting point, the goal here was to transcend basic "
              "CRUD functionality and build a privacy-centric workspace. By "
              "prioritizing an Offline-First architecture, the app ensures that "
              "sensitive user data remains on the device, eliminating the risks "
              "associated with cloud-based data breaches. Moving forward, the "
              "project aims to bridge the gap between simple note-taking and "
              "intelligent document processing through local machine learning "
              "and advanced security.",
              style: TextStyle(
                fontSize: 15,
                color: isDark ? Color(0xff6b7280) : Color(0xff64748b),
                height: 1.5,
              ),
            ),
            SizedBox(height: 24),
            Text(
              "MVP (Minimum Viable Product)",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color:  isDark ? Color(0xff075985) : Color(0xff60a5fa),
              ),
            ),
            Text(
              "The core foundation of your app.",
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: isDark ? Color(0xff6b7280) : Color(0xff64748b),
              ),
            ),
            SizedBox(height: 12),
            _buildFeature(
              "Secure Local CRUD",
              "Full Create, Read, Update, and Delete capabilities powered by a robust SQLite backend.",
              isDark,
            ),
            _buildFeature(
              "Voice-to-Text Integration",
              "Hands-free note creation using on-device speech recognition.",
              isDark,
            ),
            _buildFeature(
              "Offline-First Architecture",
              "Guaranteed 100% functionality without an internet connection.",
              isDark,
            ),
            SizedBox(height: 24),
            Text(
              "Future Features (Post-Launch)",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDark ? Color(0xff075985) : Color(0xff60a5fa),
              ),
            ),
            Text(
              "The \"Upgrade\" phase that sets your app apart.",
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: isDark ? Color(0xff6b7280) : Color(0xff64748b),
              ),
            ),
            SizedBox(height: 12),
            _buildFeature(
              "SafeLock (Privacy Vault)",
              "An encrypted \"Secret\" folder protected by biometric authentication (Fingerprint/FaceID) or a secondary pin.",
              isDark,
            ),
            _buildFeature(
              "SLM Integration (On-Device AI)",
              "Utilizing a Small Language Model (like Google’s Gemini Nano or Phi-3) to summarize long notes locally without sending data to a server.",
              isDark,
            ),
            _buildFeature(
              "Professional Search Engine",
              "Implementing SQLite FTS5 for instant, high-speed searching across thousands of entries.",
              isDark,
            ),
            _buildFeature(
              "Advanced Categorization",
              "Intelligent tagging and folder nesting for power users.",
              isDark,
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
  Widget _buildFeature(String title, String description, bool isDark) {
   
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: RichText(
        text: TextSpan(
          text: "$title: ",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: isDark ? Color(0xff6b7280) : Color(0xff64748b),
          ),
          children: [
            TextSpan(
              text: description,
              style: TextStyle(fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}
