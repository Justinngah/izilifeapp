import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _current = 0;

  final List<Map<String, String>> pages = [
    {
      "image": "assets/images/intro1.png",
      "title": "Fast Money Transfer",
      "desc":
          "Transfer money between Canada and Cameroon in a snap – fast, secure and stress-free!"
    },
    {
      "image": "assets/images/intro2.png",
      "title": "Multi-currency",
      "desc":
          "Enjoy the best rates for converting CAD to FCFA, simple, fast and advantageous!"
    },
    {
      "image": "assets/images/intro3.png",
      "title": "Mobile Money",
      "desc":
          "Recieve your money directly on Orange Money or MTN Mobile Money - simple ,fast and secure."
    },
    {
      "image": "assets/images/intro4.png",
      "title": "Maximum Security",
      "desc":
          "Your transactions are secured with KYC verification and ent-to-end encryption."
    },
  ];

  void _next() {
    if (_current < pages.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  void _skip() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    final mainBlue = const Color(0xFF0398FF);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // bande bleue en haut (comme sur tes images)
          Container(
            height: size.height * 0.10,
            width: double.infinity,
            color: mainBlue,
          ),

          // PageView: image + content + bottom blue area handled inside each page container
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: pages.length,
              onPageChanged: (i) => setState(() => _current = i),
              itemBuilder: (context, index) {
                final p = pages[index];
                return Column(
                  children: [
                    // image (couverture)
                    SizedBox(
                      height: size.height * 0.35,
                      width: double.infinity,
                      child: Image.asset(p["image"]!, fit: BoxFit.cover),
                    ),

                    // petit blanc entre image et zone basse
                    Container(height: size.height * 0.02, color: Colors.white),

                    // zone bleue basse (titre, desc, dots, buttons)
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        color: mainBlue,
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 6),
                            Text(
                              p["title"]!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Text(
                                p["desc"]!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.4),
                              ),
                            ),
                            const Spacer(),

                            // dots
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(pages.length, (i) {
                                final active = i == _current;
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  margin: const EdgeInsets.symmetric(horizontal: 6),
                                  height: 8,
                                  width: active ? 26 : 8,
                                  decoration: BoxDecoration(
                                    color: active ? Colors.white : Colors.white70,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                );
                              }),
                            ),
                            const SizedBox(height: 18),

                            // Skip / Next
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton(
                                  onPressed: _skip,
                                  child: const Text('Skip', style: TextStyle(color: Colors.white, fontSize: 18)),
                                ),
                                ElevatedButton(
                                  onPressed: _next,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF074A7D),
                                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    elevation: 6,
                                  ),
                                  child: Text(_current == pages.length - 1 ? 'Get Started' : 'Next'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
