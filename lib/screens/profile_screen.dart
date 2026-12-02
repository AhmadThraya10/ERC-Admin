import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/paramedic.dart';
import '../theme.dart';
import '../widgets/initials_avatar.dart';
import '../widgets/section_title.dart';
import '../widgets/stat_card.dart';
import '../widgets/status_badge.dart';

class ProfileScreen extends StatefulWidget {
  final Paramedic paramedic;

  const ProfileScreen({super.key, required this.paramedic});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const List<String> dayLetters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  void toggleDuty() {
    setState(() => AppData.toggleDuty(widget.paramedic));

    final message = widget.paramedic.isOnDuty
        ? '${widget.paramedic.name} checked in'
        : '${widget.paramedic.name} checked out';
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.paramedic;
    final leaves = AppData.leaveRequestsFor(p);

    return Scaffold(
      appBar: AppBar(title: const Text('Paramedic profile')),
      body: ListView(
        padding: const EdgeInsets.all(pagePadding),
        children: [
          buildHeader(p),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: StatCard(
                  icon: Icons.local_shipping_outlined,
                  value: '${p.missionsThisMonth}',
                  label: 'Missions this month',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  icon: Icons.calendar_month_outlined,
                  value: '${p.shiftDays.length}',
                  label: 'Shifts per week',
                ),
              ),
            ],
          ),

          const SectionTitle(title: 'Details'),
          Card(
            child: Column(
              children: [
                buildInfoRow(Icons.cake_outlined, 'Age', '${p.age} years'),
                buildInfoRow(
                  Icons.bloodtype_outlined,
                  'Blood type',
                  p.bloodType,
                ),
                buildInfoRow(Icons.location_on_outlined, 'Centre', p.centre),
                buildInfoRow(
                  Icons.airport_shuttle_outlined,
                  'Ambulance',
                  p.ambulance,
                ),
                buildInfoRow(Icons.phone_outlined, 'Phone', p.phone),
                buildInfoRow(
                  Icons.contact_emergency_outlined,
                  'Emergency',
                  p.emergencyContact,
                ),
              ],
            ),
          ),

          const SectionTitle(title: 'Shift days'),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (int weekday = 1; weekday <= 7; weekday++)
                    buildDayCircle(
                      dayLetters[weekday - 1],
                      p.shiftDays.contains(weekday),
                    ),
                ],
              ),
            ),
          ),

          const SectionTitle(title: 'Certifications'),
          Card(
            child: Column(
              children: [
                for (final cert in p.certifications)
                  ListTile(
                    leading: const Icon(Icons.verified_outlined),
                    title: Text(cert.name),
                    subtitle: Text(cert.statusText),
                    trailing: certBadge(cert.status),
                  ),
              ],
            ),
          ),

          if (leaves.isNotEmpty) ...[
            const SectionTitle(title: 'Leave requests'),
            Card(
              child: Column(
                children: [
                  for (final leave in leaves)
                    ListTile(
                      leading: const Icon(Icons.event_busy_outlined),
                      title: Text(formatDate(leave.date)),
                      subtitle: Text(leave.reason),
                      trailing: leaveBadge(leave.status),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 8),
        ],
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(pagePadding),
          child: ElevatedButton.icon(
            onPressed: toggleDuty,
            style: ElevatedButton.styleFrom(
              backgroundColor: p.isOnDuty ? AppColors.textDark : AppColors.red,
            ),
            icon: Icon(p.isOnDuty ? Icons.logout : Icons.login),
            label: Text(p.isOnDuty ? 'Check out' : 'Check in'),
          ),
        ),
      ),
    );
  }

  Widget buildHeader(Paramedic p) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            InitialsAvatar(text: p.initials, radius: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    p.rank,
                    style: const TextStyle(color: AppColors.textGrey),
                  ),
                  const SizedBox(height: 8),
                  dutyBadge(p.isOnDuty),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textGrey),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: AppColors.textGrey)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDayCircle(String letter, bool isWorking) {
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isWorking ? AppColors.red : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: isWorking ? AppColors.red : AppColors.border),
      ),
      child: Text(
        letter,
        style: TextStyle(
          color: isWorking ? Colors.white : AppColors.textGrey,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
