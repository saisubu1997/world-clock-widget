# World Clock — native Mac app + desktop widget

A native SwiftUI Mac app with a WidgetKit desktop widget.

- California (America/Los_Angeles) by default
- Live time in AM/PM, with seconds in the app
- Type any city, state, or country in the app to switch places
- Daylight saving handled automatically (PST/PDT), with the next clock-change date
- Elegant dark liquid-glass UI in natural Mac (SF Pro / system) fonts
- Widget sizes: small, medium, and large. Right-click the widget → Edit Widget to change its place.

## Install

1. Install **Xcode** from the Mac App Store (it is not on this Mac yet).
2. Unzip `WorldClock-Native-Mac.zip` and open `WorldClock/WorldClock.xcodeproj` in Xcode.
3. Select the **WorldClock** target → **Signing & Capabilities** → choose your personal team.
   Do the same for the **WorldClockWidget** target.
4. Press **Run** (▶) once so macOS registers the app and its widget.
5. Right-click your desktop → **Edit Widgets** → search **World Clock** → drag it onto your desktop.

That is the native widget: it lives on the desktop like Apple's own widgets.

## Notes

- Bundle IDs are `com.sai.worldclock` and `com.sai.worldclock.widget`. If Xcode says one is taken, change both (keep the widget ID as the app ID plus `.widget`).
- Requires macOS 14 or later.
