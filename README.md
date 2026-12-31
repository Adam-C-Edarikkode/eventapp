# Eventra

## Problem Statement
Students often miss campus club activities because event announcements are scattered across different channels. Eventra centralizes upcoming and past campus events in one place with easy filtering, bookmarking, and event creation.

## Features
- Browse upcoming and past campus events with search, club, and date filters
- Bookmark/save events and view them in a dedicated Saved Events screen (persisted locally via `SharedPreferences`)
- Create new events using an Admin-only form with date & time pickers (persisted locally via `SharedPreferences`)

## Screenshots
<!-- Add 2-3 screenshots of your app here -->

## Demo Video
<!-- Add Google Drive link here (set to "Anyone with the link can view") -->

## How to Run
1. `flutter pub get`
2. `flutter run` (or `flutter run -d chrome`)

## Known Limitations
- Events are stored locally on the device using `SharedPreferences` rather than a remote backend/database
- No user authentication or role-based access control for the Admin-only event creation form
- Pre-existing `test/widget_test.dart` references `MyApp` instead of `CampusEventApp`
