import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iqra_app/core/theme/app_colors.dart';
import 'package:iqra_app/features/quran/data/models/surah_model.dart';
import 'package:iqra_app/features/quran/presentation/pages/surah_detail_page.dart';

class SurahListTile extends StatelessWidget {
  final Surah surah;
  const SurahListTile({super.key, required this.surah});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            print('Tapping surah: ${surah.englishName}'); // Debug print
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => SurahDetailPage(surah: surah),
              ),
            );
          },
          splashColor: AppColors.primary.withOpacity(0.1),
          highlightColor: AppColors.primary.withOpacity(0.05),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      surah.englishName,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Verse ${surah.numberOfAyahs}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textLight,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '(${surah.englishNameTranslation})',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                surah.name,
                textDirection: TextDirection.rtl,
                style: GoogleFonts.notoNaskhArabic(
                  fontSize: 18,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ],
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Divider(height: 1, color: AppColors.shadowLight),
        ),
      ],
    );
  }
}
