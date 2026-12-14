import SwiftUI

private enum CoffeeTheme {
    static let background = Color.black
    static let panel = Color(red: 0.105, green: 0.105, blue: 0.115)
    static let accent = Color(red: 0.72, green: 0.55, blue: 0.36)
    static let muted = Color.white.opacity(0.58)
    static let terminal = Color(red: 0.78, green: 0.80, blue: 0.78)
}

struct ContentView: View {
    @State private var sessionStarted = false
    @State private var logLines = [
        "BADSNOW_QUERY • private research build",
        "iOS security research workspace",
        "Scope: app-owned container only",
        "No system or third-party access attempted.",
        "",
        "Waiting for user action..."
    ]

    var body: some View {
        ZStack {
            CoffeeTheme.background.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 0) {
                header
                Text(sessionStarted ? "Session active" : "Starting...")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.9))
                    .padding(.top, 22)
                    .padding(.bottom, 14)

                Button(action: startSession) {
                    Text(sessionStarted ? "Session started" : "Start")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(sessionStarted ? CoffeeTheme.muted : .white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(CoffeeTheme.panel, in: RoundedRectangle(cornerRadius: 13))
                }
                .buttonStyle(.plain)
                .disabled(sessionStarted)

                console
                    .padding(.top, 16)

                Spacer(minLength: 18)

                HStack {
                    Label("iPhone 12", systemImage: "iphone")
                    Spacer()
                    Text("iOS 27.0 • V1.0")
                }
                .font(.system(size: 10, weight: .medium, design: .monospaced))
                .foregroundStyle(CoffeeTheme.muted)
                .padding(.bottom, 12)
            }
            .padding(.horizontal, 22)
            .padding(.top, 18)
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("BADSNOW_QUERY")
                .font(.system(size: 29, weight: .medium, design: .rounded))
                .tracking(-0.7)
                .foregroundStyle(.white)
            Text("PRIVATE iOS SECURITY RESEARCH")
                .font(.system(size: 9, weight: .bold, design: .monospaced))
                .tracking(2.0)
                .foregroundStyle(CoffeeTheme.muted)
        }
        .padding(.top, 14)
    }

    private var console: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("SESSION CONSOLE")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .tracking(1.4)
                    .foregroundStyle(CoffeeTheme.muted)
                Spacer()
                Circle()
                    .fill(sessionStarted ? Color.green : Color.orange)
                    .frame(width: 6, height: 6)
                Text(sessionStarted ? "ACTIVE" : "IDLE")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .foregroundStyle(CoffeeTheme.muted)
            }
            .padding(.bottom, 12)

            ScrollView {
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(Array(logLines.enumerated()), id: \.offset) { _, line in
                        Text(line.isEmpty ? " " : line)
                            .font(.system(size: 10, weight: .medium, design: .monospaced))
                            .foregroundStyle(CoffeeTheme.terminal)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .textSelection(.enabled)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(minHeight: 250, maxHeight: 390)
        }
        .padding(15)
        .background(CoffeeTheme.panel, in: RoundedRectangle(cornerRadius: 15))
    }

    private func startSession() {
        sessionStarted = true
        logLines.append(contentsOf: [
            "",
            "[OK] Local research session opened.",
            "[INFO] Device and app metadata view is ready.",
            "[SAFE] No exploit or privilege-escalation code was run.",
            "[READY] Record observations in the project evidence notes."
        ])
    }
}
