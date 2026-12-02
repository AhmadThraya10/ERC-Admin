# ERC Admin

ERC Admin is a Flutter app we made for the Emergency and Relief Corps (ERC) in Lebanon, known in Arabic as جهاز الطوارئ والإغاثة. It is our project for CSCI410 Mobile Application, Project 1.

Made by Ahmad Thraya and Abdal Rahman Yassin.

## Why we made it

ERC has paramedics spread over many centres, and the admins had no single place to check on them. We wanted one app where an admin can see who is on duty right now, whose certificates are about to expire, and which leave requests still need an answer.

## What's in the app

The app has four screens.

1. **Login.** You sign in with a demo account (see below). A wrong username or password shows an error.
2. **Dashboard.** Shows the total number of paramedics, how many are on duty, the missions this month and the number of alerts. Below that are the certificates that expired or will expire within 30 days, and the leave requests, which you can approve or reject.
3. **Paramedics.** The full list. You can search by name or centre and filter by Paramedic, Assistant or On duty.
4. **Profile.** One paramedic's details: age, blood type, centre, ambulance, phone and emergency contact. It also shows their shift days, their certificates and their missions, and has a button to check them in or out.

If you check someone in or approve a leave request, the other screens show the change straight away.

## How to run it

You need Flutter installed and an Android phone or emulator. Then:

```
git clone https://github.com/AhmadThraya10/ERC-Admin.git
cd ERC-Admin
flutter pub get
flutter run
```

To try it in Chrome instead, run `flutter run -d chrome`.

To check the code and run our tests:

```
flutter analyze
flutter test
```

## Demo login

| Username | Password |
|----------|----------|
| `admin`  | `erc2026` |

This login is only for the demo. The account is written in the code (`lib/data/sample_data.dart`), so please don't treat it as real security.

## About the data

- The paramedic names are our team and classmates. Their ages, blood types, phone numbers, certificates and mission counts are made up.
- The centres are real ERC centres. We took them from the [Lebanese Succour Association website](https://lsa-lb.org/?page_id=2657).
- We use the ERC name and logo with ERC's permission.
- Project 1 doesn't allow a database, so the data lives in memory in `lib/data/sample_data.dart`. Restarting the app resets everything.
- Certificate dates are counted from the current day, so the app always has some expired and expiring certificates to show.

## How the code is organised

```
lib/
  main.dart               starts the app on the login screen
  theme.dart              colors and styles used on every screen
  models/paramedic.dart   Paramedic, Certification and LeaveRequest classes
  data/sample_data.dart   test data, login check, totals, alerts, search and filters
  screens/                the four screens
  widgets/                cards and badges we reuse across screens
```

Ahmad worked on the screens, widgets and theme. Abdal Rahman worked on the models, the data and the logic behind them. We use `setState` for state and no extra packages.
