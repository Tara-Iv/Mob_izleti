import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/services/assets_manager.dart';
import 'package:easy_trip/widgets/footer_widget.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const List<Map<String, dynamic>> _features = [
    {
      "icon": Icons.public,
      "title": "Široka ponuda",
      "text": "Izleti u Italiji, Španiji, Francuskoj i Grčkoj — sve na jednom mestu.",
    },
    {
      "icon": Icons.groups,
      "title": "Iskusni vodiči",
      "text": "Svaki izlet vodi sertifikovani turistički vodič sa višegodišnjim iskustvom.",
    },
    {
      "icon": Icons.shield,
      "title": "Sigurnost",
      "text": "Bezbednost naših putnika je na prvom mestu. Svi izleti su osigurani i provereni.",
    },
    {
      "icon": Icons.headset_mic,
      "title": "Podrška 24/7",
      "text": "Naš tim je dostupan 24/7 za sva vaša pitanja i nedoumice pre i tokom putovanja.",
    },
  ];

  static const List<Map<String, String>> _steps = [
    {
      "title": "Pregledajte ponudu",
      "text": "Izaberite destinaciju koja vas zanima.",
    },
    {"title": "Registrujte se", "text": "Kreirajte nalog za samo par sekundi."},
    {"title": "Rezervišite", "text": "Izaberite datum i broj osoba."},
    {"title": "Uživajte!", "text": "Potvrdite rezervaciju i krenite na put."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset("${AssetsManager.imagePath}/logo.png", height: 40),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 36,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.lightDarkPrimary,
                          AppColors.lightPrimary,
                          AppColors.lightAccent,
                        ],
                      ),
                    ),
                    child: const Column(
                      children: [
                        TitlesTextWidget(
                          label: "Upoznajte nas",
                          fontSize: 30,
                          color: Colors.white,
                        ),
                        SizedBox(height: 12),
                        SubtitleTextWidget(
                          label: "EasyTrip je platforma za pregled i rezervaciju turističkih izleta po najlepšim evropskim destinacijama. Naš cilj je da svako putovanje bude jednostavno, bezbedno i nezaboravno.",
                          fontSize: 16,
                          color: Colors.white,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ..._features.map(
                    (feature) => Card(
                      color: AppColors.lightCardColor,
                      elevation: 3,
                      shadowColor: Colors.black26,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _gradientCircle(
                              size: 65,
                              child: Icon(
                                feature["icon"],
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(height: 15),
                            TitlesTextWidget(
                              label: feature["title"],
                              fontSize: 18,
                              color: AppColors.lightDarkPrimary,
                            ),
                            const SizedBox(height: 8),
                            SubtitleTextWidget(
                              label: feature["text"],
                              fontSize: 15,
                              color: AppColors.lightSubtitleColor,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _infoCard(
                    title: "Naša misija",
                    children: const [
                      SubtitleTextWidget(
                        label: "Verujemo da putovanje menja ljude. EasyTrip je osnovan sa ciljem da svima omogući pristup kvalitetnim turističkim izletima po pristupačnim cenama. Svaki izlet pažljivo biramo i organizujemo kako bi vaše iskustvo bilo što bogatije.",
                        fontSize: 16,
                      ),
                      SizedBox(height: 12),
                      SubtitleTextWidget(
                        label: "Od veličanstvenih gradova Italije do rajskih plaža Grčke — mi smo tu da vaše putovanje bude savršeno.",
                        fontSize: 16,
                        color: AppColors.lightSubtitleColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _infoCard(
                    title: "Kako funkcioniše?",
                    children: [
                      for (int i = 0; i < _steps.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _gradientCircle(
                                size: 36,
                                child: Text(
                                  "${i + 1}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _steps[i]["title"]!,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    SubtitleTextWidget(
                                      label: _steps[i]["text"]!,
                                      fontSize: 15,
                                      color: AppColors.lightSubtitleColor,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const FooterWidget(),
          ],
        ),
      ),
    );
  }

  Widget _gradientCircle({required double size, required Widget child}) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [AppColors.lightPrimary, AppColors.lightAccent],
        ),
      ),
      child: child,
    );
  }

  Widget _infoCard({required String title, required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitlesTextWidget(
            label: title,
            fontSize: 24,
            color: AppColors.lightDarkPrimary,
          ),
          const SizedBox(height: 6),
          Container(
            width: 50,
            height: 3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              gradient: const LinearGradient(
                colors: [AppColors.lightPrimary, Color(0xff63b3ed)],
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }
}