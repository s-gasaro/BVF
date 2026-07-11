# BVF — BougeVersForme

A sports opportunity marketplace for the ALU ecosystem, built with Flutter and Firebase. Teams post sport opportunities; athletes discover ones matched to their skills and apply; teams review applicants ranked by fit.

## Features

- Role-based authentication (athlete, team, admin)
- Skill matching — opportunities ranked by how well they fit an athlete's skills
- Application pipeline: applied → shortlisted → interview → accepted / rejected, synced in real time
- Team verification by an admin
- Full CRUD on opportunities
- Dark / light mode
- English / French

## Tech Stack

Flutter · Dart · Firebase Authentication · Cloud Firestore · Provider

## Run

```bash
flutter pub get
flutter run
```

Requires a Firebase project with Email/Password auth and Cloud Firestore enabled.

## Author

Sarah Gasaro — African Leadership University, Kigali
