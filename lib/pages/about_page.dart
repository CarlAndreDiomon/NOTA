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
        elevation: 1.0,
        surfaceTintColor: Colors.transparent,
        shadowColor: isDark? Color(0xff6b7280) : Color(0xff030712),
        backgroundColor: isDark ? Color(0xff030712) : Color(0xfff3f4f6),
        scrolledUnderElevation: 0, // Keep consistent shadow when content scrolls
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
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: isDark ? Color(0xff0b1220) : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isDark ? Color(0xff16325f) : Color(0xff60a5fa),
                  width: 1,
                ),
              ),
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nota',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Color(0xff60a5fa) : Color(0xff075985),
                      ),
                    ),
                    SizedBox(height: 10),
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
                        color: isDark ? Color(0xff64748b) : Color(0xff334155),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Card(
              color: isDark ? Color(0xff0b1220) : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isDark ? Color(0xff16325f) : Color(0xff60a5fa),
                  width: 1,
                ),
              ),
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "MVP (Minimum Viable Product)",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Color(0xff60a5fa) : Color(0xff075985),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "The core foundation of your app.",
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: isDark ? Color(0xff64748b) : Color(0xff334155),
                      ),
                    ),
                    SizedBox(height: 12),
                    for (final text in [
                      "Secure Local CRUD: Full Create, Read, Update, and Delete capabilities powered by a robust SQLite backend.",
                      "Voice-to-Text Integration: Hands-free note creation using on-device speech recognition.",
                      "Offline-First Architecture: Guaranteed 100% functionality without an internet connection.",
                    ])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Text(
                          text,
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark
                                ? Color(0xff64748b)
                                : Color(0xff334155),
                            height: 1.4,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Card(
              color: isDark ? Color(0xff0b1220) : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isDark ? Color(0xff16325f) : Color(0xff60a5fa),
                  width: 1,
                ),
              ),
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Future Features (Post-Launch)",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Color(0xff60a5fa) : Color(0xff075985),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "The \"Upgrade\" phase that sets your app apart.",
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: isDark ? Color(0xff64748b) : Color(0xff334155),
                      ),
                    ),
                    SizedBox(height: 12),
                    for (final text in [
                      "SafeLock (Privacy Vault): An encrypted \"Secret\" folder protected by biometric authentication (Fingerprint/FaceID) or a secondary pin.",
                      "SLM Integration (On-Device AI): Utilizing a Small Language Model (like Google’s Gemini Nano or Phi-3) to summarize long notes locally without sending data to a server.",
                      "Professional Search Engine: Implementing SQLite FTS5 for instant, high-speed searching across thousands of entries.",
                      "Advanced Categorization: Intelligent tagging and folder nesting for power users.",
                    ])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Text(
                          text,
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark
                                ? Color(0xff64748b)
                                : Color(0xff334155),
                            height: 1.4,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
