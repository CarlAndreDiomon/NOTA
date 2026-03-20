import 'package:flutter/material.dart';
import 'package:myflutter/pages/homepage.dart';

bool isDeviceDark(BuildContext context) {
  return MediaQuery.of(context).platformBrightness == Brightness.dark;
}

class Landing extends StatelessWidget {
  const Landing({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = isDeviceDark(context);

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Header(), // top
            // This expands and centers the middle
            const Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  children: [Description(), Button()],
                ),
              ),
            ),
            const Footer(),
          ],
        ),
      ),
    );
  }
}

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = isDeviceDark(context);

    return Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        'Welcome',
        style: TextStyle(
          color: isDarkMode ? Colors.grey : Colors.black,
          fontSize: 36,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class Description extends StatelessWidget {
  const Description({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = isDeviceDark(context);

    return Container(
      width: 280,
      padding: EdgeInsets.all(20),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: 'This is ', // normal text
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.normal,
            color: isDarkMode ? Colors.grey : Colors.black, // default color
          ),
          children: const <TextSpan>[
            TextSpan(
              text: 'NOTA', // word you want blue
              style: TextStyle(
                color: Colors.blue, // make this blue
                fontWeight: FontWeight.bold, // optional
              ),
            ),
            TextSpan(
              text:
                  ' your mobile notes with Voice-to-Text feature', // rest of the sentence
            ),
          ],
        ),
      ),
    );
  }
}

class Button extends StatelessWidget {
  const Button({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = isDeviceDark(context);

    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const Homepage()),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isDarkMode? Colors.grey[400] : Colors.white,
        foregroundColor: isDarkMode? Colors.blue[900] : Colors.blue,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      child: Text('Get Started'),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        '© 2026 Nota', 
        style: TextStyle(color: Colors.grey)
      ),
    );
  }
}
