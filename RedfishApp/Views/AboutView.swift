import SwiftUI

struct AboutView: View {
    @State private var selectedSection = 0

    let sections = ["Team", "Coaches", "Sponsors", "Contact"]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            PageTitle(
                title: "About",
                subtitle: "Avery Ranch Redfish Swim Team",
                icon: "person.3.fill",
                color: .redfishBlue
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
                                        .fill(selectedSection == i ? Color.redfishBlue : Color(hex: "#1A2E4A"))
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }

            // Content
            switch selectedSection {
            case 0: teamSection
            case 1: coachesSection
            case 2: sponsorsSection
            case 3: contactSection
            default: teamSection
            }
        }
    }

    // MARK: - Team Section
    var teamSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionHeader("About the Team", color: .redfishBlue)

            VStack(spacing: 12) {
                InfoCard(
                    icon: "mappin.circle.fill",
                    title: "Location",
                    subtitle: "Avery Ranch neighborhood, Austin, Texas",
                    accentColor: .redfishBlue
                )

                InfoCard(
                    icon: "trophy.fill",
                    title: "League",
                    subtitle: "North Austin Aquatics League (NAAL)",
                    accentColor: .redfishGold
                )

                InfoCard(
                    icon: "person.3.sequence.fill",
                    title: "Competitors",
                    subtitle: "Balcones, Falcon Pointe, FAST, Great Hills, Westover, JCC, Twin Creeks",
                    accentColor: .redfishBlue
                )

                InfoCard(
                    icon: "calendar",
                    title: "Season",
                    subtitle: "8-9 weeks · 6 meets + CHAMPS",
                    accentColor: .redfishTeal
                )
            }

            SectionHeader("Mission", color: .redfishBlue)

            VStack(spacing: 10) {
                MissionPoint(number: "01", text: "Instill a love for swimming in a safe, quality athletic program")
                MissionPoint(number: "02", text: "Promote swimming as a life-long activity for physical and emotional growth")
                MissionPoint(number: "03", text: "Develop good sportsmanship, team effort, and spirit")
                MissionPoint(number: "04", text: "Improve the technical ability of each swimmer")
            }
            .padding(.horizontal, 20)

            WebLinkButton(
                title: "Communication Policy",
                icon: "doc.plaintext.fill",
                color: .redfishBlue,
                url: "https://averyranchredfish.com/communication-policy"
            )
            .padding(.top, 4)

            WebLinkButton(
                title: "Leadership Committee",
                icon: "person.badge.shield.checkmark.fill",
                color: .redfishBlue,
                url: "https://averyranchredfish.com/leadership-committee"
            )
            .padding(.bottom, 8)
        }
    }

    // MARK: - Coaches Section
    var coachesSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("Coaching Staff", color: .redfishBlue)

            VStack(spacing: 12) {
                ForEach(AppData.coaches) { coach in
                    CoachCard(coach: coach)
                }
            }

            WebLinkButton(
                title: "View All Coaches",
                icon: "person.fill.questionmark",
                color: .redfishBlue,
                url: "https://averyranchredfish.com/coaches"
            )
            .padding(.top, 12)
        }
    }

    // MARK: - Sponsors Section
    var sponsorsSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("Our Sponsors", color: .redfishGold)

            VStack(spacing: 12) {
                SponsorPlaceholderCard()
                SponsorPlaceholderCard()
            }
            .padding(.horizontal, 20)

            Text("Interested in sponsoring the 2026 season?")
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.55))
                .padding(.horizontal, 20)
                .padding(.top, 12)

            WebLinkButton(
                title: "Become a Sponsor",
                icon: "star.fill",
                color: .redfishGold,
                url: "https://averyranchredfish.com/sponsors"
            )
            .padding(.top, 8)
        }
    }

    // MARK: - Contact Section
    var contactSection: some View {
        VStack(spacing: 10) {
            SectionHeader("Contact Us", color: .redfishBlue)

            WebLinkButton(
                title: "Send Us an Email",
                icon: "envelope.fill",
                color: .redfishRed,
                url: "mailto:contact@averyranchredfish.com"
            )

            WebLinkButton(
                title: "Contact Form",
                icon: "text.bubble.fill",
                color: .redfishBlue,
                url: "https://averyranchredfish.com/contact-us"
            )

            WebLinkButton(
                title: "Try Outs / Interest",
                icon: "figure.pool.swim",
                color: .redfishTeal,
                url: "https://averyranchredfish.com/interest"
            )
        }
    }
}

// MARK: - Sub-components

struct MissionPoint: View {
    let number: String
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Text(number)
                .font(.system(size: 13, weight: .black, design: .rounded))
                .foregroundColor(.redfishBlue)
                .frame(width: 30, height: 30)
                .background(Circle().fill(Color.redfishBlue.opacity(0.15)))

            Text(text)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.75))
                .fixedSize(horizontal: false, vertical: true)

            Spacer()
        }
    }
}

struct CoachCard: View {
    let coach: Coach

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.redfishBlue.opacity(0.2))
                    .frame(width: 52, height: 52)
                Image(systemName: "person.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.redfishBlue)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(coach.name)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)

                Text(coach.role)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.redfishBlue)

                Text(coach.bio)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.5))
                    .lineLimit(2)
            }
            Spacer()
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBG)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.07), lineWidth: 1)
                )
        )
        .padding(.horizontal, 20)
    }
}

struct SponsorPlaceholderCard: View {
    var body: some View {
        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.redfishGold.opacity(0.15))
                .frame(width: 56, height: 56)
                .overlay(
                    Image(systemName: "building.2.fill")
                        .foregroundColor(.redfishGold)
                        .font(.system(size: 22))
                )

            VStack(alignment: .leading, spacing: 4) {
                Text("2026 Sponsor")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                Text("Proud sponsor of the Redfish Swim Team")
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.5))
            }
            Spacer()
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBG)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.redfishGold.opacity(0.2), lineWidth: 1)
                )
        )
    }
}
