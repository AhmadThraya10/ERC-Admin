import '../models/paramedic.dart';

// AppData holds all the app's data in memory, plus the logic that reads
// and changes it. There is no database: everything resets when the app
// restarts. The names are our team and classmates; every other detail
// below (ages, blood types, phone numbers, certificates) is made up.
class AppData {
  // ---------- Demo login (not real security) ----------
  static const String demoUsername = 'admin';
  static const String demoPassword = 'erc2026';

  // Ignores extra spaces and capital letters in the username,
  // so "Admin " still works.
  static bool checkLogin(String username, String password) {
    return username.trim().toLowerCase() == demoUsername &&
        password.trim() == demoPassword;
  }

  // ---------- Sample data ----------

  // A date a number of days away from today (negative = in the past).
  // Using this keeps the alerts working whatever day the app is run.
  static DateTime daysFromToday(int days) {
    return today().add(Duration(days: days));
  }

  static final List<Paramedic> paramedics = [
    Paramedic(
      id: 'P01',
      name: 'Abd al-Rahman Yassin',
      age: 29,
      bloodType: 'O+',
      rank: rankParamedic,
      centre: 'Tripoli',
      ambulance: 'Ambulance 1',
      phone: '+961 70 000 101',
      emergencyContact: 'Mother · +961 70 000 201',
      shiftDays: [1, 3, 5],
      certifications: [
        Certification(name: 'Basic Life Support', expiryDate: daysFromToday(12)),
        Certification(name: 'First Aid', expiryDate: daysFromToday(210)),
      ],
      missionsThisMonth: 18,
      isOnDuty: true,
    ),
    Paramedic(
      id: 'P02',
      name: 'Ahmad Thraya',
      age: 25,
      bloodType: 'A+',
      rank: rankAssistant,
      centre: 'Tripoli',
      ambulance: 'Ambulance 2',
      phone: '+961 70 000 102',
      emergencyContact: 'Father · +961 70 000 202',
      shiftDays: [2, 4, 6],
      certifications: [
        Certification(name: 'Basic Life Support', expiryDate: daysFromToday(150)),
        Certification(name: 'First Aid', expiryDate: daysFromToday(95)),
      ],
      missionsThisMonth: 11,
    ),
    Paramedic(
      id: 'P03',
      name: 'Assem Al-Mograbi',
      age: 34,
      bloodType: 'B+',
      rank: rankParamedic,
      centre: 'Qalamoun',
      ambulance: 'Ambulance 3',
      phone: '+961 70 000 103',
      emergencyContact: 'Father · +961 70 000 203',
      shiftDays: [1, 2, 3],
      certifications: [
        Certification(name: 'Basic Life Support', expiryDate: daysFromToday(80)),
        Certification(name: 'First Aid', expiryDate: daysFromToday(-5)),
      ],
      missionsThisMonth: 24,
      isOnDuty: true,
    ),
    Paramedic(
      id: 'P04',
      name: 'Yusuf Al-Khatib',
      age: 27,
      bloodType: 'AB+',
      rank: rankParamedic,
      centre: 'Saida',
      ambulance: 'Ambulance 4',
      phone: '+961 70 000 104',
      emergencyContact: 'Brother · +961 70 000 204',
      shiftDays: [3, 4, 7],
      certifications: [
        Certification(name: 'Basic Life Support', expiryDate: daysFromToday(300)),
        Certification(name: 'First Aid', expiryDate: daysFromToday(120)),
      ],
      missionsThisMonth: 15,
    ),
    Paramedic(
      id: 'P05',
      name: 'Yusuf Faraj',
      age: 22,
      bloodType: 'O-',
      rank: rankAssistant,
      centre: 'Dinniyeh',
      ambulance: 'Ambulance 5',
      phone: '+961 70 000 105',
      emergencyContact: 'Mother · +961 70 000 205',
      shiftDays: [5, 6, 7],
      certifications: [
        Certification(name: 'Basic Life Support', expiryDate: daysFromToday(25)),
        Certification(name: 'First Aid', expiryDate: daysFromToday(180)),
      ],
      missionsThisMonth: 7,
      isOnDuty: true,
    ),
    Paramedic(
      id: 'P06',
      name: 'Abd al-Rahman Hajar',
      age: 31,
      bloodType: 'A-',
      rank: rankParamedic,
      centre: 'Bar Elias',
      ambulance: 'Ambulance 6',
      phone: '+961 70 000 106',
      emergencyContact: 'Sister · +961 70 000 206',
      shiftDays: [1, 4, 6],
      certifications: [
        Certification(name: 'Basic Life Support', expiryDate: daysFromToday(240)),
        Certification(name: 'First Aid', expiryDate: daysFromToday(60)),
      ],
      missionsThisMonth: 20,
    ),
    Paramedic(
      id: 'P07',
      name: 'Jomaa Al-Azanki',
      age: 24,
      bloodType: 'B-',
      rank: rankAssistant,
      centre: 'Arsal',
      ambulance: 'Ambulance 7',
      phone: '+961 70 000 107',
      emergencyContact: 'Father · +961 70 000 207',
      shiftDays: [2, 5],
      certifications: [
        Certification(name: 'Basic Life Support', expiryDate: daysFromToday(-40)),
        Certification(name: 'First Aid', expiryDate: daysFromToday(140)),
      ],
      missionsThisMonth: 9,
    ),
    Paramedic(
      id: 'P08',
      name: 'Mohammad Hamoud',
      age: 28,
      bloodType: 'O+',
      rank: rankParamedic,
      centre: 'Akkar',
      ambulance: 'Ambulance 8',
      phone: '+961 70 000 108',
      emergencyContact: 'Brother · +961 70 000 208',
      shiftDays: [1, 3, 6],
      certifications: [
        Certification(name: 'Basic Life Support', expiryDate: daysFromToday(190)),
        Certification(name: 'First Aid', expiryDate: daysFromToday(270)),
      ],
      missionsThisMonth: 16,
      isOnDuty: true,
    ),
    Paramedic(
      id: 'P09',
      name: 'Soki Al-Mograbi',
      age: 26,
      bloodType: 'A+',
      rank: rankAssistant,
      centre: 'West Bekaa',
      ambulance: 'Ambulance 9',
      phone: '+961 70 000 109',
      emergencyContact: 'Mother · +961 70 000 209',
      shiftDays: [4, 5, 7],
      certifications: [
        Certification(name: 'Basic Life Support', expiryDate: daysFromToday(110)),
        Certification(name: 'First Aid', expiryDate: daysFromToday(330)),
      ],
      missionsThisMonth: 6,
    ),
  ];

  static final List<LeaveRequest> leaveRequests = [
    LeaveRequest(
      paramedic: paramedics[1], // Ahmad Thraya
      date: daysFromToday(3),
      days: 1,
      reason: 'Family event',
    ),
    LeaveRequest(
      paramedic: paramedics[2], // Assem Al-Mograbi
      date: daysFromToday(7),
      days: 2,
      reason: 'Medical appointment',
    ),
    LeaveRequest(
      paramedic: paramedics[5], // Abd al-Rahman Hajar
      date: daysFromToday(10),
      days: 1,
      reason: 'University exam',
    ),
  ];

  // ---------- Dashboard numbers ----------

  static int totalParamedics() {
    return paramedics.length;
  }

  static int onDutyCount() {
    int count = 0;
    for (final p in paramedics) {
      if (p.isOnDuty) count++;
    }
    return count;
  }

  static int totalMissions() {
    int total = 0;
    for (final p in paramedics) {
      total += p.missionsThisMonth;
    }
    return total;
  }

  // Every certificate that is expired or expires within 30 days,
  // with the most urgent one first.
  static List<CertAlert> certificationAlerts() {
    final List<CertAlert> alerts = [];
    for (final p in paramedics) {
      for (final c in p.certifications) {
        if (c.status != CertStatus.valid) {
          alerts.add(CertAlert(paramedic: p, certification: c));
        }
      }
    }
    alerts.sort((a, b) =>
        a.certification.daysLeft.compareTo(b.certification.daysLeft));
    return alerts;
  }

  static int pendingLeaveCount() {
    int count = 0;
    for (final r in leaveRequests) {
      if (r.status == LeaveStatus.pending) count++;
    }
    return count;
  }

  // Leave requests of one paramedic (shown on their profile).
  static List<LeaveRequest> leaveRequestsFor(Paramedic paramedic) {
    return leaveRequests.where((r) => r.paramedic == paramedic).toList();
  }

  // ---------- Search and filters ----------

  // The filter chips shown on the paramedics list.
  static const List<String> filters = ['All', 'Paramedic', 'Assistant', 'On duty'];

  // Keeps the paramedics whose name or centre contains the search text
  // and who match the selected filter chip.
  static List<Paramedic> searchParamedics(String query, String filter) {
    final text = query.trim().toLowerCase();
    return paramedics.where((p) {
      final matchesText = p.name.toLowerCase().contains(text) ||
          p.centre.toLowerCase().contains(text);

      bool matchesFilter = true;
      if (filter == 'Paramedic') matchesFilter = !p.isAssistant;
      if (filter == 'Assistant') matchesFilter = p.isAssistant;
      if (filter == 'On duty') matchesFilter = p.isOnDuty;

      return matchesText && matchesFilter;
    }).toList();
  }

  // ---------- Actions ----------

  // Check in if off duty, check out if on duty.
  static void toggleDuty(Paramedic paramedic) {
    paramedic.isOnDuty = !paramedic.isOnDuty;
  }

  static void approveLeave(LeaveRequest request) {
    request.status = LeaveStatus.approved;
  }

  static void rejectLeave(LeaveRequest request) {
    request.status = LeaveStatus.rejected;
  }
}
