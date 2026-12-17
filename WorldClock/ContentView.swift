import SwiftUI

struct ContentView: View {
    @State private var place: Place
    @State private var query: String
    @State private var now = Date()
    @FocusState private var searchFocused: Bool

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    private let quickPlaces: [Place] = [
        .california,
        Place(label: "Hyderabad, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "New York, USA", timeZoneID: "America/New_York"),
        Place(label: "London, United Kingdom", timeZoneID: "Europe/London"),
        Place(label: "Dubai, UAE", timeZoneID: "Asia/Dubai"),
        Place(label: "Tokyo, Japan", timeZoneID: "Asia/Tokyo")
    ]

    init() {
        let defaults = UserDefaults.standard
        if let label = defaults.string(forKey: "placeLabel"),
           let tz = defaults.string(forKey: "placeTimeZone") {
            let saved = Place(label: label, timeZoneID: tz)
            _place = State(initialValue: saved)
            _query = State(initialValue: saved.label)
        } else {
            _place = State(initialValue: .california)
            _query = State(initialValue: Place.california.label)
        }
    }

    private var snapshot: ClockSnapshot { ClockSnapshot(place: place, date: now) }
    private var suggestions: [Place] {
        query == place.label ? [] : Place.search(query)
    }

    var body: some View {
        let snap = snapshot
        let accent = Color.accent(forHour: snap.hour)

        ZStack {
            GlassBackground(accent: accent)
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                header(snap)
                searchBar
                if !suggestions.isEmpty {
                    suggestionList
                }
                mainClock(snap)
                DayArcView(progress: snap.dayProgress, accent: accent)
                    .padding(16)
                    .glassPanel(cornerRadius: 24)
                    .padding(.top, 24)
                tiles(snap)
                DSTRow(snapshot: snap)
                    .padding(16)
                    .glassPanel()
                    .padding(.top, 10)
                quickChips
                Text("California is your default. Type any city, state, or country to switch. Daylight saving is handled automatically.")
                    .font(.system(size: 12.5))
                    .foregroundStyle(.white.opacity(0.48))
                    .padding(.top, 12)
                Spacer(minLength: 0)
            }
            .padding(28)
        }
        .foregroundStyle(.white)
        .preferredColorScheme(.dark)
        .frame(width: 560, height: 760)
        .onReceive(timer) { now = $0 }
    }

    private func header(_ snap: ClockSnapshot) -> some View {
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
    }

    private var searchBar: some View {
        HStack(spacing: 9) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.white.opacity(0.55))
            TextField("City, state, or country…", text: $query)
                .textFieldStyle(.plain)
                .font(.system(size: 15))
                .focused($searchFocused)
                .onSubmit { submit() }
            Button("Show") { submit() }
                .buttonStyle(.plain)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.black.opacity(0.88))
                .padding(.horizontal, 16)
                .padding(.vertical, 9)
                .background(Capsule().fill(.white))
        }
        .padding(.leading, 17)
        .padding(5)
        .glassPanel(cornerRadius: 999)
        .padding(.top, 20)
    }

    private var suggestionList: some View {
        VStack(spacing: 0) {
            ForEach(suggestions) { suggestion in
                Button {
                    select(suggestion)
                } label: {
                    HStack {
                        Text(suggestion.label)
                            .font(.system(size: 14, weight: .medium))
                        Spacer()
                        Text(suggestion.timeZoneID.replacingOccurrences(of: "_", with: " "))
                            .font(.system(size: 12))
                            .foregroundStyle(.white.opacity(0.48))
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 11)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 6)
        .glassPanel(cornerRadius: 22)
        .padding(.top, 9)
    }

    private func mainClock(_ snap: ClockSnapshot) -> some View {
        HStack(alignment: .bottom, spacing: 16) {
            VStack(alignment: .leading, spacing: 0) {
                Text(place.label)
                    .font(.system(size: 23, weight: .semibold))
                Text(snap.dateString)
                    .font(.system(size: 13))
                    .foregroundStyle(.white.opacity(0.58))
                    .padding(.top, 5)
                HStack(alignment: .top, spacing: 12) {
                    Text(snap.timeString)
                        .font(.system(size: 80, weight: .semibold))
                        .monospacedDigit()
                        .shadow(color: .black.opacity(0.45), radius: 18, y: 10)
                    VStack(alignment: .leading, spacing: 10) {
                        Text(snap.ampm)
                            .font(.system(size: 15, weight: .semibold))
                            .padding(.horizontal, 11)
                            .padding(.vertical, 7)
                            .glassPanel(cornerRadius: 999)
                        Text(String(format: "%02d sec · %@", snap.second, snap.abbreviation))
                            .font(.system(size: 13))
                            .monospacedDigit()
                            .foregroundStyle(.white.opacity(0.62))
                    }
                    .padding(.top, 14)
                }
                .padding(.top, 12)
            }
            Spacer()
            AnalogClockView(snapshot: snap, size: 108)
        }
        .padding(.top, 32)
    }

    private func tiles(_ snap: ClockSnapshot) -> some View {
        HStack(spacing: 10) {
            tile(label: "Difference", value: snap.differenceString, detail: snap.differenceDetail)
            tile(label: "Time Zone",
                 value: "\(snap.abbreviation) · \(snap.offsetString)",
                 detail: place.timeZoneID.replacingOccurrences(of: "_", with: " "))
        }
        .padding(.top, 10)
    }

    private func tile(label: String, value: String, detail: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(label.uppercased())
                .font(.system(size: 11, weight: .semibold))
                .tracking(0.7)
                .foregroundStyle(.white.opacity(0.45))
            Text(value)
                .font(.system(size: 20, weight: .semibold))
                .lineLimit(1)
                .padding(.top, 5)
            Text(detail)
                .font(.system(size: 12))
                .foregroundStyle(.white.opacity(0.52))
                .lineLimit(1)
                .padding(.top, 2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .glassPanel()
    }

    private var quickChips: some View {
        HStack(spacing: 8) {
            ForEach(quickPlaces) { quick in
                Button(quick.shortName) { select(quick) }
                    .buttonStyle(.plain)
                    .font(.system(size: 13, weight: .medium))
                    .padding(.horizontal, 13)
                    .padding(.vertical, 7)
                    .glassPanel(cornerRadius: 999)
            }
        }
        .padding(.top, 16)
    }

    private func submit() {
        if let first = Place.search(query).first {
            select(first)
        }
    }

    private func select(_ newPlace: Place) {
        place = newPlace
        query = newPlace.label
        searchFocused = false
        UserDefaults.standard.set(newPlace.label, forKey: "placeLabel")
        UserDefaults.standard.set(newPlace.timeZoneID, forKey: "placeTimeZone")
    }
}
