import 'package:flutter/material.dart';
import '../models/paramedic.dart';
import '../theme.dart';
import 'initials_avatar.dart';

// One paramedic in the list: initials, name, rank, centre and a duty dot.
class ParamedicCard extends StatelessWidget {
  final Paramedic paramedic;
  final VoidCallback onTap;

  const ParamedicCard({super.key, required this.paramedic, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final dotColor = paramedic.isOnDuty ? AppColors.green : AppColors.grey;

    return Card(
      clipBehavior: Clip.antiAlias, // keeps the tap ripple inside the corners
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              InitialsAvatar(text: paramedic.initials),
              const SizedBox(width: 14),

              // Name, rank and centre
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      paramedic.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${paramedic.rank} · ${paramedic.centre}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textGrey,
                      ),
                    ),
                  ],
                ),
              ),

              // Green dot = on duty, grey dot = off duty
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                paramedic.isOnDuty ? 'On duty' : 'Off',
                style: TextStyle(fontSize: 12, color: dotColor),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, color: AppColors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
