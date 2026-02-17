import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // NAAL League Banner
            HStack(spacing: 10) {
                Image(systemName: "wave.3.right")
                    .foregroundColor(.redfishGold)
                    .font(.system(size: 14))
                Text("Member of North Austin Aquatics League (NAAL)")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white.opacity(0.65))
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(Color(hex: "#0D1F3C"))

            // Mission tiles
            SectionHeader("Our Mission", color: .redfishRed)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                MissionTile(icon: "heart.fill", text: "Love for Swimming", color: .redfishRed)
                MissionTile(icon: "figure.pool.swim", text: "Life-Long Activity", color: .redfishBlue)
                MissionTile(icon: "hand.thumbsup.fill", text: "Good Sportsmanship", color: .redfishTeal)
                MissionTile(icon: "chart.line.uptrend.xyaxis", text: "Technical Growth", color: .redfishGold)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 8)

            // Upcoming Events
            SectionHeader("Upcoming Events", color: .redfishGold)

            VStack(spacing: 10) {
                ForEach(AppData.upcomingEvents.prefix(5)) { event in
                    EventRowCard(event: event)
                }
            }

            // View All Events link
            Link(destination: URL(string: "https://averyranchredfish.com/swim_meets")!) {
                HStack {
                    Spacer()
                    Label("View All Events", systemImage: "arrow.right.circle.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.redfishGold)
                    Spacer()
                }
                .padding(.vertical, 14)
            }
            .padding(.horizontal, 20)

            // Recent News
            SectionHeader("Recent News", color: .redfishOrange)

            VStack(spacing: 10) {
                ForEach(AppData.newsItems) { news in
                    NewsCard(news: news)
                }
            }

            // Season info
            SectionHeader("2026 Season", color: .redfishBlue)

            InfoCard(
                icon: "calendar",
                title: "Season Length",
                subtitle: "8-9 weeks · 6 swim meets + CHAMPS",
                accentColor: .redfishBlue
            )
            .padding(.bottom, 8)

            InfoCard(
                icon: "person.crop.circle.badge.checkmark",
                title: "Eligibility",
                subtitle: "Avery Ranch residents and their grandchildren",
                accentColor: .redfishBlue
            )
            .padding(.bottom, 8)

            // Contact
            Link(destination: URL(string: "mailto:contact@averyranchredfish.com")!) {
                InfoCard(
                    icon: "envelope.fill",
                    title: "Contact Us",
                    subtitle: "Tap to email the team leadership",
                    accentColor: .redfishRed
                )
            }
        }
    }
}

struct MissionTile: View {
    let icon: String
    let text: String
    let color: Color

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)
            Text(text)
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 18)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBG)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(color.opacity(0.25), lineWidth: 1)
                )
        )
    }
}

struct NewsCard: View {
    let news: NewsItem

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(news.date)
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundColor(.redfishOrange)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Capsule().fill(Color.redfishOrange.opacity(0.15)))
                Spacer()
            }

            Text(news.title)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.white)

            Text(news.summary)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.55))
                .lineLimit(3)
        }
        .padding(16)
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
