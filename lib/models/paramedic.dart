const String rankParamedic = 'Paramedic';
const String rankAssistant = 'Assistant Paramedic';

enum CertStatus { valid, expiringSoon, expired }

enum LeaveStatus { pending, approved, rejected }

const List<String> monthNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String formatDate(DateTime date) {
  return '${date.day} ${monthNames[date.month - 1]} ${date.year}';
}

DateTime today() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

class Certification {
  final String name;
  final DateTime expiryDate;

  Certification({required this.name, required this.expiryDate});

  int get daysLeft {
    return (expiryDate.difference(today()).inHours / 24).round();
  }

  CertStatus get status {
    if (daysLeft < 0) {
      return CertStatus.expired;
    } else if (daysLeft <= 30) {
      return CertStatus.expiringSoon;
    } else {
      return CertStatus.valid;
    }
  }

  String get statusText {
    if (daysLeft < 0) {
      return 'Expired ${-daysLeft} days ago';
    } else if (daysLeft == 0) {
      return 'Expires today';
    } else if (daysLeft <= 30) {
      return 'Expires in $daysLeft days';
    } else {
      return 'Valid until ${formatDate(expiryDate)}';
    }
  }
}

class Paramedic {
  final String id;
  final String name;
  final int age;
  final String bloodType;
  final String rank;
  final String centre;
  final String ambulance;
  final String phone;
  final String emergencyContact;
  final List<int> shiftDays;
  final List<Certification> certifications;
  final int missionsThisMonth;
  bool isOnDuty;

  Paramedic({
    required this.id,
    required this.name,
    required this.age,
    required this.bloodType,
    required this.rank,
    required this.centre,
    required this.ambulance,
    required this.phone,
    required this.emergencyContact,
    required this.shiftDays,
    required this.certifications,
    required this.missionsThisMonth,
    this.isOnDuty = false,
  });

  bool get isAssistant => rank == rankAssistant;

  String get initials {
    final parts = name.split(' ');
    final lastName = parts.last.replaceFirst('Al-', '');
    return (parts.first[0] + lastName[0]).toUpperCase();
  }
}

class LeaveRequest {
  final Paramedic paramedic;
  final DateTime date;
  final int days;
  final String reason;
  LeaveStatus status;

  LeaveRequest({
    required this.paramedic,
    required this.date,
    required this.days,
    required this.reason,
    this.status = LeaveStatus.pending,
  });
}

class CertAlert {
  final Paramedic paramedic;
  final Certification certification;

  CertAlert({required this.paramedic, required this.certification});
}
