// The data classes of the app: Paramedic, Certification and LeaveRequest.

// The two ranks a paramedic can have.
const String rankParamedic = 'Paramedic';
const String rankAssistant = 'Assistant Paramedic';

// A certificate is valid, expires within 30 days, or has expired.
enum CertStatus { valid, expiringSoon, expired }

// A leave request waits for the admin, then gets approved or rejected.
enum LeaveStatus { pending, approved, rejected }

// Short month names, used by formatDate.
const List<String> monthNames = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

// Turns a date into text like "12 Dec 2026".
String formatDate(DateTime date) {
  return '${date.day} ${monthNames[date.month - 1]} ${date.year}';
}

// Today's date with the time set to midnight.
DateTime today() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

class Certification {
  final String name;
  final DateTime expiryDate;

  Certification({required this.name, required this.expiryDate});

  // Number of days until the certificate expires.
  // A negative number means it has already expired.
  // (We divide hours by 24 and round, so daylight saving can't make it off by one.)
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

  // A short sentence shown under the certificate name.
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
  final String rank; // rankParamedic or rankAssistant
  final String centre;
  final String ambulance;
  final String phone;
  final String emergencyContact;
  final List<int> shiftDays; // 1 = Monday ... 7 = Sunday
  final List<Certification> certifications;
  final int missionsThisMonth;
  bool isOnDuty; // not final: it changes when the admin checks them in or out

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

  // First letter of the first and last name, e.g. "Ahmad Thraya" -> "AT".
  // "Al-" is skipped, so "Assem Al-Mograbi" -> "AM".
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
  LeaveStatus status; // not final: the admin changes it

  LeaveRequest({
    required this.paramedic,
    required this.date,
    required this.days,
    required this.reason,
    this.status = LeaveStatus.pending,
  });
}

// One line in the dashboard alerts: which paramedic and which certificate.
class CertAlert {
  final Paramedic paramedic;
  final Certification certification;

  CertAlert({required this.paramedic, required this.certification});
}
