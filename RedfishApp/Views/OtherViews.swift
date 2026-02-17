import SwiftUI

// MARK: - Resources View

struct ResourcesView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            PageTitle(
                title: "Resources",
                subtitle: "Everything you need to know",
                icon: "folder.fill",
                color: .redfishPurple
            )

            SectionHeader("Quick Links", color: .redfishPurple)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(AppData.resources, id: \.title) { resource in
                    ResourceTile(
                        title: resource.title,
                        icon: resource.icon,
                        color: resource.color,
                        url: resource.url
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 16)

            SectionHeader("Important Documents", color: .redfishPurple)

            VStack(spacing: 10) {
                WebLinkButton(
                    title: "Code of Conduct",
                    icon: "doc.text.fill",
                    color: .redfishPurple,
                    url: "https://averyranchredfish.com/code-of-conduct"
                )

                WebLinkButton(
                    title: "Communication Policy",
                    icon: "bubble.left.and.bubble.right.fill",
                    color: .redfishPurple,
                    url: "https://averyranchredfish.com/communication-policy"
                )

                WebLinkButton(
                    title: "All Resources",
                    icon: "books.vertical.fill",
                    color: .redfishPurple,
                    url: "https://averyranchredfish.com/resources"
                )
            }

            SectionHeader("NAAL League", color: .redfishPurple)

            WebLinkButton(
                title: "NAAL Official Website",
                icon: "globe",
                color: .redfishBlue,
                url: "https://naal.swimtopia.com/"
            )
        }
    }
}

struct ResourceTile: View {
    let title: String
    let icon: String
    let color: Color
    let url: String

    var body: some View {
        Link(destination: URL(string: url) ?? URL(string: "https://averyranchredfish.com")!) {
            VStack(spacing: 10) {
                ZStack {
                    Circle()
                        .fill(color.opacity(0.15))
                        .frame(width: 52, height: 52)
                    Image(systemName: icon)
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(color)
                }

                Text(title)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .padding(.horizontal, 8)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.cardBG)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(color.opacity(0.2), lineWidth: 1)
                    )
            )
        }
    }
}

// MARK: - Records View

struct RecordsView: View {
    @State private var selectedAgeGroup = "All"
    let ageGroups = ["All", "8 & Under", "9-10", "11-12", "13-14", "15-18"]

    var filteredRecords: [SwimRecord] {
        if selectedAgeGroup == "All" { return AppData.records }
        return AppData.records.filter { $0.ageGroup == selectedAgeGroup }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            PageTitle(
                title: "Records",
                subtitle: "Team event records",
                icon: "chart.bar.fill",
                color: .redfishOrange
            )

            // Age group filter
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(ageGroups, id: \.self) { group in
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) { selectedAgeGroup = group }
                        } label: {
                            Text(group)
                                .font(.system(size: 13, weight: .semibold, design: .rounded))
                                .foregroundColor(selectedAgeGroup == group ? .white : .white.opacity(0.5))
                                .padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .background(
                                    Capsule()
                                        .fill(selectedAgeGroup == group ? Color.redfishOrange : Color(hex: "#1A2E4A"))
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }

            SectionHeader("Event Records", color: .redfishOrange)

            // Records table header
            HStack {
                Text("EVENT")
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("AGE")
                    .frame(width: 70, alignment: .leading)
                Text("TIME")
                    .frame(width: 70, alignment: .trailing)
            }
            .font(.system(size: 10, weight: .bold, design: .rounded))
            .tracking(1.2)
            .foregroundColor(.white.opacity(0.4))
            .padding(.horizontal, 24)
            .padding(.bottom, 8)

            VStack(spacing: 8) {
                ForEach(filteredRecords) { record in
                    RecordRow(record: record)
                }
            }

            WebLinkButton(
                title: "View All Records on Website",
                icon: "arrow.up.right.square.fill",
                color: .redfishOrange,
                url: "https://averyranchredfish.com/records"
            )
            .padding(.top, 12)

            Text("* Records sourced from averyranchredfish.com. Visit the website for the most current data.")
                .font(.system(size: 11))
                .foregroundColor(.white.opacity(0.35))
                .padding(.horizontal, 20)
                .padding(.top, 12)
        }
    }
}

struct RecordRow: View {
    let record: SwimRecord

    var body: some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 3) {
                Text(record.event)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                Text(record.swimmer)
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.4))
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Text(record.ageGroup)
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.55))
                .frame(width: 70, alignment: .leading)

            VStack(alignment: .trailing, spacing: 2) {
                Text(record.time)
                    .font(.system(size: 16, weight: .bold, design: .monospaced))
                    .foregroundColor(.redfishOrange)
                Text(record.year)
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(0.35))
            }
            .frame(width: 70, alignment: .trailing)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.cardBG)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
                )
        )
        .padding(.horizontal, 20)
    }
}

// MARK: - Store View

struct StoreView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            PageTitle(
                title: "Redfish Store",
                subtitle: "Team gear & spirit wear",
                icon: "bag.fill",
                color: .redfishRed
            )

            // Banner
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(LinearGradient(
                        colors: [Color.redfishRed, Color(hex: "#8B0000")],
                        startPoint: .topLeading, endPoint: .bottomTrailing
                    ))

                VStack(spacing: 8) {
                    Text("🐟 Team Spirit Shop")
                        .font(.custom("Georgia-Bold", size: 20))
                        .foregroundColor(.white)
                    Text("Official Redfish gear for swimmers & fans")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.8))
                    Link(destination: URL(string: "https://averyranchredfish.com/shop")!) {
                        Text("Visit the Full Store →")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(Capsule().fill(Color.white.opacity(0.2)))
                    }
                }
                .padding(20)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)

            SectionHeader("Featured Items", color: .redfishRed)

            VStack(spacing: 10) {
                ForEach(AppData.storeItems) { item in
                    StoreItemCard(item: item)
                }
            }

            // Swimsuit note
            PolicyHighlightCard(
                title: "Important Note on Swimsuits",
                summary: "Team swimsuits have specific requirements. Please read the swimsuit guidelines before purchasing to ensure compliance with team standards.",
                icon: "exclamationmark.circle.fill",
                color: .redfishOrange
            )
            .padding(.top, 4)

            WebLinkButton(
                title: "Swimsuit Guidelines",
                icon: "info.circle.fill",
                color: .redfishOrange,
                url: "https://averyranchredfish.com/special-note-on-swimsuits"
            )
            .padding(.top, 8)
        }
    }
}

struct StoreItemCard: View {
    let item: StoreItem

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(item.color.opacity(0.15))
                    .frame(width: 52, height: 52)
                Image(systemName: item.icon)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(item.color)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                Text(item.description)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.5))
            }

            Spacer()

            Link(destination: URL(string: "https://averyranchredfish.com/shop")!) {
                Text("View")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(item.color)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(item.color.opacity(0.15))
                    )
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBG)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
                )
        )
        .padding(.horizontal, 20)
    }
}
