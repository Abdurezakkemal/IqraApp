import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iqra_app/core/theme/app_colors.dart';
import 'package:iqra_app/features/quran/presentation/bloc/quran_bloc.dart';
import 'package:iqra_app/features/quran/presentation/widgets/surah_list_tile.dart';
import 'package:iqra_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:iqra_app/core/di/service_locator.dart';

class QuranHomePage extends StatefulWidget {
  const QuranHomePage({super.key});

  @override
  State<QuranHomePage> createState() => _QuranHomePageState();
}

class _QuranHomePageState extends State<QuranHomePage> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<QuranBloc>()..add(const QuranLoadRequested()),
      child: Scaffold(
        backgroundColor: AppColors.surfaceVariant,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              _buildHeader(context),
              _buildGreeting(),
              _buildSurahList(),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomNav(context),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
        child: Row(
          children: [
            _buildHeaderButton(Icons.menu, () {}),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(22),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Quran App',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            _buildHeaderButton(Icons.notifications, () {
              context.push('/notifications');
            }),
            const SizedBox(width: 12),
            _buildHeaderButton(Icons.logout, () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: Text('Sign Out', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: AppColors.primaryDark)),
                    content: Text('Are you sure you want to sign out?', style: GoogleFonts.poppins(color: AppColors.onSurface)),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text('Cancel', style: GoogleFonts.poppins(color: AppColors.textLight)),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          context.read<AuthBloc>().add(SignOutRequested());
                        },
                        child: Text('Sign Out', style: GoogleFonts.poppins(color: AppColors.error, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderButton(IconData icon, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(color: AppColors.shadowLight, blurRadius: 8, offset: Offset(0, 3)),
          ],
        ),
        child: Icon(icon, color: AppColors.primary),
      ),
    );
  }

  Widget _buildGreeting() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Asalamu Alaikum !!!',
              style: GoogleFonts.poppins(color: AppColors.primaryLight, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 2),
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, authState) {
                String displayName = 'Guest';
                if (authState.status == AuthStatus.authenticated && authState.user != null) {
                  if (authState.user!.displayName != null && authState.user!.displayName!.isNotEmpty) {
                    displayName = authState.user!.displayName!;
                  } else if (authState.user!.email != null) {
                    displayName = authState.user!.email!.split('@')[0];
                    displayName = displayName[0].toUpperCase() + displayName.substring(1);
                  }
                }
                return Text(
                  displayName,
                  style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primaryDark),
                );
              },
            ),
            const SizedBox(height: 16),
            _LastReadCard(),
            const SizedBox(height: 16),
            _TopTabs(),
          ],
        ),
      ),
    );
  }

  Widget _buildSurahList() {
    return BlocBuilder<QuranBloc, QuranState>(
      builder: (context, state) {
        if (state.status == QuranStatus.loading || state.status == QuranStatus.initial) {
          return const SliverFillRemaining(hasScrollBody: false, child: Center(child: CircularProgressIndicator(color: AppColors.primary)));
        }
        if (state.status == QuranStatus.failure) {
          return SliverFillRemaining(hasScrollBody: false, child: Center(child: Text(state.errorMessage ?? 'Failed to load')));
        }
        return SliverList(delegate: SliverChildBuilderDelegate((context, index) => SurahListTile(surah: state.filtered[index]), childCount: state.filtered.length));
      },
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _CircleNavIcon(iconPath: 'assets/icons/home.svg', isSelected: _selectedIndex == 0, onTap: () => setState(() => _selectedIndex = 0)),
          _CircleNavIcon(iconPath: 'assets/icons/book.svg', isSelected: _selectedIndex == 1, onTap: () => setState(() => _selectedIndex = 1)),
          _CircleNavIcon(iconPath: 'assets/icons/mosque.svg', isSelected: _selectedIndex == 2, onTap: () {
            setState(() => _selectedIndex = 2);
            context.push('/prayer');
          }),
        ],
      ),
    );
  }
}

class _LastReadCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: AppColors.shadowLight, blurRadius: 12, offset: Offset(0, 8))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset('assets/quran.jpg', fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {
                return Container(color: const Color.fromARGB(230, 11, 53, 29), child: const Center(child: Icon(Icons.menu_book, color: Colors.white, size: 48)));
              }),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [AppColors.primaryDark.withOpacity(0.7), AppColors.primaryDark.withOpacity(0.4), Colors.transparent],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                    padding: const EdgeInsets.all(12),
                    child: const Icon(Icons.menu_book, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Last Read', style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                        const SizedBox(height: 4),
                        Text('Al-Fatiah', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                        Text('Ayah no. 1', style: GoogleFonts.poppins(fontSize: 12, color: Colors.white.withOpacity(0.8))),
                      ],
                    ),
                  ),
                  Container(
                    height: 48, width: 48,
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [BoxShadow(color: AppColors.shadowMedium, blurRadius: 8, offset: Offset(0, 4))],
                    ),
                    child: const Icon(Icons.play_arrow, color: Colors.white, size: 24),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopTabs extends StatefulWidget {
  @override
  State<_TopTabs> createState() => _TopTabsState();
}

class _TopTabsState extends State<_TopTabs> {
  int index = 0;
  final tabs = const ['Surah', 'Para', 'Page', 'Hijb'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < tabs.length; i++)
              GestureDetector(
                onTap: () => setState(() => index = i),
                child: Text(
                  tabs[i],
                  style: GoogleFonts.poppins(
                    fontWeight: i == index ? FontWeight.w700 : FontWeight.w500,
                    color: i == index ? AppColors.primaryDark : AppColors.textLight,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Container(height: 2, color: AppColors.shadowLight),
        AnimatedAlign(
          duration: const Duration(milliseconds: 250),
          alignment: Alignment(-1.0 + (index * 2.0 / (tabs.length - 1)), 0),
          child: Container(margin: const EdgeInsets.only(top: 2), width: 50, height: 3, color: AppColors.primary),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class _CircleNavIcon extends StatelessWidget {
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const _CircleNavIcon({required this.iconPath, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryDark : AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: const [BoxShadow(color: AppColors.shadowLight, blurRadius: 12, offset: Offset(0, 8))],
        ),
        child: SvgPicture.asset(iconPath, color: isSelected ? Colors.white : AppColors.primaryDark, width: 24, height: 24),
      ),
    );
  }
}

