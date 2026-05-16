import 'dart:ui';
import 'package:flutter/material.dart';

import 'package:app_2/utills/conponents/buttonwidget.dart';
import 'package:app_2/utills/conponents/text_widgets/textwidget.dart';
import 'package:app_2/utills/constant/appcolor.dart';
import 'package:app_2/utills/conponents/saving function.dart';
import 'package:app_2/views/Additionscreeen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  void _onQuoteAdded() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0C2A).withOpacity(0.3),
        leading: const Image(image: AssetImage('assets/Icon.png')),
        title: const Textwidget(
          text: 'AETHER QUOTES',
          size: 28,
          fontWeight: FontWeight.w600,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(
            color: const Color(0xFFBECBDD).withOpacity(0.2),
            height: 2,
          ),
        ),
      ),

      body: _currentIndex == 0
          ? HomeContent(onQuoteChanged: _onQuoteAdded)
          : Additionscreen(onQuoteAdded: _onQuoteAdded),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: const Color(0xFF0B0C2A),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add Quote"),
        ],
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  final VoidCallback? onQuoteChanged;
  const HomeContent({super.key, this.onQuoteChanged});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,

      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/backmain.png'),
          fit: BoxFit.cover,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1A0B2E),
            Color(0xFF0B0C2A),
            Color(0xFF0D1F4B),
            Color(0xFF123A6F),
          ],
        ),
      ),

      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 120),


            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    width: 310,
                    height: 493,
                    padding: const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white.withOpacity(.3),
                      border: Border.all(
                        color: AppColors.white.withOpacity(.5),
                      ),
                    ),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const ImageIcon(
                          AssetImage('assets/Margin.png'),
                          size: 50,
                        ),

                        const SizedBox(height: 20),

                        Textwidget(
                          text: QuoteService.currentQuote,
                          size: 24,
                          fontWeight: FontWeight.w800,
                        ),

                        const SizedBox(height: 16),

                        // counter
                        if (QuoteService.quotes.isNotEmpty)
                          Text(
                            '${QuoteService.currentIndex + 1} / ${QuoteService.quotes.length}',
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 13,
                            ),
                          ),

                        const SizedBox(height: 12),

                        const SizedBox(
                          width: 100,
                          child: Divider(color: Colors.white, thickness: 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),


            Buttonwidget(
              icon: Icons.restart_alt,
              text: 'NEW QUOTE',
              optap: () {
                setState(() {
                  QuoteService.nextQuote();
                });
              },
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}