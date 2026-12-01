# ERC Admin

A paramedic management app for the Emergency and Relief Corps (ERC), Lebanon
(جهاز الطوارئ والإغاثة).
CSCI410 Mobile Application, Project 1.
Built with Flutter by Ahmad Thraya and Abdal Rahman Yassin.

ERC Admin gives the ERC administration one place to see their paramedics:
who is on duty, whose certificates are expiring, and which leave requests
are waiting.

## Screens

1. **Login**: demo sign-in with one account.
2. **Dashboard**: total paramedics, on duty now, missions this month, alerts;
   certificate alerts; leave requests with Approve / Reject.
3. **Paramedics**: list with search and filters (All, Paramedic, Assistant, On duty).
4. **Profile**: details, shift days, certificates with a valid / expiring / expired
   badge, missions, leave requests, and a Check in / Check out button.

Changes (checking in, approving leave) show on every screen while the app runs.

## How to run

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) and an
Android phone or emulator.

```
git clone https://github.com/AhmadThraya10/ERC-Admin.git
cd ERC-Admin
flutter pub get
flutter run
```

To check the code and run the tests:

```
flutter analyze
flutter test
```

## Demo login

| Username | Password  |
|----------|-----------|
| `admin`  | `erc2026` |

This is a **demo login, not real security**. The account is written in the code
(`lib/data/sample_data.dart`) so the app can be shown in class.

## Data

- **The data is test data.** The names are our team and classmates; their ages,
  blood types, phone numbers, certificates and missions are made up.
- The centres (Tripoli, Qalamoun, Dinniyeh, Akkar, Arsal, Bar Elias, West Bekaa,
  Saida) are real ERC centres, taken from the
  [Lebanese Succour Association website](https://lsa-lb.org/?page_id=2657).
- The ERC name and logo are used with ERC's permission.
- There is **no database** (as required for Project 1). The data is kept in memory
  in `lib/data/sample_data.dart` and resets when the app restarts.
- Certificate expiry dates are set relative to today, so the alerts always show.

## Code structure

```
lib/
├── main.dart                  app start, theme, first screen
├── theme.dart                 colors and styles             (Ahmad)
├── models/paramedic.dart      Paramedic, Certification,
│                              LeaveRequest                  (Abdal Rahman)
├── data/sample_data.dart      test data + logic: login, counts,
│                              alerts, search, filters       (Abdal Rahman)
├── screens/                   the 4 screens                 (Ahmad)
└── widgets/                   reusable cards and badges     (Ahmad)
```

State is handled with `setState` only, no extra packages.
