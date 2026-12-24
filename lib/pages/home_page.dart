import 'package:flutter/material.dart';
import 'package:ifcam/controllers/auth_controller.dart';
import '../data/dummy_data.dart';
import '../models/schedule.dart';
import '../utils/format.dart';
import 'detail_page.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final now = getNow();
    final schedules = dummySchedules
        .where((s) => s.week == currentWeek)
        .toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Obx(() {
            final user = controller.user.value;
            if (user == null) return SizedBox();

            return Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Color(0xFF1E40AF),
                  backgroundImage: user.profilePicture == null
                      ? null
                      : AssetImage(user.profilePicture!),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Halo, ${user.fullName}!',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${user.role} IFLAB',
                        style: TextStyle(color: Colors.blueGrey),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatDate(now),
                style: const TextStyle(color: Colors.blueGrey),
              ),
              const Text(
                'Minggu $currentWeek',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E40AF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (schedules.isEmpty)
            const Center(child: Text('Tidak ada jadwal minggu ini')),
          for (final s in schedules)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ScheduleCard(
                schedule: s,
                isActive: s.isActive(now),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPage(schedule: s),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class ScheduleCard extends StatelessWidget {
  final Schedule schedule;
  final bool isActive;
  final VoidCallback onTap;

  const ScheduleCard({
    super.key,
    required this.schedule,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isActive ? const Color(0xFFDDE5FF) : Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isActive ? const Color(0xFF1E40AF) : Colors.transparent,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      schedule.course,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    schedule.room,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
              if (isActive)
                const Text(
                  '• Sedang berlangsung',
                  style: TextStyle(fontSize: 12, color: Color(0xFF1E40AF)),
                ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          formatDate(schedule.date),
                          style: const TextStyle(fontSize: 12),
                        ),
                        Text(
                          schedule.timeRange,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    schedule.attended ? 'Hadir' : 'Tidak Hadir',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: schedule.attended ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
