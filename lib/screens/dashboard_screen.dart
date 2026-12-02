import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/paramedic.dart';
import '../theme.dart';
import '../widgets/erc_logo.dart';
import '../widgets/section_title.dart';
import '../widgets/stat_card.dart';
import '../widgets/status_badge.dart';
import 'login_screen.dart';
import 'paramedics_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Future<void> openScreen(Widget screen) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    if (mounted) setState(() {});
  }

  Widget stat(IconData icon, int value, String label, [Color? color]) {
    return Expanded(
      child: StatCard(
        icon: icon,
        value: '$value',
        label: label,
        color: color ?? AppColors.textDark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final alerts = AppData.certificationAlerts();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [ErcLogo(size: 36), SizedBox(width: 10), Text('ERC Admin')],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(pagePadding),
        children: [
          const Text(
            'Welcome back, Admin',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              stat(
                Icons.groups_outlined,
                AppData.totalParamedics(),
                'Total paramedics',
              ),
              const SizedBox(width: 12),
              stat(
                Icons.medical_services_outlined,
                AppData.onDutyCount(),
                'On duty now',
                AppColors.green,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              stat(
                Icons.local_shipping_outlined,
                AppData.totalMissions(),
                'Missions this month',
              ),
              const SizedBox(width: 12),
              stat(
                Icons.warning_amber_rounded,
                alerts.length,
                'Alerts',
                AppColors.red,
              ),
            ],
          ),

          const SectionTitle(title: 'Certification alerts'),
          Card(
            child: Column(
              children: [
                for (final alert in alerts)
                  ListTile(
                    onTap: () =>
                        openScreen(ProfileScreen(paramedic: alert.paramedic)),
                    title: Text(alert.paramedic.name),
                    subtitle: Text(
                      '${alert.certification.name} · ${alert.certification.statusText}',
                    ),
                    trailing: certBadge(alert.certification.status),
                  ),
              ],
            ),
          ),

          const SectionTitle(title: 'Leave requests'),
          Card(
            child: Column(
              children: [
                for (final request in AppData.leaveRequests)
                  ListTile(
                    title: Text(request.paramedic.name),
                    subtitle: Text(
                      '${formatDate(request.date)} · ${request.reason}',
                    ),
                    trailing: request.status != LeaveStatus.pending
                        ? leaveBadge(request.status)
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: AppColors.red,
                                ),
                                onPressed: () => setState(
                                  () => AppData.rejectLeave(request),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.check,
                                  color: AppColors.green,
                                ),
                                onPressed: () => setState(
                                  () => AppData.approveLeave(request),
                                ),
                              ),
                            ],
                          ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => openScreen(const ParamedicsScreen()),
            child: const Text('View all paramedics'),
          ),
        ],
      ),
    );
  }
}
