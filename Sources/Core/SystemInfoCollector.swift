import Foundation
import UIKit

struct SystemInfoItem: Identifiable {
    let id: String
    let name: String
    let value: String
    let section: String
}

enum SystemInfoCollector {

    static func collect() -> [SystemInfoItem] {
        let process = ProcessInfo.processInfo
        let device = UIDevice.current
        let bundle = Bundle.main

        let appVersion =
            bundle.infoDictionary?["CFBundleShortVersionString"] as? String
            ?? "Unknown"

        let buildNumber =
            bundle.infoDictionary?["CFBundleVersion"] as? String
            ?? "Unknown"

        let memoryGB = Double(process.physicalMemory) / 1_073_741_824

        let uptime = formatUptime(process.systemUptime)

        let thermalState: String

        switch process.thermalState {
        case .nominal:
            thermalState = "Nominal"
        case .fair:
            thermalState = "Fair"
        case .serious:
            thermalState = "Serious"
        case .critical:
            thermalState = "Critical"
        @unknown default:
            thermalState = "Unknown"
        }

        return [
            .init(
                id: "device-type",
                name: "Device Type",
                value: device.model,
                section: "Device"
            ),
            .init(
                id: "system-version",
                name: "iOS Version",
                value: device.systemVersion,
                section: "System"
            ),
            .init(
                id: "operating-system",
                name: "Operating System",
                value: process.operatingSystemVersionString,
                section: "System"
            ),
            .init(
                id: "processor-count",
                name: "Active Processors",
                value: "\(process.activeProcessorCount)",
                section: "Hardware"
            ),
            .init(
                id: "physical-memory",
                name: "Physical Memory",
                value: String(format: "%.2f GB", memoryGB),
                section: "Hardware"
            ),
            .init(
                id: "system-uptime",
                name: "System Uptime",
                value: uptime,
                section: "Diagnostics"
            ),
            .init(
                id: "thermal-state",
                name: "Thermal State",
                value: thermalState,
                section: "Diagnostics"
            ),
            .init(
                id: "app-version",
                name: "App Version",
                value: appVersion,
                section: "Application"
            ),
            .init(
                id: "build-number",
                name: "Build Number",
                value: buildNumber,
                section: "Application"
            ),
            .init(
                id: "bundle-id",
                name: "Bundle Identifier",
                value: bundle.bundleIdentifier ?? "Unknown",
                section: "Application"
            )
        ]
    }

    private static func formatUptime(_ seconds: TimeInterval) -> String {
        let total = Int(seconds)
        let days = total / 86400
        let hours = (total % 86400) / 3600
        let minutes = (total % 3600) / 60

        return "\(days)d \(hours)h \(minutes)m"
    }
}
