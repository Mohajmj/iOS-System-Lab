
import Foundation

enum EngineCategory: String, CaseIterable, Codable {
    case standard = "Standard"
    case jailbreak = "Jailbreak"
}

enum EngineAccess: String, Codable {
    case available
    case restricted
    case requiresImport
    case requiresJailbreak
    case planned
}

struct EngineDefinition: Identifiable, Codable {
    let id: String
    let name: String
    let category: EngineCategory
    let description: String
    let access: EngineAccess
    let dataSources: [String]
}

enum EngineCatalog {

    static let all: [EngineDefinition] = [

        // MARK: - Standard Engines

        .init(
            id: "system-search",
            name: "System Search",
            category: .standard,
            description: "Search system information and diagnostics.",
            access: .available,
            dataSources: ["ProcessInfo", "UIDevice"]
        ),

        .init(
            id: "app-search",
            name: "App Search",
            category: .standard,
            description: "Inspect available application metadata.",
            access: .available,
            dataSources: ["Application Bundle"]
        ),

        .init(
            id: "file-search",
            name: "File Search",
            category: .standard,
            description: "Search files accessible to this application.",
            access: .available,
            dataSources: ["FileManager", "Document Picker"]
        ),

        .init(
            id: "crash-search",
            name: "Crash Search",
            category: .standard,
            description: "Analyze imported crash and diagnostic logs.",
            access: .requiresImport,
            dataSources: ["Imported Crash Logs"]
        ),

        .init(
            id: "network-search",
            name: "Network Search",
            category: .standard,
            description: "Inspect available network configuration.",
            access: .available,
            dataSources: ["System Network APIs"]
        ),

        .init(
            id: "security-search",
            name: "Security Search",
            category: .standard,
            description: "Analyze security configuration and imported reports.",
            access: .available,
            dataSources: ["Security Framework", "Imported Reports"]
        ),

        .init(
            id: "kernel-search",
            name: "Kernel Search",
            category: .standard,
            description: "Search and analyze imported kernel artifacts.",
            access: .requiresImport,
            dataSources: ["Imported Kernel Files"]
        ),

        .init(
            id: "firmware-search",
            name: "Firmware Search",
            category: .standard,
            description: "Inspect firmware files and metadata.",
            access: .requiresImport,
            dataSources: ["Imported Firmware"]
        ),

        // MARK: - Jailbreak Research Engines

        .init(
            id: "system-explorer",
            name: "System Explorer",
            category: .jailbreak,
            description: "Explore extended system resources.",
            access: .requiresJailbreak,
            dataSources: ["Extended System Access"]
        ),

        .init(
            id: "app-explorer",
            name: "App Explorer",
            category: .jailbreak,
            description: "Explore application containers.",
            access: .requiresJailbreak,
            dataSources: ["Application Containers"]
        ),

        .init(
            id: "process-explorer",
            name: "Process Explorer",
            category: .jailbreak,
            description: "Research process information and activity.",
            access: .restricted,
            dataSources: ["Permitted Process APIs"]
        ),

        .init(
            id: "memory-analyzer",
            name: "Memory Analyzer",
            category: .jailbreak,
            description: "Analyze accessible process memory.",
            access: .restricted,
            dataSources: ["Permitted Memory APIs"]
        ),

        .init(
            id: "kernel-research",
            name: "Kernel Research",
            category: .jailbreak,
            description: "Research imported kernel structures and artifacts.",
            access: .requiresImport,
            dataSources: ["Kernel Dumps", "Research Files"]
        ),

        .init(
            id: "tweak-analyzer",
            name: "Tweak Analyzer",
            category: .jailbreak,
            description: "Inspect imported tweak packages and metadata.",
            access: .requiresImport,
            dataSources: ["Debian Packages", "Tweak Metadata"]
        ),

        .init(
            id: "security-research",
            name: "Security Research",
            category: .jailbreak,
            description: "Perform advanced security artifact research.",
            access: .requiresJailbreak,
            dataSources: ["Extended Security Artifacts"]
        ),

        .init(
            id: "filesystem-explorer",
            name: "File System Explorer",
            category: .jailbreak,
            description: "Explore extended file system locations.",
            access: .requiresJailbreak,
            dataSources: ["Extended File System"]
        )
    ]

    static func find(_ id: String) -> EngineDefinition? {
        all.first { $0.id == id }
    }

    static func engines(in category: EngineCategory) -> [EngineDefinition] {
        all.filter { $0.category == category }
    }

    static var totalCount: Int {
        all.count
    }
}
