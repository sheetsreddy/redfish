import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Tab = .home

    enum Tab: String, CaseIterable {
        case home = "Home"
        case about = "About"
        case practices = "Practices"
        case swimMeets = "Swim Meets"
        case resources = "Resources"
        case records = "Records"
        case store = "Redfish Store"

        var icon: String {
            switch self {
            case .home:       return "house.fill"
            case .about:      return "person.3.fill"
            case .practices:  return "figure.pool.swim"
            case .swimMeets:  return "trophy.fill"
            case .resources:  return "folder.fill"
            case .records:    return "chart.bar.fill"
            case .store:      return "bag.fill"
            }
        }

        var color: Color {
            switch self {
            case .home:       return Color("RedfishRed")
            case .about:      return Color("RedfishBlue")
            case .practices:  return Color("RedfishTeal")
            case .swimMeets:  return Color("RedfishGold")
            case .resources:  return Color("RedfishPurple")
            case .records:    return Color("RedfishOrange")
            case .store:      return Color("RedfishRed")
            }
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color(hex: "#0A1628")
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {
                        // Header
                        HeaderView()

                        // Selected tab content
                        tabContent

                            .padding(.bottom, 120)
                    }
                }

                // Bottom Tile Navigation
                VStack {
                    Spacer()
                    TileNavBar(selectedTab: $selectedTab)
                }
            }
            .navigationBarHidden(true)
        }
        .preferredColorScheme(.dark)
    }

    @ViewBuilder
    var tabContent: some View {
        switch selectedTab {
        case .home:       HomeView()
        case .about:      AboutView()
        case .practices:  PracticesView()
        case .swimMeets:  SwimMeetsView()
        case .resources:  ResourcesView()
        case .records:    RecordsView()
        case .store:      StoreView()
        }
    }
}

// MARK: - Header

struct HeaderView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "#B22222"), Color(hex: "#8B0000")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 8) {
                Circle()
                    .fill(Color.white.opacity(0.15))
                    .frame(width: 80, height: 80)
                    .overlay(
                        Text("🐟")
                            .font(.system(size: 44))
                    )
                    .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 4)

                Text("Avery Ranch Redfish")
                    .font(.custom("Georgia-Bold", size: 22))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.4), radius: 2, x: 0, y: 1)

                Text("GooOOO REDFISH! Swim FAST!!!")
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundColor(.white.opacity(0.85))
                    .italic()
            }
            .padding(.vertical, 28)
            .padding(.top, 44) // safe area
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Tile Nav Bar

struct TileNavBar: View {
    @Binding var selectedTab: ContentView.Tab
    let tabs = ContentView.Tab.allCases

    var body: some View {
        ZStack {
            Color(hex: "#0D1F3C")
                .shadow(color: .black.opacity(0.5), radius: 16, x: 0, y: -4)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(tabs, id: \.self) { tab in
                        TileNavItem(tab: tab, isSelected: selectedTab == tab) {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                selectedTab = tab
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .padding(.bottom, 24) // home indicator padding
            }
        }
        .frame(height: 110)
    }
}

struct TileNavItem: View {
    let tab: ContentView.Tab
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(isSelected ? tab.color : Color(hex: "#1A2E4A"))
                        .frame(width: 52, height: 52)
                        .shadow(
                            color: isSelected ? tab.color.opacity(0.6) : .clear,
                            radius: 8, x: 0, y: 3
                        )

                    Image(systemName: tab.icon)
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(isSelected ? .white : .gray)
                }

                Text(tab.rawValue)
                    .font(.system(size: 9, weight: .semibold, design: .rounded))
                    .foregroundColor(isSelected ? .white : .gray)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .frame(width: 60)
            }
            .scaleEffect(isSelected ? 1.08 : 1.0)
        }
        .buttonStyle(.plain)
    }
}
