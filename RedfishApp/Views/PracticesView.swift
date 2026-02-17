import SwiftUI

struct PracticesView: View {
    @State private var selectedSection = 0
    let sections = ["Schedule", "Policies", "Preparation"]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            PageTitle(
                title: "Practices",
                subtitle: "Training schedules & policies",
                icon: "figure.pool.swim",
                color: .redfishTeal
            )

            // Sub-navigation pills
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(sections.indices, id: \.self) { i in
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) { selectedSection = i }
                        } label: {
                            Text(sections[i])
                                .font(.system(size: 13, weight: .semibold, design: .rounded))
                                .foregroundColor(selectedSection == i ? .white : .white.opacity(0.5))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(
                                    Capsule()
                                        .fill(selectedSection == i ? Color.redfishTeal : Color(hex: "#1A2E4A"))
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }

            switch selectedSection {
            case 0: scheduleSection
            case 1: policiesSection
            case 2: preparationSection
            default: scheduleSection
            }
        }
    }

    // MARK: - Schedule
    var scheduleSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("Practice Times", color: .redfishTeal)

            VStack(spacing: 10) {
                ForEach(AppData.practiceInfo, id: \.title) { info in
                    InfoCard(
                        icon: info.icon,
                        title: info.title,
                        subtitle: info.detail,
                        accentColor: .redfishTeal
                    )
                }
            }

            SectionHeader("Age Groups", color: .redfishTeal)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(["8 & Under", "9-10", "11-12", "13-14", "15-18"], id: \.self) { age in
                    AgeGroupBadge(label: age)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 8)

            WebLinkButton(
                title: "PM Practice Requests",
                icon: "clock.badge.questionmark.fill",
                color: .redfishTeal,
                url: "https://averyranchredfish.com/pm-practice-requests"
            )
            .padding(.top, 8)
        }
    }

    // MARK: - Policies
    var policiesSection: some View {
        VStack(spacing: 10) {
            SectionHeader("Policies", color: .redfishTeal)

            WebLinkButton(
                title: "Weather Policy",
                icon: "cloud.bolt.rain.fill",
                color: .redfishTeal,
                url: "https://averyranchredfish.com/weather-policy"
            )

            WebLinkButton(
                title: "Attendance Policy",
                icon: "checkmark.circle.fill",
                color: .redfishTeal,
                url: "https://averyranchredfish.com/attendance-policy"
            )

            WebLinkButton(
                title: "Code of Conduct",
                icon: "hand.raised.fill",
                color: .redfishRed,
                url: "https://averyranchredfish.com/conduct"
            )

            PolicyHighlightCard(
                title: "Weather Policy",
                summary: "Practices may be cancelled or delayed due to lightning, heavy rain, or dangerous conditions. Check the team website or your email for updates.",
                icon: "cloud.bolt.fill",
                color: .redfishTeal
            )

            PolicyHighlightCard(
                title: "Attendance",
                summary: "Regular attendance is expected and helps swimmers improve. Please communicate absences to your coach in advance.",
                icon: "calendar.badge.exclamationmark",
                color: .redfishOrange
            )
        }
    }

    // MARK: - Preparation
    var preparationSection: some View {
        VStack(spacing: 10) {
            SectionHeader("Practice Preparation", color: .redfishTeal)

            ChecklistItem(icon: "checkmark.circle.fill", text: "Arrive 10 minutes before practice starts", color: .redfishTeal)
            ChecklistItem(icon: "checkmark.circle.fill", text: "Bring team swimsuit, cap, and goggles", color: .redfishTeal)
            ChecklistItem(icon: "checkmark.circle.fill", text: "Bring a water bottle and stay hydrated", color: .redfishTeal)
            ChecklistItem(icon: "checkmark.circle.fill", text: "Apply sunscreen before outdoor practice", color: .redfishTeal)
            ChecklistItem(icon: "checkmark.circle.fill", text: "Eat a light snack 30-60 minutes before", color: .redfishTeal)
            ChecklistItem(icon: "checkmark.circle.fill", text: "Get adequate sleep the night before", color: .redfishTeal)

            WebLinkButton(
                title: "Full Practice Preparation Guide",
                icon: "doc.text.fill",
                color: .redfishTeal,
                url: "https://averyranchredfish.com/practice-preparation"
            )
            .padding(.top, 4)
        }
    }
}

// MARK: - Sub-components

struct AgeGroupBadge: View {
    let label: String

    var body: some View {
        Text(label)
            .font(.system(size: 14, weight: .bold, design: .rounded))
            .foregroundColor(.redfishTeal)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.redfishTeal.opacity(0.12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .strokeBorder(Color.redfishTeal.opacity(0.3), lineWidth: 1)
                    )
            )
    }
}

struct PolicyHighlightCard: View {
    let title: String
    let summary: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(title, systemImage: icon)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(color)

            Text(summary)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.65))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBG)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(color.opacity(0.2), lineWidth: 1)
                )
        )
        .padding(.horizontal, 20)
    }
}

struct ChecklistItem: View {
    let icon: String
    let text: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(color)
            Text(text)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.8))
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 6)
    }
}
