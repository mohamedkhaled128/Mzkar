// ignore_for_file: use_super_parameters, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets/app_scaffold.dart';
import 'widgets/dhikr_card.dart';

class HadithFlashcardsScreen extends StatefulWidget {
  const HadithFlashcardsScreen({Key? key}) : super(key: key);

  @override
  State<HadithFlashcardsScreen> createState() => _HadithFlashcardsScreenState();
}

class _HadithFlashcardsScreenState extends State<HadithFlashcardsScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  static const List<Map<String, String>> _hadiths = [
    {
      'text':
          'قال رسول الله ﷺ: «كَلِمَتَانِ خَفِيفَتَانِ عَلَى اللِّسَانِ، ثَقِيلَتَانِ فِي الْمِيزَانِ، حَبِيبَتَانِ إِلَى الرَّحْمَنِ: سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ»',
      'source': 'متفق عليه',
    },
    {
      'text':
          'قال رسول الله ﷺ: «مَنْ قَالَ: سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، فِي يَوْمٍ مِائَةَ مَرَّةٍ، حُطَّتْ خَطَايَاهُ وَإِنْ كَانَتْ مِثْلَ زَبَدِ الْبَحْرِ»',
      'source': 'متفق عليه',
    },
    {
      'text':
          'قال رسول الله ﷺ: «أَفْضَلُ الذِّكْرِ لَا إِلَهَ إِلَّا اللَّهُ، وَأَفْضَلُ الدُّعَاءِ الْحَمْدُ لِلَّهِ»',
      'source': 'رواه الترمذي وابن ماجه',
    },
    {
      'text':
          'قال رسول الله ﷺ: «مَنْ صَلَّى عَلَيَّ صَلَاةً صَلَّى اللَّهُ عَلَيْهِ بِهَا عَشْرًا»',
      'source': 'رواه مسلم',
    },
    {
      'text':
          'قال رسول الله ﷺ: «الطُّهُورُ شَطْرُ الْإِيمَانِ، وَالْحَمْدُ لِلَّهِ تَمْلَأُ الْمِيزَانَ، وَسُبْحَانَ اللَّهِ وَالْحَمْدُ لِلَّهِ تَمْلَآنِ مَا بَيْنَ السَّمَاوَاتِ وَالْأَرْضِ»',
      'source': 'رواه مسلم',
    },
    {
      'text':
          'قال رسول الله ﷺ: «أَحَبُّ الْكَلَامِ إِلَى اللَّهِ أَرْبَعٌ: سُبْحَانَ اللَّهِ، وَالْحَمْدُ لِلَّهِ، وَلَا إِلَهَ إِلَّا اللَّهُ، وَاللَّهُ أَكْبَرُ»',
      'source': 'رواه مسلم',
    },
    {
      'text':
          'قال رسول الله ﷺ: «مَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا، سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ»',
      'source': 'رواه مسلم',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    if (index < 0 || index >= _hadiths.length) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppScaffold(
      title: 'بطاقات الأحاديث',
      body: Column(
        children: [
          Text(
            'بطاقة ${_currentIndex + 1} من ${_hadiths.length}',
            style: GoogleFonts.cairo(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: theme.primaryColor,
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _hadiths.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final hadith = _hadiths[index];
                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: DhikrCard(
                      text: hadith['text']!,
                      category: 'بطاقات الأحاديث',
                      source: hadith['source'],
                      fontSize: 22,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                onPressed:
                    _currentIndex > 0 ? () => _goToPage(_currentIndex - 1) : null,
                icon: const Icon(Icons.arrow_back_ios, size: 18),
                label: Text('السابق', style: GoogleFonts.cairo()),
              ),
              ElevatedButton.icon(
                onPressed: _currentIndex < _hadiths.length - 1
                    ? () => _goToPage(_currentIndex + 1)
                    : null,
                icon: const Icon(Icons.arrow_forward_ios, size: 18),
                label: Text('التالي', style: GoogleFonts.cairo()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
