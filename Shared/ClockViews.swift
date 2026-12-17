import SwiftUI

extension Color {
    static func accent(forHour hour: Int) -> Color {
        switch hour {
        case 0..<5: return Color(red: 0.55, green: 0.49, blue: 1.0)
        case 5..<8: return Color(red: 0.98, green: 0.60, blue: 0.54)
        case 8..<12: return Color(red: 0.40, green: 0.91, blue: 0.98)
        case 12..<17: return Color(red: 0.36, green: 0.78, blue: 1.0)
        case 17..<20: return Color(red: 1.0, green: 0.70, blue: 0.36)
        default: return Color(red: 0.69, green: 0.55, blue: 1.0)
        }
    }
}

/// Dark liquid-glass backdrop: deep gradient with soft aurora glows.
struct GlassBackground: View {
    var accent: Color

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.09, blue: 0.15),
                    Color(red: 0.04, green: 0.05, blue: 0.09),
                    Color(red: 0.03, green: 0.04, blue: 0.06)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Circle()
                .fill(accent.opacity(0.34))
                .frame(width: 280, height: 280)
                .blur(radius: 70)
                .offset(x: 150, y: -170)
            Circle()
                .fill(Color(red: 0.49, green: 0.36, blue: 1.0).opacity(0.26))
                .frame(width: 240, height: 240)
                .blur(radius: 70)
                .offset(x: -160, y: 190)
        }
    }
}

/// Frosted glass panel with a bright top edge, like macOS liquid glass.
struct GlassPanel: ViewModifier {
    var cornerRadius: CGFloat = 22

    func body(content: Content) -> some View {
        content
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay {
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [.white.opacity(0.12), .white.opacity(0.03)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .strokeBorder(
                                LinearGradient(
                                    colors: [.white.opacity(0.45), .white.opacity(0.10), .white.opacity(0.22)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    }
                    .shadow(color: .black.opacity(0.28), radius: 18, y: 10)
            }
    }
}

extension View {
    func glassPanel(cornerRadius: CGFloat = 22) -> some View {
        modifier(GlassPanel(cornerRadius: cornerRadius))
    }
}

struct AnalogClockView: View {
    var snapshot: ClockSnapshot
    var size: CGFloat = 108

    var body: some View {
        let accent = Color.accent(forHour: snapshot.hour)
        ZStack {
            Circle()
                .fill(.ultraThinMaterial)
                .overlay {
                    Circle().fill(
                        RadialGradient(
                            colors: [.white.opacity(0.20), .white.opacity(0.03)],
                            center: UnitPoint(x: 0.32, y: 0.26),
                            startRadius: 4,
                            endRadius: size * 0.75
                        )
                    )
                }
                .overlay { Circle().strokeBorder(.white.opacity(0.24), lineWidth: 1) }
                .shadow(color: .black.opacity(0.35), radius: 16, y: 10)

            ForEach(0..<12, id: \.self) { tick in
                Capsule()
                    .fill(.white.opacity(tick % 3 == 0 ? 0.85 : 0.5))
                    .frame(width: 2, height: tick % 3 == 0 ? 10 : 7)
                    .offset(y: -(size / 2 - 10))
                    .rotationEffect(.degrees(Double(tick) * 30))
            }

            hand(length: size * 0.26, width: 5, color: .white,
                 angle: (Double(snapshot.hour % 12) + Double(snapshot.minute) / 60) * 30)
            hand(length: size * 0.38, width: 3.5, color: .white.opacity(0.92),
                 angle: (Double(snapshot.minute) + Double(snapshot.second) / 60) * 6)
            hand(length: size * 0.42, width: 1.6, color: accent,
                 angle: Double(snapshot.second) * 6)

            Circle()
                .fill(.white)
                .frame(width: 9, height: 9)
                .shadow(color: .black.opacity(0.4), radius: 3, y: 2)
        }
        .frame(width: size, height: size)
    }

    private func hand(length: CGFloat, width: CGFloat, color: Color, angle: Double) -> some View {
        Capsule()
            .fill(color)
            .frame(width: width, height: length)
            .offset(y: -length / 2)
            .rotationEffect(.degrees(angle))
            .shadow(color: .black.opacity(0.35), radius: 3, y: 2)
    }
}

private struct ArcShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let radius = min(rect.width / 2, rect.height)
        path.addArc(
            center: CGPoint(x: rect.width / 2, y: rect.height),
            radius: radius,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )
        return path
    }
}

/// Dotted arc showing where the place is in its day, midnight to midnight.
struct DayArcView: View {
    var progress: Double
    var accent: Color

    var body: some View {
        VStack(spacing: 2) {
            GeometryReader { geo in
                let radius = min(geo.size.width / 2, geo.size.height)
                let angle = Double.pi * progress
                let x = geo.size.width / 2 - radius * CGFloat(cos(angle))
                let y = geo.size.height - radius * CGFloat(sin(angle))
                ZStack {
                    ArcShape()
                        .stroke(
                            LinearGradient(
                                colors: [.white.opacity(0.18), .white.opacity(0.65), .white.opacity(0.18)],
                                startPoint: .leading,
                                endPoint: .trailing
                            ),
                            style: StrokeStyle(lineWidth: 1.6, lineCap: .round, dash: [2.5, 4])
                        )
                    Circle()
                        .fill(accent.opacity(0.35))
                        .frame(width: 18, height: 18)
                        .blur(radius: 4)
                        .position(x: x, y: y)
                    Circle()
                        .fill(.white)
                        .frame(width: 8, height: 8)
                        .position(x: x, y: y)
                }
            }
            .frame(height: 50)

            HStack {
                Text("12 AM")
                Spacer()
                Text("6 AM")
                Spacer()
                Text("12 PM")
                Spacer()
                Text("6 PM")
                Spacer()
                Text("12 AM")
            }
            .font(.system(size: 11, weight: .medium))
            .foregroundStyle(.white.opacity(0.45))
        }
    }
}

struct DSTRow: View {
    var snapshot: ClockSnapshot
    var compact: Bool = false

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(snapshot.isDST ? Color.green : Color.orange)
                .frame(width: 10, height: 10)
                .shadow(color: (snapshot.isDST ? Color.green : Color.orange).opacity(0.7), radius: 6)
            VStack(alignment: .leading, spacing: 2) {
                Text(snapshot.dstTitle)
                    .font(.system(size: 14, weight: .semibold))
                if !compact {
                    Text(snapshot.dstDetail)
                        .font(.system(size: 12.5))
                        .foregroundStyle(.white.opacity(0.56))
                }
            }
            Spacer()
            Text("Auto")
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(.black.opacity(0.85))
                .padding(.horizontal, 9)
                .padding(.vertical, 5)
                .background(Capsule().fill(.white))
        }
    }
}
