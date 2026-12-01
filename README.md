# 🎛️ Cyber-Tactile Control Studio (Flutter)

A sleek, interactive 3D Neomorphic control deck built with Flutter & Dart, demonstrating advanced micro-interactions and state management.

This version is the **Zen Control Studio**, a calm wellness control deck with tactile buttons for breathing, meditation, journaling, and sleep.

## ✨ Features

- **3D Mechanical Wellness Buttons**: BREATHE, MEDITATE, JOURNAL, SLEEP, and RECHARGE buttons that physically sink when pressed. Built using dual opposing `BoxShadow` physics and `GestureDetector`; each one glows in its own accent color (teal, indigo, amber, purple, light green).
- **Live State Management**: Real-time Mindful Taps count, a Calm Energy calibration slider with a matching progress bar, and a live status monitor (e.g. `STATUS: BOX BREATHING ACTIVATED`).
- **Overstimulation Feedback**: When Calm Energy goes above 80%, the background fades to a warm red tint, the energy number, slider, and progress bar turn red, and an "⚠ OVERSTIMULATED: slow down and breathe" warning appears.
- **Long-Press Deep Recharge**: Tap RECHARGE for a quick recharge, or hold it (`onLongPress`) to bring Calm Energy back to a balanced 50% and clear the warning.
- **Adaptive Theme System**: Seamless switching between Dark Cyber Mode and Light Neomorphic Mode.
- **Modular Component Design**: Reusable `TactileButton` custom widget architecture.

## 🛠️ Tech Stack

- **Framework**: Flutter (Material 3)
- **Language**: Dart
- **Key Widgets**: `StatefulWidget`, `GestureDetector`, `AnimatedContainer`, `TweenAnimationBuilder`, `Slider`, `LinearProgressIndicator`, `Wrap`

## 📸 Screenshots

| Unpressed (elevated) | Mid-press (sunken) | Over 80% | Long-press recharge |
|---|---|---|---|
| ![Unpressed](screenshots/01_unpressed.png) | ![Pressed](screenshots/02_pressed.png) | ![Overload](screenshots/03_overload.png) | ![Recharge](screenshots/04_long_press_recharge.png) |

## 🧭 Design Decisions

- **Why a Zen persona:** My final project is a mental-wellness app (Mental Zen), so I built the control deck around the same idea. A wellness app needs calm, satisfying buttons, which makes it a good fit for soft neomorphic shadows that "breathe" in and out when pressed.
- **Button choices:** The four main buttons map to four core wellness habits: Breathe (`Icons.air`, teal for fresh air), Meditate (`Icons.self_improvement`, indigo for focus), Journal (`Icons.edit_note`, amber for warm reflection), and Sleep (`Icons.bedtime`, purple for night). The neutral grey icons only light up in their color while being pressed, so the screen stays calm until you touch it.
- **Why "overstimulated" at 80%:** In this persona, more energy isn't always better. Above 80%, the deck treats you as overstimulated instead of "powered up". Red/orange is the one warning color on an otherwise cool-toned screen, so it stands out right away. The background fades over 400 ms with a `TweenAnimationBuilder` instead of snapping, because a sudden flash would feel jarring in a calming app.
- **Why the long-press recharge goes to 50%:** At first I made the deep recharge fill energy to 100%, but that instantly set off the overstimulated warning, which contradicted the whole idea. Resetting to a balanced 50% gives the user a single "calm down" gesture that clears the warning. A long press also feels slower and more deliberate than a tap, which suits a recharge.

## ▶️ Run It

```bash
flutter pub get
flutter run
```

Integration test (also regenerates the screenshots):

```bash
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/app_test.dart
```
