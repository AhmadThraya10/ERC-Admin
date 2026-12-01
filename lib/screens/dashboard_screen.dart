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

// Screen 2: totals, certificate alerts and leave requests.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Open another screen, then rebuild when we come back,
  // so changes made there (like checking in) show here too.
  Future<void> openScreen(Widget screen) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
    if (mounted) setState(() {});
  }

  void logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final alerts = AppData.certificationAlerts();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            ErcLogo(size: 36),
            SizedBox(width: 10),
            Text('ERC Admin'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Log out',
            onPressed: logout,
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
          const SizedBox(height: 4),
          Text(
            'Today · ${formatDate(today())}',
            style: const TextStyle(color: AppColors.textGrey),
          ),
          const SizedBox(height: 16),

          // The four summary cards, two per row
          Row(
            children: [
              Expanded(
                child: StatCard(
                  icon: Icons.groups_outlined,
                  value: '${AppData.totalParamedics()}',
                  label: 'Total paramedics',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  icon: Icons.medical_services_outlined,
                  value: '${AppData.onDutyCount()}',
                  label: 'On duty now',
                  color: AppColors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  icon: Icons.local_shipping_outlined,
                  value: '${AppData.totalMissions()}',
                  label: 'Missions this month',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  icon: Icons.warning_amber_rounded,
                  value: '${alerts.length}',
                  label: 'Alerts',
                  color: AppColors.red,
                ),
              ),
            ],
          ),

          // ---------- Certification alerts ----------
          const SectionTitle(title: 'Certification alerts'),
          if (alerts.isEmpty)
            const Card(
              child: ListTile(
                leading: Icon(Icons.check_circle_outline,
                    color: AppColors.green),
                title: Text('All certifications are valid'),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (final alert in alerts) buildAlertRow(alert),
                ],
              ),
            ),

          // ---------- Leave requests ----------
          SectionTitle(
            title: 'Leave requests (${AppData.pendingLeaveCount()} waiting)',
          ),
          for (final request in AppData.leaveRequests)
            buildLeaveCard(request),

          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => openScreen(const ParamedicsScreen()),
            icon: const Icon(Icons.people_alt_outlined),
            label: const Text('View all paramedics'),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // One alert: who, which certificate, and how urgent. Tap to open the profile.
  Widget buildAlertRow(CertAlert alert) {
    return ListTile(
      onTap: () => openScreen(ProfileScreen(paramedic: alert.paramedic)),
      leading: Icon(
        Icons.badge_outlined,
        color: alert.certification.status == CertStatus.expired
            ? AppColors.red
            : AppColors.orange,
      ),
      title: Text(
        alert.paramedic.name,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        '${alert.certification.name} · ${alert.certification.statusText}',
      ),
      trailing: certBadge(alert.certification.status),
    );
  }

  // One leave request with Approve / Reject buttons while it is pending.
  Widget buildLeaveCard(LeaveRequest request) {
    final daysText = request.days == 1 ? '1 day' : '${request.days} days';

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      request.paramedic.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  leaveBadge(request.status),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${formatDate(request.date)} · $daysText · ${request.reason}',
                style: const TextStyle(color: AppColors.textGrey),
              ),

              // Buttons only while the request is still pending
              if (request.status == LeaveStatus.pending) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() => AppData.rejectLeave(request));
                        },
                        child: const Text('Reject'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.green,
                        ),
                        onPressed: () {
                          setState(() => AppData.approveLeave(request));
                        },
                        child: const Text('Approve'),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
