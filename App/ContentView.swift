import SwiftUI
import UIKit

private enum CoffeeTheme {
    static let background = Color.black
    static let panel = Color(red: 0.105, green: 0.105, blue: 0.115)
    static let muted = Color.white.opacity(0.58)
    static let terminal = Color(red: 0.78, green: 0.80, blue: 0.78)
}

struct ContentView: View {
    @State private var sessionStarted = false
    @State private var checksCompleted = false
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
                Text(sessionStarted ? (checksCompleted ? "Checks completed" : "Session active") : "Ready")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.9))
                    .padding(.top, 22)
                    .padding(.bottom, 14)

                Button(action: startSession) {
                    Text(sessionStarted ? "Run again" : "Start safe checks")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(CoffeeTheme.panel, in: RoundedRectangle(cornerRadius: 13))
                }
                .buttonStyle(.plain)

                console
                    .padding(.top, 16)

                Spacer(minLength: 18)

                HStack {
                    Label(UIDevice.current.model, systemImage: "iphone")
                    Spacer()
                    Text("iOS \(UIDevice.current.systemVersion) • V1.1")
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

    private func appendLog(_ message: String) {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss.SSS"
        logLines.append("[\(formatter.string(from: Date()))] \(message)")
    }

    private func startSession() {
        sessionStarted = true
        checksCompleted = false
        appendLog("SESSION: local research session opened")
        appendLog("DEVICE: \(UIDevice.current.model), iOS \(UIDevice.current.systemVersion)")
        let bundle = Bundle.main
        let appIdentifier = bundle.bundleIdentifier ?? "unknown"
        let appVersion = bundle.infoDictionary?["CFBundleShortVersionString"] as? String ?? "unknown"
        let appBuild = bundle.infoDictionary?["CFBundleVersion"] as? String ?? "unknown"
        appendLog("APP: \(appIdentifier) v\(appVersion) (\(appBuild))")
        appendLog("SCOPE: app-owned container metadata and Documents only")
        runOwnedContainerCheck()
        checksCompleted = true
        appendLog("SUMMARY: safe local checks finished")
        appendLog("LIMIT: no exploit, sandbox escape, reboot, or privilege escalation was attempted")
    }

    private func runOwnedContainerCheck() {
        let fileManager = FileManager.default
        guard let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else {
            appendLog("[FAIL] Could not resolve this app's Documents directory")
            return
        }

        let homeURL = URL(fileURLWithPath: NSHomeDirectory(), isDirectory: true).standardizedFileURL
        let libraryURL = fileManager.urls(for: .libraryDirectory, in: .userDomainMask).first?.standardizedFileURL
        let temporaryURL = URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true).standardizedFileURL
        func isInside(_ child: URL, _ parent: URL) -> Bool {
            let childPath = child.standardizedFileURL.path
            let parentPath = parent.standardizedFileURL.path.hasSuffix("/") ? parent.standardizedFileURL.path : parent.standardizedFileURL.path + "/"
            return childPath == parent.standardizedFileURL.path || childPath.hasPrefix(parentPath)
        }
        appendLog("[INFO] App container root: path withheld")
        appendLog("[CHECK] Documents belongs to app container: \(isInside(documentsURL, homeURL) ? "PASS" : "FAIL")")
        if let libraryURL = libraryURL {
            appendLog("[CHECK] Library belongs to app container: \(isInside(libraryURL, homeURL) ? "PASS" : "FAIL")")
        }
        appendLog("[CHECK] Temporary directory belongs to app container: \(isInside(temporaryURL, homeURL) ? "PASS" : "FAIL")")

        let testDirectory = documentsURL.appendingPathComponent("BADSNOW_Evidence", isDirectory: true)
        let markerURL = testDirectory.appendingPathComponent("sandbox-marker.txt")
        let marker = "BADSNOW_QUERY_SANDBOX_TEST_V1"

        do {
            try fileManager.createDirectory(at: testDirectory, withIntermediateDirectories: true)
            appendLog("[OK] Created test folder inside app-owned Documents")

            try Data(marker.utf8).write(to: markerURL, options: .atomic)
            appendLog("[OK] Wrote marker file inside app-owned container")

            let readBack = try String(contentsOf: markerURL, encoding: .utf8)
            guard readBack == marker else {
                appendLog("[FAIL] Marker read-back did not match")
                try? fileManager.removeItem(at: testDirectory)
                return
            }
            appendLog("[PASS] Read-back matched exactly")

            let attributes = try fileManager.attributesOfItem(atPath: markerURL.path)
            let byteCount = attributes[.size] as? NSNumber ?? 0
            appendLog("[INFO] Marker size: \(byteCount) bytes")
            let protection = attributes[.protectionKey].map { String(describing: $0) } ?? "unavailable"
            appendLog("[INFO] Marker file-protection attribute: \(protection)")

            try fileManager.removeItem(at: testDirectory)
            appendLog("[PASS] Test files cleaned up")
            appendLog("[RESULT] App-owned container read/write test passed")
        } catch {
            appendLog("[FAIL] App-owned container test: \(error.localizedDescription)")
            try? fileManager.removeItem(at: testDirectory)
        }
    }
}
