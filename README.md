# 🐟 Avery Ranch Redfish iOS App

An iOS companion app for the Avery Ranch Redfish Swim Team, mirroring the structure of [averyranchredfish.com](https://averyranchredfish.com).

## Features

### 7 Main Tabs (as Tiles)
| Tab | Icon | Color | Content |
|-----|------|-------|---------|
| 🏠 Home | house.fill | Red | Events, news, mission, season info |
| 👥 About | person.3.fill | Navy Blue | Team info, coaches, sponsors, contact |
| 🏊 Practices | figure.pool.swim | Teal | Schedule, policies, preparation |
| 🏆 Swim Meets | trophy.fill | Gold | Full schedule, registration steps, meet prep |
| 📁 Resources | folder.fill | Purple | Quick links, documents, NAAL info |
| 📊 Records | chart.bar.fill | Orange | Team records by event & age group |
| 🛍️ Redfish Store | bag.fill | Red | Gear, swimsuits, spirit wear |

### Design
- **Dark theme** with deep navy background (`#0A1628`)
- **Tile-based bottom navigation** with colored accent tiles per section
- **Sub-section pills** within each tab for secondary navigation
- **Team color palette**: Red, Navy, Teal, Gold, Purple, Orange
- **Live links** to the full website for all detailed content

## Project Structure

```
RedfishApp/
├── RedfishApp.xcodeproj/
│   └── project.pbxproj
└── RedfishApp/
    ├── RedfishApp.swift          # App entry point
    ├── ContentView.swift         # Main layout + tile nav bar
    ├── Models/
    │   └── Models.swift          # Data models + sample data
    ├── Components/
    │   └── Components.swift      # Reusable UI components + Color extension
    ├── Views/
    │   ├── HomeView.swift        # Home tab
    │   ├── AboutView.swift       # About tab
    │   ├── PracticesView.swift   # Practices tab
    │   ├── SwimMeetsView.swift   # Swim Meets tab
    │   └── OtherViews.swift      # Resources, Records, Store tabs
    └── Assets.xcassets/
        ├── Contents.json         # Color assets
        ├── AccentColor.colorset/
        └── AppIcon.appiconset/
```

## Requirements
- **iOS 17.0+**
- **Xcode 15.0+**
- **Swift 5.9+**

## Setup

1. Clone or download the repository
2. Open `RedfishApp.xcodeproj` in Xcode
3. Select your target device or simulator
4. Build and run (`Cmd + R`)

### GitHub Integration
To connect this to your repository at https://github.com/sheetsreddy/redfish:

```bash
cd path/to/RedfishApp
git init
git remote add origin https://github.com/sheetsreddy/redfish.git
git add .
git commit -m "Initial iOS app - Avery Ranch Redfish"
git push -u origin main
```

## Customization

### Adding Real Data
Update `Models/Models.swift` to connect to live data sources:
- **Events**: Connect to SwimTopia API or scrape averyranchredfish.com
- **News**: Fetch from the website's news feed
- **Records**: Pull from the records page

### Adding Push Notifications
Add `UserNotifications` framework to receive meet reminders.

### Deep Linking
Each web link opens in the system browser. Consider adding a WKWebView wrapper for in-app browsing.

## Website Tabs → App Tabs Mapping

| Website Nav | App Tab | Sub-sections |
|-------------|---------|--------------|
| Home | Home | Events, News, Mission |
| About | About | Team, Coaches, Sponsors, Contact |
| Practices | Practices | Schedule, Policies, Preparation |
| Swim Meets | Swim Meets | Schedule, Registration, Prep, Policies |
| Resources | Resources | Quick Links, Documents |
| Records | Records | Filterable by age group |
| Redfish Store | Redfish Store | Items + swimsuit note |

---

Built with SwiftUI for the Avery Ranch Redfish Swim Team 🐟
