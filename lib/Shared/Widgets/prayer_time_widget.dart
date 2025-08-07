import 'dart:async';
import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:adhan/adhan.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class PrayerTimesWidget extends StatefulWidget {
  const PrayerTimesWidget({super.key});

  @override
  State<PrayerTimesWidget> createState() => _PrayerTimesWidgetState();
}

class _PrayerTimesWidgetState extends State<PrayerTimesWidget> {
  late PrayerTimes _prayerTimes;
  late Timer _timer;
  Duration _timeLeft = Duration.zero;
  String _nextPrayer = '';

  @override
  void initState() {
    super.initState();
    _calculatePrayerTimes();
    _startCountdown();
  }

  void _calculatePrayerTimes() {
    final coordinates = Coordinates(36.75, 3.04); // موقع الجزائر كمثال
    final params = CalculationMethod.egyptian.getParameters();
    _prayerTimes = PrayerTimes.today(coordinates, params);
    _updateNextPrayer();
  }

  void _updateNextPrayer() {
    final now = DateTime.now();
    final next = _prayerTimes.nextPrayer();
    _nextPrayer = next.name;
    final nextTime = _prayerTimes.timeForPrayer(next);
    _timeLeft = nextTime!.difference(now);
    setState(() {});
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateNextPrayer();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget _buildPrayerRow(
    String name,
    DateTime time, {
    bool highlighted = false,
    String? svgs,
  }) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: highlighted
          ? BoxDecoration(
              border: Border.all(color: AppColors.borderColor, width: 1.0),
              borderRadius: BorderRadius.circular(8.0),
            )
          : null,
      child: Column(
        children: [
          SvgPicture.asset(
            svgs ?? "assets/icons/muslim.svg",
            color: highlighted ? Colors.green : Colors.grey,
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: highlighted ? Colors.green : Colors.black,
            ),
          ),
          Text(
            DateFormat("HH:mm").format(time),
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.backgroundAppColor,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 70,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "باقي على صلاة $_nextPrayer",
                        style: AppTextStyle.timeText,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "${_timeLeft.inMinutes.remainder(60).toString().padLeft(2, '0')}:${_timeLeft.inSeconds.remainder(60).toString().padLeft(2, '0')} دقيقة",
                        style: AppTextStyle.text,
                      ),
                    ],
                  ),
                  VerticalDivider(thickness: 2),
                  Column(
                    children: [
                      Text(
                        "${DateTime.now().day}",
                        style: AppTextStyle.timeText.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                      SizedBox(height: 10),
                      const Text("شعبان، 1446 هجري", style: AppTextStyle.text),
                    ],
                  ),
                ],
              ),
            ),
            // const Divider(height: 32),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildPrayerRow(
                  "الفجر",
                  _prayerTimes.fajr,
                  highlighted: _nextPrayer == "fajr",
                ),
                _buildPrayerRow(
                  "الشروق",
                  _prayerTimes.sunrise,
                  highlighted: _nextPrayer == "sunrise",
                  svgs: "assets/prayIcons/SunHorizon.svg",
                ),
                _buildPrayerRow(
                  "الظهر",
                  _prayerTimes.dhuhr,
                  highlighted: _nextPrayer == "dhuhr",
                  svgs: "assets/prayIcons/Sun.svg",
                ),
                _buildPrayerRow(
                  "العصر",
                  _prayerTimes.asr,
                  highlighted: _nextPrayer == "asr",
                  svgs: "assets/prayIcons/CloudSun.svg",
                ),
                _buildPrayerRow(
                  "المغرب",
                  _prayerTimes.maghrib,
                  highlighted: _nextPrayer == "maghrib",
                  svgs: "assets/prayIcons/SunHorizon.svg",
                ),
                _buildPrayerRow(
                  "العشاء",
                  _prayerTimes.isha,
                  highlighted: _nextPrayer == "isha",
                  svgs: "assets/prayIcons/MoonStars.svg",
                ),
              ],
            ),
            const SizedBox(height: 8),
            // const Text("عرض المواعيـد", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
