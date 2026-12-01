import 'package:flutter/material.dart';
import '../models/paramedic.dart';
import '../theme.dart';

// A small rounded label with a colored background, e.g. "Expired".
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const StatusBadge({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12), // light version of the color
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// Badge for a certificate: green, orange or red.
StatusBadge certBadge(CertStatus status) {
  if (status == CertStatus.expired) {
    return const StatusBadge(label: 'Expired', color: AppColors.red);
  } else if (status == CertStatus.expiringSoon) {
    return const StatusBadge(label: 'Expiring soon', color: AppColors.orange);
  } else {
    return const StatusBadge(label: 'Valid', color: AppColors.green);
  }
}

// Badge for a leave request.
StatusBadge leaveBadge(LeaveStatus status) {
  if (status == LeaveStatus.approved) {
    return const StatusBadge(label: 'Approved', color: AppColors.green);
  } else if (status == LeaveStatus.rejected) {
    return const StatusBadge(label: 'Rejected', color: AppColors.red);
  } else {
    return const StatusBadge(label: 'Pending', color: AppColors.orange);
  }
}

// Badge showing if a paramedic is on duty.
StatusBadge dutyBadge(bool isOnDuty) {
  if (isOnDuty) {
    return const StatusBadge(label: 'On duty', color: AppColors.green);
  } else {
    return const StatusBadge(label: 'Off duty', color: AppColors.grey);
  }
}
