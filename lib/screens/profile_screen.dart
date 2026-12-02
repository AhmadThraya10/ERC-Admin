import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/paramedic.dart';
import '../theme.dart';
import '../widgets/initials_avatar.dart';
import '../widgets/section_title.dart';
import '../widgets/status_badge.dart';

class ProfileScreen extends StatefulWidget {
  final Paramedic paramedic;

  const ProfileScreen({super.key, required this.paramedic});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const dayLetters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final p = widget.paramedic;

    final details = {
      'Age': '${p.age} years',
      'Blood type': p.bloodType,
      'Centre': p.centre,
      'Ambulance': p.ambulance,
      'Phone': p.phone,
      'Emergency': p.emergencyContact,
      'Missions this month': '${p.missionsThisMonth}',
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Paramedic profile')),
      body: ListView(
        padding: const EdgeInsets.all(pagePadding),
        children: [
          Card(
            child: ListTile(
              leading: InitialsAvatar(text: p.initials),
              title: Text(
                p.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(p.rank),
              trailing: dutyBadge(p.isOnDuty),
            ),
          ),

          const SectionTitle(title: 'Details'),
          Card(
            child: Column(
              children: [
                for (final entry in details.entries)
                  ListTile(
                    dense: true,
                    title: Text(entry.key),
                    trailing: Text(entry.value),
                  ),
              ],
            ),
          ),

          const SectionTitle(title: 'Shift days'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (int day = 1; day <= 7; day++)
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: p.shiftDays.contains(day)
                          ? AppColors.red
                          : AppColors.border,
                      child: Text(
                        dayLetters[day - 1],
                        style: TextStyle(
                          color: p.shiftDays.contains(day)
                              ? Colors.white
                              : AppColors.textGrey,
                        ),
                      ),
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
                    title: Text(cert.name),
                    subtitle: Text(cert.statusText),
                    trailing: certBadge(cert.status),
                  ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(pagePadding),
          child: ElevatedButton(
            onPressed: () => setState(() => AppData.toggleDuty(p)),
            style: ElevatedButton.styleFrom(
              backgroundColor: p.isOnDuty ? AppColors.textDark : AppColors.red,
            ),
            child: Text(p.isOnDuty ? 'Check out' : 'Check in'),
          ),
        ),
      ),
    );
  }
}
