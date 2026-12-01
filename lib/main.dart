import 'package:flutter/material.dart';

// ============================================================================
// In-Class Activity 03: Cyber-Tactile Control Studio
// Student: Preston Paris (MAD, MW section)
// Persona: "Zen Control Studio", a calm wellness control deck (Breathe,
// Meditate, Journal, Sleep, plus a long-press Recharge button).
//
// Comment tags used below so each customization is easy to find:
//   // M1: Milestone 1 persona customization (icons, labels, colors, text)
//   // M2: Milestone 2 interactive feedback at the 80% power threshold
//   // EC: Optional extra credit (5th control with a long-press gesture)
// ============================================================================

// ============================================================================
// 1. MAIN ENTRY POINT
// ============================================================================
// Summary: Every Flutter app starts here. runApp() takes your root widget and
// attaches it to the screen, kicking off the framework's build-and-render pipeline.
// Reference: https://api.flutter.dev/flutter/widgets/runApp.html
void main() {
  runApp(const TactileDeckApp());
}

// ============================================================================
// 2. ROOT APPLICATION WIDGET (Manages Global Theme State)
// ============================================================================
// Summary: A StatefulWidget that owns the single source of truth for light/dark
// mode. MaterialApp reads isDarkMode to pick a theme, and onToggleTheme lets the
// child screen flip it via a callback.
// Reference: https://docs.flutter.dev/cookbook/design/themes
class TactileDeckApp extends StatefulWidget {
  const TactileDeckApp({super.key});

  @override
  State<TactileDeckApp> createState() => _TactileDeckAppState();
}

class _TactileDeckAppState extends State<TactileDeckApp> {
  // Global theme toggle variable (carried over from Activity 02!)
  bool isDarkMode = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // M1: app title renamed to match the Zen persona
      title: 'Zen Control Studio',
      debugShowCheckedModeBanner: false,
      // Apply Material 3 Dark or Light theme based on state
      theme: isDarkMode
          ? ThemeData.dark(useMaterial3: true)
          : ThemeData.light(useMaterial3: true),
      home: ControlDeckScreen(
        isDark: isDarkMode,
        // Callback function to toggle theme mode from child widget
        onToggleTheme: () => setState(() => isDarkMode = !isDarkMode),
      ),
    );
  }
}

// ============================================================================
// 3. MAIN DASHBOARD SCREEN (Stateful Controller)
// ============================================================================
// Summary: The screen users actually see. Its State object holds totalTaps,
// powerLevel, and systemStatus, and rebuilds the metrics card, status banner,
// buttons, and slider every time setState() runs.
// Reference: https://api.flutter.dev/flutter/material/Scaffold-class.html
class ControlDeckScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const ControlDeckScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<ControlDeckScreen> createState() => _ControlDeckScreenState();
}

class _ControlDeckScreenState extends State<ControlDeckScreen> {
  // --- Mutable State Variables (Day 3 Core Concept!) ---
  int totalTaps = 0; // Increments on every button press
  double powerLevel = 65.0; // Controlled by the interactive slider
  String systemStatus = "CALM"; // M1: starting status fits the Zen persona

  // M2: the power level above which the deck counts as "overstimulated"
  static const double overloadThreshold = 80;

  // Helper method to update dashboard state upon button press
  void _triggerAction(String actionName) {
    setState(() {
      totalTaps++;
      systemStatus = "$actionName ACTIVATED";
    });
  }

  // EC: long-pressing RECHARGE does a "deep recharge": it brings calm energy
  // back to a balanced 50%, which also clears the M2 overload warning.
  // It still counts as a tap.
  void _deepRecharge() {
    setState(() {
      totalTaps++;
      powerLevel = 50;
      systemStatus = "DEEP RECHARGE: BALANCE RESTORED";
    });
  }

  @override
  Widget build(BuildContext context) {
    // M2: true whenever the slider is past the 80% threshold
    final bool isOverload = powerLevel > overloadThreshold;

    // M2: the background shifts to a warm warning tint while overloaded, and
    // goes back to the normal calm color once the slider drops to 80% or below.
    final screenBg = isOverload
        ? (widget.isDark ? const Color(0xFF3A1712) : const Color(0xFFFBE6DF))
        : (widget.isDark ? const Color(0xFF1E1F29) : const Color(0xFFE0E5EC));
    final cardBg = widget.isDark ? const Color(0xFF282A36) : Colors.white;

    // M2: accent used by the energy number, slider, and progress bar.
    // Calm teal normally, warning red when overloaded.
    final Color energyColor = isOverload ? Colors.redAccent : Colors.tealAccent.shade700;

    // M2: TweenAnimationBuilder fades the background between the calm and
    // warning colors over 400ms instead of snapping instantly.
    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: screenBg),
      duration: const Duration(milliseconds: 400),
      builder: (context, animatedBg, child) => Scaffold(
        backgroundColor: animatedBg,
        appBar: AppBar(
          // M1: AppBar title renamed for the Zen persona
          title: const Text(
            "ZEN CONTROL STUDIO",
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 18),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            // Theme Toggle Button in the AppBar
            IconButton(
              icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
              tooltip: 'Toggle Theme',
              onPressed: widget.onToggleTheme,
            ),
          ],
        ),
        body: child,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // --- TOP STATUS METRICS CARD ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: widget.isDark ? 0.3 : 0.08),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Total Taps Counter (M1: relabeled as mindful moments)
                  Column(
                    children: [
                      const Text("MINDFUL TAPS",
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
                      const SizedBox(height: 4),
                      Text("$totalTaps", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  // Vertical Divider Line
                  Container(width: 1, height: 40, color: Colors.grey.withValues(alpha: 0.3)),
                  // Energy / Power Level Indicator (M1: relabeled, M2: color shifts)
                  Column(
                    children: [
                      const Text("CALM ENERGY",
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
                      const SizedBox(height: 4),
                      Text("${powerLevel.toInt()}%",
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: energyColor)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Live System Status Banner
            Text(
              "STATUS: $systemStatus",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'monospace',
                fontWeight: FontWeight.w600,
                color: widget.isDark ? Colors.tealAccent : Colors.teal.shade700,
              ),
            ),
            // M2: extra warning line that only appears above 80%
            if (isOverload) ...[
              const SizedBox(height: 6),
              const Text(
                "⚠ OVERSTIMULATED: slow down and breathe",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent),
              ),
            ],
            const SizedBox(height: 28),

            // --- GRID OF TACTILE 3D BUTTONS ---
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                // M1: BREATHE uses the air icon and a fresh teal accent
                TactileButton(
                  icon: Icons.air,
                  label: "BREATHE",
                  accentColor: Colors.tealAccent,
                  isDark: widget.isDark,
                  onPressed: () => _triggerAction("BOX BREATHING"),
                ),
                // M1: MEDITATE uses the seated-person icon and a deep indigo accent
                TactileButton(
                  icon: Icons.self_improvement,
                  label: "MEDITATE",
                  accentColor: Colors.indigoAccent,
                  isDark: widget.isDark,
                  onPressed: () => _triggerAction("MEDITATION"),
                ),
                // M1: JOURNAL uses the notes icon and a warm amber accent
                TactileButton(
                  icon: Icons.edit_note,
                  label: "JOURNAL",
                  accentColor: Colors.amberAccent,
                  isDark: widget.isDark,
                  onPressed: () => _triggerAction("JOURNAL ENTRY"),
                ),
                // M1: SLEEP uses the moon icon and a soft purple accent
                TactileButton(
                  icon: Icons.bedtime,
                  label: "SLEEP",
                  accentColor: Colors.purpleAccent,
                  isDark: widget.isDark,
                  onPressed: () => _triggerAction("SLEEP MODE"),
                ),
                // EC: 5th control. A normal tap logs a quick recharge, and
                // holding it (onLongPress) triggers the full deep recharge.
                TactileButton(
                  icon: Icons.battery_charging_full,
                  label: "RECHARGE",
                  accentColor: Colors.lightGreenAccent,
                  isDark: widget.isDark,
                  onPressed: () => _triggerAction("QUICK RECHARGE"),
                  onLongPress: _deepRecharge,
                ),
              ],
            ),
            const SizedBox(height: 8),
            // EC: small hint so users know RECHARGE has a hold gesture
            Text("Hold RECHARGE to restore balance",
                style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
            const SizedBox(height: 28),

            // --- INTERACTIVE CALIBRATION SLIDER ---
            Text(
              "Calm Energy Calibration: ${powerLevel.toInt()}%",
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            Slider(
              value: powerLevel,
              min: 0,
              max: 100,
              activeColor: energyColor, // M2: slider turns red past 80%
              inactiveColor: Colors.grey.withValues(alpha: 0.3),
              // setState updates powerLevel immediately during slider drag
              onChanged: (newVal) => setState(() => powerLevel = newVal),
            ),
            // M2: progress bar that mirrors the energy level and turns red
            // once it crosses the 80% threshold
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: powerLevel / 100,
                  minHeight: 10,
                  color: energyColor,
                  backgroundColor: Colors.grey.withValues(alpha: 0.25),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// 4. REUSABLE TACTILE 3D BUTTON WIDGET
// ============================================================================
// Summary: A self-contained StatefulWidget that tracks its own isPressed flag
// and uses GestureDetector + two opposing BoxShadows to fake a physical
// push-button depress-and-release effect, with no external packages required.
// Reference: https://api.flutter.dev/flutter/widgets/GestureDetector-class.html
class TactileButton extends StatefulWidget {
  final IconData icon; // Icon to display in center
  final String label; // Button title text
  final Color accentColor; // Active glow color
  final bool isDark; // Light or Dark theme mode
  final VoidCallback onPressed; // Action callback triggered on tap
  // EC: optional hold action. Only the RECHARGE button passes one.
  final VoidCallback? onLongPress;

  const TactileButton({
    super.key,
    required this.icon,
    required this.label,
    required this.accentColor,
    required this.isDark,
    required this.onPressed,
    this.onLongPress,
  });

  @override
  State<TactileButton> createState() => _TactileButtonState();
}

class _TactileButtonState extends State<TactileButton> {
  // Local boolean state tracking whether button is currently being held down
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    // Determine dynamic background and shadow colors
    final baseColor = widget.isDark ? const Color(0xFF222430) : const Color(0xFFE0E5EC);
    final darkShadow = widget.isDark ? Colors.black87 : const Color(0xFFA3B1C6);
    final lightShadow = widget.isDark ? const Color(0xFF2F3244) : Colors.white;

    return GestureDetector(
      // 1. User touches button -> depress button
      onTapDown: (_) => setState(() => isPressed = true),
      // 2. User releases button -> restore position and fire callback
      onTapUp: (_) {
        setState(() => isPressed = false);
        widget.onPressed();
      },
      // 3. User cancels touch -> restore position safely
      onTapCancel: () => setState(() => isPressed = false),
      // EC: when a hold wins over a tap, Flutter cancels the tap (onTapCancel
      // pops the button back up) and fires this instead of onPressed.
      onLongPress: widget.onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100), // Smooth 100ms spring transition
        width: 140,
        height: 140,
        decoration: BoxDecoration(
          color: baseColor,
          borderRadius: BorderRadius.circular(24),
          // Dual opposing BoxShadows create the 3D Neomorphic depth effect
          boxShadow: isPressed
              ? [
                  // Pressed (Sunken) Shadow Offsets
                  BoxShadow(color: darkShadow.withValues(alpha: 0.5), offset: const Offset(2, 2), blurRadius: 4),
                  BoxShadow(color: lightShadow.withValues(alpha: 0.5), offset: const Offset(-2, -2), blurRadius: 4),
                ]
              : [
                  // Unpressed (Elevated) Shadow Offsets
                  BoxShadow(color: darkShadow.withValues(alpha: 0.7), offset: const Offset(8, 8), blurRadius: 16),
                  BoxShadow(color: lightShadow.withValues(alpha: 0.9), offset: const Offset(-8, -8), blurRadius: 16),
                ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Dynamic Icon that changes size and glows on press
            Icon(
              widget.icon,
              size: isPressed ? 40 : 46,
              color: isPressed ? widget.accentColor : (widget.isDark ? Colors.white70 : Colors.black87),
            ),
            const SizedBox(height: 8),
            // Button Label
            Text(
              widget.label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                letterSpacing: 1.1,
                color: isPressed ? widget.accentColor : (widget.isDark ? Colors.white54 : Colors.black54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
