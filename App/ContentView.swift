import SwiftUI

private enum CoffeeTheme {
    static let background = Color(red: 0.055, green: 0.055, blue: 0.065)
    static let panel = Color(red: 0.12, green: 0.12, blue: 0.14)
    static let accent = Color(red: 0.78, green: 0.55, blue: 0.32)
    static let muted = Color.white.opacity(0.58)
}

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        ZStack {
            CoffeeTheme.background.ignoresSafeArea()
            VStack(spacing: 0) {
                header
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 18) {
                        overview
                        environment
                        researchModules
                        safetyNote
                    }
                    .padding(20)
                }
                tabBar
            }
        }
        .foregroundStyle(.white)
    }

    private var header: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(CoffeeTheme.accent.opacity(0.18))
                    .frame(width: 44, height: 44)
                Image(systemName: "cup.and.saucer.fill")
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(CoffeeTheme.accent)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text("BADSNOW_QUERY")
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                Text("iOS SECURITY RESEARCH")
                    .font(.system(size: 9, weight: .semibold, design: .rounded))
                    .tracking(1.8)
                    .foregroundStyle(CoffeeTheme.muted)
            }
            Spacer()
            Circle()
                .fill(Color.green)
                .frame(width: 7, height: 7)
            Text("PRIVATE")
                .font(.system(size: 9, weight: .bold))
                .tracking(1.2)
                .foregroundStyle(CoffeeTheme.muted)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(CoffeeTheme.panel)
    }

    private var overview: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Research overview")
                .font(.system(size: 23, weight: .bold, design: .rounded))
            Text("A controlled workspace for documenting behavior, evidence and reproducible results.")
                .font(.system(size: 13))
                .foregroundStyle(CoffeeTheme.muted)
            HStack(spacing: 10) {
                metric("01", label: "DEVICE")
                metric("27.0", label: "iOS VERSION")
                metric("V1.0", label: "PROJECT")
            }
        }
    }

    private func metric(_ value: String, label: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(value)
                .font(.system(size: 19, weight: .bold, design: .rounded))
                .foregroundStyle(CoffeeTheme.accent)
            Text(label)
                .font(.system(size: 8, weight: .bold))
                .tracking(1.1)
                .foregroundStyle(CoffeeTheme.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(13)
        .background(CoffeeTheme.panel, in: RoundedRectangle(cornerRadius: 14))
    }

    private var environment: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("TEST ENVIRONMENT")
            infoRow("Device", value: "iPhone 12")
            infoRow("OS", value: "iOS 27.0")
            infoRow("Research app", value: "Erosion V1.0")
            infoRow("App Group", value: "Detected • recorded in field notes")
        }
        .padding(16)
        .background(CoffeeTheme.panel, in: RoundedRectangle(cornerRadius: 18))
    }

    private var researchModules: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("RESEARCH MODULES")
            moduleCard(icon: "doc.text.magnifyingglass", title: "Source comparison",
                       detail: "Erosion × evenworse_query", status: "READY")
            moduleCard(icon: "shippingbox", title: "Own-container checks",
                       detail: "Benign read/write and data-preservation tests", status: "PLANNED")
            moduleCard(icon: "waveform.path.ecg", title: "Evidence log",
                       detail: "Record observations without modifying source logs", status: "PLANNED")
            moduleCard(icon: "doc.badge.arrow.up", title: "Apple report",
                       detail: "Findings, reproduction notes and limitations", status: "PLANNED")
        }
    }

    private var safetyNote: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "lock.shield")
                .foregroundStyle(CoffeeTheme.accent)
            Text("Tests in this starter build are limited to this app's own sandbox. No sandbox escape or privilege-escalation routine is included.")
                .font(.system(size: 11))
                .foregroundStyle(CoffeeTheme.muted)
        }
        .padding(14)
        .background(CoffeeTheme.accent.opacity(0.09), in: RoundedRectangle(cornerRadius: 14))
    }

    private var tabBar: some View {
        HStack {
            tabItem("Overview", icon: "square.grid.2x2", index: 0)
            tabItem("Tests", icon: "testtube.2", index: 1)
            tabItem("Evidence", icon: "doc.text", index: 2)
            tabItem("Settings", icon: "gearshape", index: 3)
        }
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background(CoffeeTheme.panel)
    }

    private func tabItem(_ title: String, icon: String, index: Int) -> some View {
        Button {
            selectedTab = index
        } label: {
            VStack(spacing: 5) {
                Image(systemName: icon).font(.system(size: 16, weight: .medium))
                Text(title).font(.system(size: 9, weight: .medium))
            }
            .foregroundStyle(selectedTab == index ? CoffeeTheme.accent : CoffeeTheme.muted)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 10, weight: .bold))
            .tracking(1.5)
            .foregroundStyle(CoffeeTheme.muted)
    }

    private func infoRow(_ title: String, value: String) -> some View {
        HStack {
            Text(title).foregroundStyle(CoffeeTheme.muted)
            Spacer()
            Text(value).fontWeight(.medium).multilineTextAlignment(.trailing)
        }
        .font(.system(size: 12))
    }

    private func moduleCard(icon: String, title: String, detail: String, status: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 17))
                .foregroundStyle(CoffeeTheme.accent)
                .frame(width: 38, height: 38)
                .background(CoffeeTheme.accent.opacity(0.12), in: RoundedRectangle(cornerRadius: 11))
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.system(size: 13, weight: .semibold))
                Text(detail).font(.system(size: 10)).foregroundStyle(CoffeeTheme.muted)
            }
            Spacer(minLength: 4)
            Text(status)
                .font(.system(size: 8, weight: .bold))
                .tracking(0.6)
                .foregroundStyle(CoffeeTheme.accent)
        }
        .padding(13)
        .background(CoffeeTheme.panel, in: RoundedRectangle(cornerRadius: 15))
    }
}
