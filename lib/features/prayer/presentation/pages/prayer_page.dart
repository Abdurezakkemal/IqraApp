import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iqra_app/core/theme/app_colors.dart';
import 'package:iqra_app/features/prayer/data/models/prayer_model.dart';
import 'package:iqra_app/features/prayer/presentation/bloc/prayer_bloc.dart';
import 'package:iqra_app/core/di/service_locator.dart';
import 'package:table_calendar/table_calendar.dart';

class PrayerPage extends StatefulWidget {
  const PrayerPage({super.key});

  @override
  State<PrayerPage> createState() => _PrayerPageState();
}

class _PrayerPageState extends State<PrayerPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PrayerBloc>()..add(const FetchPrayerTimes()),
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.backgroundGradient,
          ),
          child: Column(
            children: [
              _buildAppBar(context),
              _buildCalendar(),
              Expanded(
                child: BlocBuilder<PrayerBloc, PrayerState>(
                  builder: (context, state) {
                    if (state is PrayerLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    }
                    if (state is PrayerLoaded) {
                      return Column(
                        children: [
                          _PrayerTimesCard(timings: state.prayerData.timings),
                          const _QiblaDirectionCard(),
                        ],
                      );
                    }
                    if (state is PrayerError) {
                      return Center(child: Text(state.message));
                    }
                    return const Center(
                      child: Text('Select a date to see prayer times.'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        child: Row(
          children: [
            InkWell(
              onTap: () => Navigator.of(context).pop(),
              child: const Icon(
                Icons.arrow_back,
                color: AppColors.primary,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              'Prayer',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: TableCalendar(
          firstDay: DateTime.utc(2010, 10, 16),
          lastDay: DateTime.utc(2030, 3, 14),
          focusedDay: _focusedDay,
          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          onDaySelected: (selectedDay, focusedDay) {
            if (!isSameDay(_selectedDay, selectedDay)) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
              // You can add logic here to fetch prayer times for the selected date
            }
          },
          headerStyle: HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
            titleTextStyle: GoogleFonts.poppins(
              fontSize: 16.0,
              color: AppColors.primaryDark,
              fontWeight: FontWeight.bold,
            ),
            leftChevronIcon: const Icon(
              Icons.chevron_left,
              color: AppColors.primaryDark,
            ),
            rightChevronIcon: const Icon(
              Icons.chevron_right,
              color: AppColors.primaryDark,
            ),
          ),
          calendarStyle: CalendarStyle(
            todayDecoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
            selectedDecoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            defaultTextStyle: GoogleFonts.poppins(color: AppColors.primaryDark),
            weekendTextStyle: GoogleFonts.poppins(color: AppColors.primary),
          ),
          daysOfWeekStyle: DaysOfWeekStyle(
            weekdayStyle: GoogleFonts.poppins(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w600,
            ),
            weekendStyle: GoogleFonts.poppins(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _PrayerTimesCard extends StatelessWidget {
  final Timings timings;

  const _PrayerTimesCard({required this.timings});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _PrayerTimeItem(name: 'Fajr', time: timings.fajr),
                _PrayerTimeItem(name: 'Dhuhr', time: timings.dhuhr),
                _PrayerTimeItem(name: 'Asr', time: timings.asr),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _PrayerTimeItem(name: 'Maghrib', time: timings.maghrib),
                _PrayerTimeItem(name: 'Isha', time: timings.isha),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QiblaDirectionCard extends StatelessWidget {
  const _QiblaDirectionCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Direction',
              style: GoogleFonts.poppins(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const Icon(Icons.send, color: AppColors.primary, size: 24),
          ],
        ),
      ),
    );
  }
}

class _PrayerTimeItem extends StatelessWidget {
  final String name;
  final String time;

  const _PrayerTimeItem({required this.name, required this.time});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          name,
          style: GoogleFonts.poppins(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: GoogleFonts.poppins(color: AppColors.primary, fontSize: 14),
        ),
      ],
    );
  }
}
