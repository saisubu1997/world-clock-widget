import Foundation

struct Place: Identifiable, Hashable {
    let label: String
    let timeZoneID: String

    var id: String { label }
    var timeZone: TimeZone { TimeZone(identifier: timeZoneID) ?? .current }
    var shortName: String { label.components(separatedBy: ",").first ?? label }

    static let california = Place(label: "California, USA", timeZoneID: "America/Los_Angeles")

    static let catalog: [Place] = [
        .california,
        Place(label: "Los Angeles, USA", timeZoneID: "America/Los_Angeles"),
        Place(label: "San Francisco, USA", timeZoneID: "America/Los_Angeles"),
        Place(label: "San Diego, USA", timeZoneID: "America/Los_Angeles"),
        Place(label: "Hyderabad, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Bengaluru, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Bangalore, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Mumbai, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Delhi, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Chennai, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Kolkata, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Pune, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Telangana, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Andhra Pradesh, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Karnataka, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Tamil Nadu, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Maharashtra, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Kerala, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Gujarat, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Rajasthan, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "West Bengal, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Uttar Pradesh, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "Goa, India", timeZoneID: "Asia/Kolkata"),
        Place(label: "India", timeZoneID: "Asia/Kolkata"),
        Place(label: "New York, USA", timeZoneID: "America/New_York"),
        Place(label: "Chicago, USA", timeZoneID: "America/Chicago"),
        Place(label: "Houston, USA", timeZoneID: "America/Chicago"),
        Place(label: "Seattle, USA", timeZoneID: "America/Los_Angeles"),
        Place(label: "Austin, USA", timeZoneID: "America/Chicago"),
        Place(label: "Dallas, USA", timeZoneID: "America/Chicago"),
        Place(label: "Miami, USA", timeZoneID: "America/New_York"),
        Place(label: "Boston, USA", timeZoneID: "America/New_York"),
        Place(label: "Denver, USA", timeZoneID: "America/Denver"),
        Place(label: "Phoenix, USA", timeZoneID: "America/Phoenix"),
        Place(label: "Las Vegas, USA", timeZoneID: "America/Los_Angeles"),
        Place(label: "Atlanta, USA", timeZoneID: "America/New_York"),
        Place(label: "Washington, DC, USA", timeZoneID: "America/New_York"),
        Place(label: "Texas, USA", timeZoneID: "America/Chicago"),
        Place(label: "Florida, USA", timeZoneID: "America/New_York"),
        Place(label: "New York State, USA", timeZoneID: "America/New_York"),
        Place(label: "Washington State, USA", timeZoneID: "America/Los_Angeles"),
        Place(label: "Illinois, USA", timeZoneID: "America/Chicago"),
        Place(label: "Arizona, USA", timeZoneID: "America/Phoenix"),
        Place(label: "Colorado, USA", timeZoneID: "America/Denver"),
        Place(label: "Georgia, USA", timeZoneID: "America/New_York"),
        Place(label: "Massachusetts, USA", timeZoneID: "America/New_York"),
        Place(label: "Nevada, USA", timeZoneID: "America/Los_Angeles"),
        Place(label: "Hawaii, USA", timeZoneID: "Pacific/Honolulu"),
        Place(label: "Alaska, USA", timeZoneID: "America/Anchorage"),
        Place(label: "London, United Kingdom", timeZoneID: "Europe/London"),
        Place(label: "United Kingdom", timeZoneID: "Europe/London"),
        Place(label: "England", timeZoneID: "Europe/London"),
        Place(label: "Dublin, Ireland", timeZoneID: "Europe/Dublin"),
        Place(label: "Ireland", timeZoneID: "Europe/Dublin"),
        Place(label: "Paris, France", timeZoneID: "Europe/Paris"),
        Place(label: "France", timeZoneID: "Europe/Paris"),
        Place(label: "Berlin, Germany", timeZoneID: "Europe/Berlin"),
        Place(label: "Germany", timeZoneID: "Europe/Berlin"),
        Place(label: "Madrid, Spain", timeZoneID: "Europe/Madrid"),
        Place(label: "Spain", timeZoneID: "Europe/Madrid"),
        Place(label: "Rome, Italy", timeZoneID: "Europe/Rome"),
        Place(label: "Italy", timeZoneID: "Europe/Rome"),
        Place(label: "Amsterdam, Netherlands", timeZoneID: "Europe/Amsterdam"),
        Place(label: "Netherlands", timeZoneID: "Europe/Amsterdam"),
        Place(label: "Zurich, Switzerland", timeZoneID: "Europe/Zurich"),
        Place(label: "Switzerland", timeZoneID: "Europe/Zurich"),
        Place(label: "Stockholm, Sweden", timeZoneID: "Europe/Stockholm"),
        Place(label: "Sweden", timeZoneID: "Europe/Stockholm"),
        Place(label: "Lisbon, Portugal", timeZoneID: "Europe/Lisbon"),
        Place(label: "Portugal", timeZoneID: "Europe/Lisbon"),
        Place(label: "Athens, Greece", timeZoneID: "Europe/Athens"),
        Place(label: "Greece", timeZoneID: "Europe/Athens"),
        Place(label: "Istanbul, Turkey", timeZoneID: "Europe/Istanbul"),
        Place(label: "Turkey", timeZoneID: "Europe/Istanbul"),
        Place(label: "Moscow, Russia", timeZoneID: "Europe/Moscow"),
        Place(label: "Dubai, UAE", timeZoneID: "Asia/Dubai"),
        Place(label: "UAE", timeZoneID: "Asia/Dubai"),
        Place(label: "United Arab Emirates", timeZoneID: "Asia/Dubai"),
        Place(label: "Doha, Qatar", timeZoneID: "Asia/Qatar"),
        Place(label: "Qatar", timeZoneID: "Asia/Qatar"),
        Place(label: "Riyadh, Saudi Arabia", timeZoneID: "Asia/Riyadh"),
        Place(label: "Saudi Arabia", timeZoneID: "Asia/Riyadh"),
        Place(label: "Tel Aviv, Israel", timeZoneID: "Asia/Jerusalem"),
        Place(label: "Israel", timeZoneID: "Asia/Jerusalem"),
        Place(label: "Cairo, Egypt", timeZoneID: "Africa/Cairo"),
        Place(label: "Egypt", timeZoneID: "Africa/Cairo"),
        Place(label: "Johannesburg, South Africa", timeZoneID: "Africa/Johannesburg"),
        Place(label: "South Africa", timeZoneID: "Africa/Johannesburg"),
        Place(label: "Lagos, Nigeria", timeZoneID: "Africa/Lagos"),
        Place(label: "Nigeria", timeZoneID: "Africa/Lagos"),
        Place(label: "Nairobi, Kenya", timeZoneID: "Africa/Nairobi"),
        Place(label: "Kenya", timeZoneID: "Africa/Nairobi"),
        Place(label: "Singapore", timeZoneID: "Asia/Singapore"),
        Place(label: "Tokyo, Japan", timeZoneID: "Asia/Tokyo"),
        Place(label: "Japan", timeZoneID: "Asia/Tokyo"),
        Place(label: "Seoul, South Korea", timeZoneID: "Asia/Seoul"),
        Place(label: "South Korea", timeZoneID: "Asia/Seoul"),
        Place(label: "Beijing, China", timeZoneID: "Asia/Shanghai"),
        Place(label: "Shanghai, China", timeZoneID: "Asia/Shanghai"),
        Place(label: "China", timeZoneID: "Asia/Shanghai"),
        Place(label: "Hong Kong", timeZoneID: "Asia/Hong_Kong"),
        Place(label: "Taipei, Taiwan", timeZoneID: "Asia/Taipei"),
        Place(label: "Taiwan", timeZoneID: "Asia/Taipei"),
        Place(label: "Bangkok, Thailand", timeZoneID: "Asia/Bangkok"),
        Place(label: "Thailand", timeZoneID: "Asia/Bangkok"),
        Place(label: "Kuala Lumpur, Malaysia", timeZoneID: "Asia/Kuala_Lumpur"),
        Place(label: "Malaysia", timeZoneID: "Asia/Kuala_Lumpur"),
        Place(label: "Jakarta, Indonesia", timeZoneID: "Asia/Jakarta"),
        Place(label: "Indonesia (Jakarta)", timeZoneID: "Asia/Jakarta"),
        Place(label: "Manila, Philippines", timeZoneID: "Asia/Manila"),
        Place(label: "Philippines", timeZoneID: "Asia/Manila"),
        Place(label: "Hanoi, Vietnam", timeZoneID: "Asia/Ho_Chi_Minh"),
        Place(label: "Vietnam", timeZoneID: "Asia/Ho_Chi_Minh"),
        Place(label: "Karachi, Pakistan", timeZoneID: "Asia/Karachi"),
        Place(label: "Pakistan", timeZoneID: "Asia/Karachi"),
        Place(label: "Dhaka, Bangladesh", timeZoneID: "Asia/Dhaka"),
        Place(label: "Bangladesh", timeZoneID: "Asia/Dhaka"),
        Place(label: "Colombo, Sri Lanka", timeZoneID: "Asia/Colombo"),
        Place(label: "Sri Lanka", timeZoneID: "Asia/Colombo"),
        Place(label: "Kathmandu, Nepal", timeZoneID: "Asia/Kathmandu"),
        Place(label: "Nepal", timeZoneID: "Asia/Kathmandu"),
        Place(label: "Sydney, Australia", timeZoneID: "Australia/Sydney"),
        Place(label: "Melbourne, Australia", timeZoneID: "Australia/Melbourne"),
        Place(label: "Brisbane, Australia", timeZoneID: "Australia/Brisbane"),
        Place(label: "Perth, Australia", timeZoneID: "Australia/Perth"),
        Place(label: "Australia (Sydney)", timeZoneID: "Australia/Sydney"),
        Place(label: "Auckland, New Zealand", timeZoneID: "Pacific/Auckland"),
        Place(label: "New Zealand", timeZoneID: "Pacific/Auckland"),
        Place(label: "Toronto, Canada", timeZoneID: "America/Toronto"),
        Place(label: "Vancouver, Canada", timeZoneID: "America/Vancouver"),
        Place(label: "Canada (Toronto)", timeZoneID: "America/Toronto"),
        Place(label: "Ontario, Canada", timeZoneID: "America/Toronto"),
        Place(label: "British Columbia, Canada", timeZoneID: "America/Vancouver"),
        Place(label: "Mexico City, Mexico", timeZoneID: "America/Mexico_City"),
        Place(label: "Mexico", timeZoneID: "America/Mexico_City"),
        Place(label: "Sao Paulo, Brazil", timeZoneID: "America/Sao_Paulo"),
        Place(label: "Brazil (Sao Paulo)", timeZoneID: "America/Sao_Paulo"),
        Place(label: "Buenos Aires, Argentina", timeZoneID: "America/Argentina/Buenos_Aires"),
        Place(label: "Argentina", timeZoneID: "America/Argentina/Buenos_Aires"),
        Place(label: "Santiago, Chile", timeZoneID: "America/Santiago"),
        Place(label: "Chile", timeZoneID: "America/Santiago"),
        Place(label: "Lima, Peru", timeZoneID: "America/Lima"),
        Place(label: "Peru", timeZoneID: "America/Lima")
    ]

    /// Every IANA time zone as a searchable city, merged with the curated list.
    static let all: [Place] = {
        var seen = Set(catalog.map { $0.label.lowercased() })
        var result = catalog
        for id in TimeZone.knownTimeZoneIdentifiers.sorted() {
            let parts = id.split(separator: "/")
            guard let city = parts.last else { continue }
            let region = parts.first.map(String.init) ?? ""
            let label = "\(city.replacingOccurrences(of: "_", with: " ")), \(region.replacingOccurrences(of: "_", with: " "))"
            if seen.insert(label.lowercased()).inserted {
                result.append(Place(label: label, timeZoneID: id))
            }
        }
        return result
    }()

    static func search(_ query: String) -> [Place] {
        let q = normalize(query)
        guard !q.isEmpty else { return [] }
        let words = q.split(separator: " ").map(String.init)
        return all
            .filter { place in
                let name = normalize(place.label)
                return name.contains(q) || words.allSatisfy { name.contains($0) }
            }
            .sorted { a, b in
                let aStarts = normalize(a.label).hasPrefix(q)
                let bStarts = normalize(b.label).hasPrefix(q)
                if aStarts != bStarts { return aStarts }
                return a.label.count < b.label.count
            }
            .prefix(6)
            .map { $0 }
    }

    private static func normalize(_ text: String) -> String {
        text.folding(options: [.diacriticInsensitive, .caseInsensitive], locale: .current)
            .lowercased()
            .components(separatedBy: CharacterSet.alphanumerics.inverted)
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }
}

struct ClockSnapshot {
    let place: Place
    let date: Date

    var timeZone: TimeZone { place.timeZone }

    private var components: DateComponents {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        return calendar.dateComponents([.hour, .minute, .second], from: date)
    }

    var hour: Int { components.hour ?? 0 }
    var minute: Int { components.minute ?? 0 }
    var second: Int { components.second ?? 0 }

    var timeString: String {
        let h12 = hour % 12 == 0 ? 12 : hour % 12
        return String(format: "%d:%02d", h12, minute)
    }

    var ampm: String { hour < 12 ? "AM" : "PM" }

    var dateString: String { format("EEEE, d MMMM yyyy") }
    var shortDateString: String { format("EEE, d MMM") }
    var abbreviation: String { format("zzz") }

    private func format(_ pattern: String) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US")
        formatter.timeZone = timeZone
        formatter.dateFormat = pattern
        return formatter.string(from: date)
    }

    var offsetSeconds: Int { timeZone.secondsFromGMT(for: date) }

    var offsetString: String {
        let sign = offsetSeconds < 0 ? "-" : "+"
        let total = abs(offsetSeconds) / 60
        let hours = total / 60
        let minutes = total % 60
        return minutes == 0 ? "UTC\(sign)\(hours)" : String(format: "UTC%@%d:%02d", sign, hours, minutes)
    }

    var differenceString: String {
        let diff = offsetSeconds - TimeZone.current.secondsFromGMT(for: date)
        if diff == 0 { return "Same time" }
        let total = abs(diff) / 60
        let hours = total / 60
        let minutes = total % 60
        var parts: [String] = []
        if hours > 0 { parts.append("\(hours)h") }
        if minutes > 0 { parts.append("\(minutes)m") }
        return parts.joined(separator: " ")
    }

    var differenceDetail: String {
        let diff = offsetSeconds - TimeZone.current.secondsFromGMT(for: date)
        if diff == 0 { return "as where you are" }
        return diff > 0 ? "ahead of you" : "behind you"
    }

    var phase: String {
        switch hour {
        case 0..<5: return "Night"
        case 5..<8: return "Sunrise"
        case 8..<12: return "Morning"
        case 12..<17: return "Afternoon"
        case 17..<20: return "Golden Hour"
        default: return "Evening"
        }
    }

    /// 0 at midnight, 0.5 at noon, 1 at next midnight.
    var dayProgress: Double {
        (Double(hour) + Double(minute) / 60 + Double(second) / 3600) / 24
    }

    var observesDST: Bool {
        timeZone.nextDaylightSavingTimeTransition(after: date) != nil
    }

    var isDST: Bool { timeZone.isDaylightSavingTime(for: date) }

    var dstTitle: String {
        if !observesDST { return "Daylight Saving · Not used here" }
        return isDST ? "Daylight Saving · On" : "Daylight Saving · Off"
    }

    var dstDetail: String {
        let base = "\(abbreviation) (\(offsetString))"
        guard observesDST,
              let transition = timeZone.nextDaylightSavingTimeTransition(after: date) else {
            return "Stays on \(base) all year."
        }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US")
        formatter.timeZone = timeZone
        formatter.dateFormat = "EEE, MMM d, yyyy"
        let abbrFormatter = DateFormatter()
        abbrFormatter.locale = Locale(identifier: "en_US")
        abbrFormatter.timeZone = timeZone
        abbrFormatter.dateFormat = "zzz"
        let nextAbbr = abbrFormatter.string(from: transition.addingTimeInterval(3600))
        let action = isDST ? "Falls back" : "Springs forward"
        return "\(base) · \(action) \(formatter.string(from: transition)) to \(nextAbbr)."
    }
}
