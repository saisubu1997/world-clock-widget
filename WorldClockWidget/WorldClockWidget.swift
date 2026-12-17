import AppIntents
import SwiftUI
import WidgetKit

enum PlaceChoice: String, AppEnum, CaseIterable {
    case california
    case hyderabad
    case newYork
    case london
    case dubai
    case tokyo
    case singapore
    case sydney

    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Place"

    static var caseDisplayRepresentations: [PlaceChoice: DisplayRepresentation] = [
        .california: "California, USA",
        .hyderabad: "Hyderabad, India",
        .newYork: "New York, USA",
        .london: "London, United Kingdom",
        .dubai: "Dubai, UAE",
        .tokyo: "Tokyo, Japan",
        .singapore: "Singapore",
        .sydney: "Sydney, Australia"
    ]

    var place: Place {
        switch self {
        case .california: return .california
        case .hyderabad: return Place(label: "Hyderabad, India", timeZoneID: "Asia/Kolkata")
        case .newYork: return Place(label: "New York, USA", timeZoneID: "America/New_York")
        case .london: return Place(label: "London, United Kingdom", timeZoneID: "Europe/London")
        case .dubai: return Place(label: "Dubai, UAE", timeZoneID: "Asia/Dubai")
        case .tokyo: return Place(label: "Tokyo, Japan", timeZoneID: "Asia/Tokyo")
        case .singapore: return Place(label: "Singapore", timeZoneID: "Asia/Singapore")
        case .sydney: return Place(label: "Sydney, Australia", timeZoneID: "Australia/Sydney")
        }
    }
}

struct ConfigurationIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource = "World Clock"
    static var description = IntentDescription("Choose the place to show. California is the default, and daylight saving is handled automatically.")

    @Parameter(title: "Place", default: .california)
    var place: PlaceChoice

    init() {}
}

struct WorldClockEntry: TimelineEntry {
    let date: Date
    let place: Place
}

struct Provider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> WorldClockEntry {
        WorldClockEntry(date: Date(), place: .california)
    }

    func snapshot(for configuration: ConfigurationIntent, in context: Context) async -> WorldClockEntry {
        WorldClockEntry(date: Date(), place: configuration.place.place)
    }

    func timeline(for configuration: ConfigurationIntent, in context: Context) async -> Timeline<WorldClockEntry> {
        let now = Date()
        let calendar = Calendar.current
        let startOfMinute = calendar.date(bySetting: .second, value: 0, of: now) ?? now
        var entries: [WorldClockEntry] = []
        for offset in 0..<120 {
            if let date = calendar.date(byAdding: .minute, value: offset, to: startOfMinute) {
                entries.append(WorldClockEntry(date: date, place: configuration.place.place))
            }
        }
        let refresh = entries.last?.date.addingTimeInterval(60) ?? now.addingTimeInterval(3600)
        return Timeline(entries: entries, policy: .after(refresh))
    }
}

struct WorldClockWidgetEntryView: View {
    var entry: WorldClockEntry
    @Environment(\.widgetFamily) private var family

    private var snapshot: ClockSnapshot {
        ClockSnapshot(place: entry.place, date: entry.date)
    }

    var body: some View {
        let snap = snapshot
        let accent = Color.accent(forHour: snap.hour)

        Group {
            switch family {
            case .systemSmall:
                smallView(snap)
            case .systemLarge:
                largeView(snap, accent: accent)
            default:
                mediumView(snap)
            }
        }
        .foregroundStyle(.white)
        .containerBackground(for: .widget) {
            GlassBackground(accent: accent)
        }
    }

    private func smallView(_ snap: ClockSnapshot) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text(entry.place.shortName)
                    .font(.system(size: 13, weight: .semibold))
                    .lineLimit(1)
                Spacer()
                Text(snap.phase)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.white.opacity(0.62))
            }
            Spacer()
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(snap.timeString)
                    .font(.system(size: 38, weight: .semibold))
                    .monospacedDigit()
                Text(snap.ampm)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.75))
            }
            Text("\(snap.shortDateString) · \(snap.abbreviation)")
                .font(.system(size: 12))
                .foregroundStyle(.white.opacity(0.58))
                .padding(.top, 3)
            dstPill(snap)
                .padding(.top, 9)
        }
    }

    private func mediumView(_ snap: ClockSnapshot) -> some View {
        HStack(alignment: .center, spacing: 16) {
            VStack(alignment: .leading, spacing: 0) {
                Text(entry.place.label)
                    .font(.system(size: 15, weight: .semibold))
                    .lineLimit(1)
                Text(snap.dateString)
                    .font(.system(size: 12))
                    .foregroundStyle(.white.opacity(0.58))
                    .lineLimit(1)
                    .padding(.top, 3)
                HStack(alignment: .firstTextBaseline, spacing: 7) {
                    Text(snap.timeString)
                        .font(.system(size: 46, weight: .semibold))
                        .monospacedDigit()
                    Text(snap.ampm)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.75))
                }
                .padding(.top, 6)
                HStack(spacing: 8) {
                    dstPill(snap)
                    Text("\(snap.differenceString) \(snap.differenceDetail)")
                        .font(.system(size: 11.5, weight: .medium))
                        .foregroundStyle(.white.opacity(0.62))
                        .lineLimit(1)
                }
                .padding(.top, 8)
            }
            Spacer()
            AnalogClockView(snapshot: snap, size: 96)
        }
    }

    private func largeView(_ snap: ClockSnapshot, accent: Color) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("World Clock")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.62))
                Spacer()
                Text(snap.phase)
                    .font(.system(size: 12, weight: .medium))
                    .padding(.horizontal, 11)
                    .padding(.vertical, 6)
                    .glassPanel(cornerRadius: 999)
            }
            HStack(alignment: .bottom, spacing: 14) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(entry.place.label)
                        .font(.system(size: 20, weight: .semibold))
                        .lineLimit(1)
                    Text(snap.dateString)
                        .font(.system(size: 12.5))
                        .foregroundStyle(.white.opacity(0.58))
                        .padding(.top, 4)
                    HStack(alignment: .firstTextBaseline, spacing: 8) {
                        Text(snap.timeString)
                            .font(.system(size: 58, weight: .semibold))
                            .monospacedDigit()
                        Text(snap.ampm)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.78))
                    }
                    .padding(.top, 6)
                }
                Spacer()
                AnalogClockView(snapshot: snap, size: 92)
            }
            .padding(.top, 18)

            DayArcView(progress: snap.dayProgress, accent: accent)
                .padding(14)
                .glassPanel(cornerRadius: 22)
                .padding(.top, 16)

            HStack(spacing: 10) {
                miniTile(label: "Difference", value: snap.differenceString, detail: snap.differenceDetail)
                miniTile(label: "Time Zone",
                         value: "\(snap.abbreviation) · \(snap.offsetString)",
                         detail: entry.place.timeZoneID.replacingOccurrences(of: "_", with: " "))
            }
            .padding(.top, 10)

            DSTRow(snapshot: snap)
                .padding(14)
                .glassPanel()
                .padding(.top, 10)

            Spacer(minLength: 0)
        }
    }

    private func dstPill(_ snap: ClockSnapshot) -> some View {
        HStack(spacing: 6) {
            Circle()
                .fill(snap.isDST ? Color.green : Color.orange)
                .frame(width: 7, height: 7)
            Text(snap.observesDST ? (snap.isDST ? "DST on" : "DST off") : "No DST")
                .font(.system(size: 11.5, weight: .semibold))
        }
        .padding(.horizontal, 9)
        .padding(.vertical, 5)
        .glassPanel(cornerRadius: 999)
    }

    private func miniTile(label: String, value: String, detail: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(label.uppercased())
                .font(.system(size: 10.5, weight: .semibold))
                .tracking(0.6)
                .foregroundStyle(.white.opacity(0.45))
            Text(value)
                .font(.system(size: 17, weight: .semibold))
                .lineLimit(1)
                .padding(.top, 4)
            Text(detail)
                .font(.system(size: 11.5))
                .foregroundStyle(.white.opacity(0.52))
                .lineLimit(1)
                .padding(.top, 2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(13)
        .glassPanel(cornerRadius: 20)
    }
}

@main
struct WorldClockWidget: Widget {
    let kind: String = "WorldClockWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: ConfigurationIntent.self, provider: Provider()) { entry in
            WorldClockWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("World Clock")
        .description("California by default, in AM/PM, with daylight saving handled automatically.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}
