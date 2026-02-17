import SwiftUI

struct SwimMeetsView: View {
    @State private var selectedSection = 0
    let sections = ["Schedule", "Registration", "Preparation", "Policies"]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            PageTitle(
                title: "Swim Meets",
                subtitle: "Schedule, registration & results",
                icon: "trophy.fill",
                color: .redfishGold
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
                                        .fill(selectedSection == i ? Color.redfishGold : Color(hex: "#1A2E4A"))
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
            case 1: registrationSection
            case 2: preparationSection
            case 3: policiesSection
            default: scheduleSection
            }
        }
    }

    // MARK: - Schedule
    var scheduleSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("2026 Meet Schedule", color: .redfishGold)

            VStack(spacing: 10) {
                ForEach(AppData.upcomingEvents) { event in
                    EventRowCard(event: event)
                }
            }

            HStack(spacing: 20) {
                LegendItem(color: .redfishRed, label: "Home")
                LegendItem(color: .redfishBlue, label: "Away")
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)

            WebLinkButton(
                title: "Meet Details & Results",
                icon: "list.star",
                color: .redfishGold,
                url: "https://averyranchredfish.com/schedule"
            )
            .padding(.top, 8)

            WebLinkButton(
                title: "Event Sign-Up",
                icon: "person.badge.plus.fill",
                color: .redfishGold,
                url: "https://averyranchredfish.com/swim_meets"
            )
        }
    }

    // MARK: - Registration
    var registrationSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("How to Register", color: .redfishGold)

            VStack(spacing: 10) {
                StepCard(step: 1, title: "Log In", detail: "Visit averyranchredfish.com and log in to your account", color: .redfishGold)
                StepCard(step: 2, title: "Go to Event Sign-Up", detail: "Navigate to Swim Meets → Event Sign-Up", color: .redfishGold)
                StepCard(step: 3, title: "Select Events", detail: "Choose your swimmer's events for the upcoming meet", color: .redfishGold)
                StepCard(step: 4, title: "Confirm & Submit", detail: "Review your selections and submit before the deadline", color: .redfishGold)
            }
            .padding(.horizontal, 20)

            WebLinkButton(
                title: "Full Registration Instructions",
                icon: "doc.text.fill",
                color: .redfishGold,
                url: "https://averyranchredfish.com/meet-instructions"
            )
            .padding(.top, 12)

            WebLinkButton(
                title: "Sign Up for Events",
                icon: "arrow.right.square.fill",
                color: .redfishRed,
                url: "https://averyranchredfish.com/swim_meets"
            )
        }
    }

    // MARK: - Preparation
    var preparationSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("Meet Day Preparation", color: .redfishGold)

            VStack(spacing: 8) {
                ChecklistItem(icon: "bag.fill", text: "Pack swimsuit, cap, goggles, and towel", color: .redfishGold)
                ChecklistItem(icon: "drop.fill", text: "Bring a water bottle and healthy snacks", color: .redfishGold)
                ChecklistItem(icon: "sun.max.fill", text: "Apply sunscreen before leaving the house", color: .redfishGold)
                ChecklistItem(icon: "clock.fill", text: "Arrive at least 30 minutes before warm-up", color: .redfishGold)
                ChecklistItem(icon: "ear.fill", text: "Listen for coach instructions and heat sheets", color: .redfishGold)
                ChecklistItem(icon: "heart.fill", text: "Cheer on your teammates!", color: .redfishGold)
            }
            .padding(.top, 8)

            WebLinkButton(
                title: "Full Meet Preparation Guide",
                icon: "checkmark.seal.fill",
                color: .redfishGold,
                url: "https://averyranchredfish.com/meet-essentials"
            )
            .padding(.top, 12)
        }
    }

    // MARK: - Policies
    var policiesSection: some View {
        VStack(spacing: 10) {
            SectionHeader("Meet Policies", color: .redfishGold)

            PolicyHighlightCard(
                title: "Sportsmanship",
                summary: "All swimmers, parents, and coaches are expected to demonstrate positive sportsmanship at all times during meets.",
                icon: "hand.thumbsup.fill",
                color: .redfishGold
            )

            PolicyHighlightCard(
                title: "Timing & Warm-Up",
                summary: "Swimmers should be at the pool and checked in before warm-up begins. Missing warm-up may affect event participation.",
                icon: "clock.fill",
                color: .redfishOrange
            )

            WebLinkButton(
                title: "Full Meet Policies",
                icon: "doc.text.fill",
                color: .redfishGold,
                url: "https://averyranchredfish.com/meet-policies"
            )
        }
    }
}

// MARK: - Sub-components

struct LegendItem: View {
    let color: Color
    let label: String

    var body: some View {
        HStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 4)
                .fill(color)
                .frame(width: 20, height: 12)
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.6))
        }
    }
}

struct StepCard: View {
    let step: Int
    let title: String
    let detail: String
    let color: Color

    var body: some View {
        HStack(spacing: 14) {
            Text("\(step)")
                .font(.system(size: 18, weight: .black, design: .rounded))
                .foregroundColor(color)
                .frame(width: 40, height: 40)
                .background(Circle().fill(color.opacity(0.15)))

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                Text(detail)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.55))
            }
            Spacer()
        }
        .padding(14)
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
