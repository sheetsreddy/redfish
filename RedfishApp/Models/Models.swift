import Foundation
import SwiftUI

// MARK: - Event Model
struct SwimEvent: Identifiable {
    let id = UUID()
    let title: String
    let date: String
    let location: String
    let isHome: Bool
}

// MARK: - News Model
struct NewsItem: Identifiable {
    let id = UUID()
    let title: String
    let date: String
    let summary: String
}

// MARK: - Coach Model
struct Coach: Identifiable {
    let id = UUID()
    let name: String
    let role: String
    let bio: String
}

// MARK: - Record Model
struct SwimRecord: Identifiable {
    let id = UUID()
    let event: String
    let ageGroup: String
    let time: String
    let swimmer: String
    let year: String
}

// MARK: - Store Item Model
struct StoreItem: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let icon: String
    let color: Color
}

// MARK: - Sample Data
struct AppData {

    static let upcomingEvents: [SwimEvent] = [
        SwimEvent(title: "New Swimmer Tryouts", date: "March 29, 2026", location: "Avery Ranch Pool", isHome: true),
        SwimEvent(title: "Season Kick-Off Party", date: "April 19, 2026", location: "Avery Ranch", isHome: true),
        SwimEvent(title: "Fast Frogs @ Redfish", date: "May 9, 2026", location: "Avery Ranch Pool", isHome: true),
        SwimEvent(title: "Redfish @ Falcon Pointe", date: "May 16, 2026", location: "Falcon Pointe Pool", isHome: false),
        SwimEvent(title: "Redfish @ JCC", date: "May 31, 2026", location: "JCC Pool", isHome: false),
        SwimEvent(title: "Westover Orcas @ Redfish", date: "June 6, 2026", location: "Avery Ranch Pool", isHome: true),
        SwimEvent(title: "Redfish @ Twin Creeks", date: "June 13, 2026", location: "Twin Creeks Pool", isHome: false),
        SwimEvent(title: "Balcones Blue Wave @ Redfish", date: "June 20, 2026", location: "Avery Ranch Pool", isHome: true),
        SwimEvent(title: "CHAMPS", date: "June 27, 2026", location: "TBD", isHome: false),
        SwimEvent(title: "End of Season Banquet", date: "June 29, 2026", location: "Avery Ranch", isHome: true),
    ]

    static let newsItems: [NewsItem] = [
        NewsItem(title: "Banquet start delayed by 20 minutes", date: "June 30", summary: "Please note the end-of-season banquet will begin 20 minutes late. We look forward to celebrating an amazing season!"),
        NewsItem(title: "Tent Spirit Award June 8", date: "June 12", summary: "Congratulations to our spirited families who won the Tent Spirit Award at our June 8th meet!"),
        NewsItem(title: "Mama Betty's Spirit Night", date: "June 4", summary: "Join us for Spirit Night at Mama Betty's! A portion of proceeds benefits the Redfish Swim Team."),
    ]

    static let coaches: [Coach] = [
        Coach(name: "Head Coach", role: "Head Coach", bio: "Leading the Redfish swim team with passion and expertise. Contact us for coach information."),
        Coach(name: "Assistant Coach", role: "Assistant Coach", bio: "Supporting swimmers of all levels to reach their potential in the water."),
    ]

    static let records: [SwimRecord] = [
        SwimRecord(event: "50m Freestyle", ageGroup: "8 & Under", time: "38.2", swimmer: "Team Record", year: "2024"),
        SwimRecord(event: "100m Freestyle", ageGroup: "9-10", time: "1:12.5", swimmer: "Team Record", year: "2024"),
        SwimRecord(event: "50m Backstroke", ageGroup: "11-12", time: "34.8", swimmer: "Team Record", year: "2023"),
        SwimRecord(event: "50m Breaststroke", ageGroup: "13-14", time: "36.1", swimmer: "Team Record", year: "2024"),
        SwimRecord(event: "50m Butterfly", ageGroup: "15-18", time: "28.9", swimmer: "Team Record", year: "2022"),
        SwimRecord(event: "100m IM", ageGroup: "9-10", time: "1:25.3", swimmer: "Team Record", year: "2024"),
        SwimRecord(event: "200m Freestyle Relay", ageGroup: "11-12", time: "2:02.1", swimmer: "Relay Team", year: "2023"),
    ]

    static let storeItems: [StoreItem] = [
        StoreItem(name: "Team Swimsuit", description: "Official Avery Ranch Redfish competition swimsuit", icon: "tshirt.fill", color: Color(hex: "#B22222")),
        StoreItem(name: "Team Cap", description: "Latex swim cap with Redfish logo", icon: "oval.fill", color: Color(hex: "#1E3A5F")),
        StoreItem(name: "Redfish T-Shirt", description: "Spirit wear for meets and events", icon: "tshirt", color: Color(hex: "#2D6A4F")),
        StoreItem(name: "Team Bag", description: "Mesh drawstring bag for swim gear", icon: "bag.fill", color: Color(hex: "#6B3FA0")),
        StoreItem(name: "Water Bottle", description: "Insulated bottle with team branding", icon: "drop.fill", color: Color(hex: "#E87722")),
    ]

    static let practiceInfo: [(title: String, detail: String, icon: String)] = [
        ("Morning Practice", "Mon-Fri, 7:00 AM – 9:00 AM\nAvery Ranch Pool", "sunrise.fill"),
        ("Evening Practice", "Mon-Thu, 5:30 PM – 7:30 PM\nAvery Ranch Pool", "moon.stars.fill"),
        ("Weekend Practice", "Saturday, 8:00 AM – 10:00 AM", "calendar.badge.clock"),
        ("Age Groups", "8 & Under · 9-10 · 11-12 · 13-14 · 15-18", "person.3.sequence.fill"),
    ]

    static let resources: [(title: String, icon: String, color: Color, url: String)] = [
        ("Team Photo", "camera.fill", Color(hex: "#B22222"), "https://averyranchredfish.com/team-photo"),
        ("Spirit & Events", "star.fill", Color(hex: "#E87722"), "https://averyranchredfish.com/spirit-and-events"),
        ("Volunteer Roles", "hand.raised.fill", Color(hex: "#2D6A4F"), "https://averyranchredfish.com/volunteer-commitment"),
        ("Code of Conduct", "doc.text.fill", Color(hex: "#1E3A5F"), "https://averyranchredfish.com/code-of-conduct"),
        ("Pool Locations", "mappin.and.ellipse", Color(hex: "#6B3FA0"), "https://averyranchredfish.com/pool-locations"),
        ("Weather Policy", "cloud.bolt.rain.fill", Color(hex: "#0077B6"), "https://averyranchredfish.com/weather-policy"),
        ("Meet Instructions", "list.bullet.clipboard.fill", Color(hex: "#B22222"), "https://averyranchredfish.com/meet-instructions"),
        ("Meet Preparation", "checkmark.seal.fill", Color(hex: "#E87722"), "https://averyranchredfish.com/meet-essentials"),
    ]
}
