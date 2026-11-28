# Flutter frontend

The app loads employee records from the Laravel API using Dio. Employee service
years are calculated from the joining-date anniversary, and only active
employees with more than five completed years are highlighted in green.

## Run

From this directory:

```shell
flutter pub get
flutter run
```

By default, the API URL is `http://10.0.2.2:8000/api` on Android emulators and
`http://localhost:8000/api` on web, desktop, and iOS simulators. Override it
when running the app with:

```shell
flutter run --dart-define=API_BASE_URL=http://<host>:8000/api
```

Use the development machine's LAN address for a physical device. Android debug
builds permit HTTP for local development; release builds should use an HTTPS
API URL.

## Verify

```shell
flutter analyze
flutter test
```
