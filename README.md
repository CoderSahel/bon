# Bon Rewards

A rewards screen for Android and iOS, built with Flutter. It is a design demo with made-up data: use a $10 reward at one of five example shops, and swipe through sample credit card bills.

**Project website:** https://codersahel.github.io/bon/

## What it does

- Shows an unused reward with an animated glow.
- Opens a list of shops. Choosing one uses the reward, and it can only be used once.
- The bell says whether the reward is still waiting.
- Shows three sample bills on swipeable cards.

## Run it

You need [Flutter](https://docs.flutter.dev/get-started/install) and an Android or iOS device, emulator or simulator.

```bash
flutter pub get
flutter run
```

Run the checks with `flutter analyze --no-fatal-infos` and `flutter test`. The analyzer lists notices about Flutter moving its Material widgets to a separate package.

## How it is organized

| Path | Contents |
|---|---|
| `lib/screens/reward_screen.dart` | The screen and the reward's state |
| `lib/widgets` | The bill card and the list of shops |
| `lib/models` | The sample bills and shops |
| `docs` | The project website |

## Limits

- Nothing is real. There is no payment, bank connection or account.
- The shop names are examples. The app has no link to those companies.
- Nothing is saved, so restarting the app gives the reward back.
- Release builds are signed with the debug key. Add your own key before publishing the app.
