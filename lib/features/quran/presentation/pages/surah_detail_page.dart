import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iqra_app/core/theme/app_colors.dart';
import 'package:iqra_app/features/quran/data/models/surah_model.dart';
import 'package:iqra_app/features/quran/data/models/ayah_model.dart';
import 'package:iqra_app/features/quran/presentation/bloc/surah_detail_bloc.dart';
import 'package:iqra_app/core/di/service_locator.dart';

class SurahDetailPage extends StatelessWidget {
  final Surah surah;
  
  const SurahDetailPage({super.key, required this.surah});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SurahDetailBloc>()..add(SurahDetailLoadRequested(surah.number)),
      child: _SurahDetailView(surah: surah),
    );
  }
}

class _SurahDetailView extends StatelessWidget {
  final Surah surah;
  
  const _SurahDetailView({required this.surah});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceVariant,
      body: SafeArea(
        child: Column(
          children: [
            _SurahHeader(surah: surah),
            Expanded(
              child: BlocBuilder<SurahDetailBloc, SurahDetailState>(
                builder: (context, state) {
                  if (state.status == SurahDetailStatus.loading ||
                      state.status == SurahDetailStatus.initial) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }
                  
                  if (state.status == SurahDetailStatus.failure) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: AppColors.textLight,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Failed to load verses',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.errorMessage ?? 'Unknown error occurred',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: AppColors.textLight,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () {
                              context.read<SurahDetailBloc>().add(
                                SurahDetailLoadRequested(surah.number),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'Retry',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return _AyahsList(
                    arabicSurah: state.arabicSurah!,
                    englishSurah: state.englishSurah!,
                    showTranslation: state.showTranslation,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SurahHeader extends StatelessWidget {
  final Surah surah;
  
  const _SurahHeader({required this.surah});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 12,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Background Image
            Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary,
                    AppColors.primaryDark,
                  ],
                ),
              ),
            ),
            // Decorative Pattern
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withOpacity(0.1),
                      Colors.transparent,
                      Colors.black.withOpacity(0.2),
                    ],
                  ),
                ),
              ),
            ),
            // Content
            Container(
              height: 200,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Header with back button and translation toggle
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                      BlocBuilder<SurahDetailBloc, SurahDetailState>(
                        builder: (context, state) {
                          return GestureDetector(
                            onTap: () {
                              context.read<SurahDetailBloc>().add(
                                const SurahDetailTranslationToggled(),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: state.showTranslation
                                    ? AppColors.secondary.withOpacity(0.9)
                                    : Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    state.showTranslation
                                        ? Icons.translate
                                        : Icons.translate_outlined,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'EN',
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Surah Info
                  Column(
                    children: [
                      Text(
                        surah.name,
                        style: GoogleFonts.notoNaskhArabic(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        surah.englishName,
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${surah.englishNameTranslation} • ${surah.numberOfAyahs} Verses • ${surah.revelationType}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.8),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AyahsList extends StatelessWidget {
  final SurahWithAyahs arabicSurah;
  final SurahWithAyahs englishSurah;
  final bool showTranslation;
  
  const _AyahsList({
    required this.arabicSurah,
    required this.englishSurah,
    required this.showTranslation,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      itemCount: arabicSurah.ayahs.length,
      itemBuilder: (context, index) {
        final arabicAyah = arabicSurah.ayahs[index];
        final englishAyah = englishSurah.ayahs.length > index 
            ? englishSurah.ayahs[index] 
            : null;
        
        return _AyahCard(
          arabicAyah: arabicAyah,
          englishAyah: englishAyah,
          showTranslation: showTranslation,
          index: index,
        );
      },
    );
  }
}

class _AyahCard extends StatelessWidget {
  final Ayah arabicAyah;
  final Ayah? englishAyah;
  final bool showTranslation;
  final int index;
  
  const _AyahCard({
    required this.arabicAyah,
    required this.englishAyah,
    required this.showTranslation,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Verse number header
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${arabicAyah.numberInSurah}',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  _ActionButton(
                    icon: Icons.bookmark_border,
                    onTap: () {
                      // TODO: Implement bookmark functionality
                    },
                  ),
                  const SizedBox(width: 8),
                  _ActionButton(
                    icon: Icons.share,
                    onTap: () {
                      // TODO: Implement share functionality
                    },
                  ),
                  const SizedBox(width: 8),
                  _ActionButton(
                    icon: Icons.play_arrow,
                    onTap: () {
                      // TODO: Implement audio playback
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Arabic text
          Text(
            arabicAyah.text,
            style: GoogleFonts.notoNaskhArabic(
              fontSize: 22,
              height: 2.0,
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w500,
            ),
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
          ),
          
          // English translation (if enabled)
          if (showTranslation && englishAyah != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant.withOpacity(0.5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Text(
                englishAyah!.text,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  height: 1.6,
                  color: AppColors.onSurface,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
          
          // Verse info
          const SizedBox(height: 12),
          Row(
            children: [
              _InfoChip(
                label: 'Juz ${arabicAyah.juz}',
                icon: Icons.menu_book,
              ),
              const SizedBox(width: 8),
              _InfoChip(
                label: 'Page ${arabicAyah.page}',
                icon: Icons.article,
              ),
              if (arabicAyah.sajda) ...[
                const SizedBox(width: 8),
                _InfoChip(
                  label: 'Sajda',
                  icon: Icons.keyboard_arrow_down,
                  isSpecial: true,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  
  const _ActionButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: AppColors.primary,
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSpecial;
  
  const _InfoChip({
    required this.label,
    required this.icon,
    this.isSpecial = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isSpecial 
            ? AppColors.secondary.withOpacity(0.1)
            : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: isSpecial 
            ? Border.all(color: AppColors.secondary.withOpacity(0.3))
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 12,
            color: isSpecial ? AppColors.secondary : AppColors.textLight,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: isSpecial ? AppColors.secondary : AppColors.textLight,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
