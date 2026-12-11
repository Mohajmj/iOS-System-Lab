import SwiftUI

struct DashboardView: View {
    @State private var searchText = ""
    @State private var selectedCategory = "All"

    private let categories = ["All", "Standard", "Jailbreak"]

    private let engines: [LabEngine] = [
        .init(name: "System Search", detail: "System information and diagnostics", category: "Standard", icon: "cpu"),
        .init(name: "App Search", detail: "Application metadata analysis", category: "Standard", icon: "app"),
        .init(name: "File Search", detail: "File indexing and inspection", category: "Standard", icon: "folder"),
        .init(name: "Crash Search", detail: "Crash logs and diagnostics", category: "Standard", icon: "exclamationmark.triangle"),
        .init(name: "Network Search", detail: "Network configuration analysis", category: "Standard", icon: "network"),
        .init(name: "Security Search", detail: "Security configuration checks", category: "Standard", icon: "shield"),
        .init(name: "Kernel Search", detail: "Imported kernel data analysis", category: "Standard", icon: "terminal"),
        .init(name: "Firmware Search", detail: "Firmware metadata inspection", category: "Standard", icon: "shippingbox"),
        .init(name: "System Explorer", detail: "Advanced system exploration", category: "Jailbreak", icon: "gearshape.2"),
        .init(name: "App Explorer", detail: "Application container exploration", category: "Jailbreak", icon: "square.stack"),
        .init(name: "Process Explorer", detail: "Process information", category: "Jailbreak", icon: "point.3.connected.trianglepath.dotted"),
        .init(name: "Memory Analyzer", detail: "Memory diagnostics", category: "Jailbreak", icon: "memorychip"),
        .init(name: "Kernel Research", detail: "Kernel research tools", category: "Jailbreak", icon: "command"),
        .init(name: "Tweak Analyzer", detail: "Tweak compatibility analysis", category: "Jailbreak", icon: "puzzlepiece"),
        .init(name: "Security Research", detail: "Advanced security research", category: "Jailbreak", icon: "lock.shield"),
        .init(name: "File System Explorer", detail: "Extended file system inspection", category: "Jailbreak", icon: "externaldrive")
    ]

    private var filteredEngines: [LabEngine] {
        engines.filter {
            (selectedCategory == "All" || $0.category == selectedCategory) &&
            (searchText.isEmpty ||
             $0.name.localizedCaseInsensitiveContains(searchText) ||
             $0.detail.localizedCaseInsensitiveContains(searchText))
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    header
                    overview
                    searchBar
                    categoryPicker
                    engineList
                }
                .padding(20)
            }
            .background(Color(red: 0.035, green: 0.045, blue: 0.075))
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "waveform.path.ecg.rectangle")
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(.blue)

                Spacer()

                Text("LOCAL ANALYSIS")
                    .font(.system(size: 10, weight: .bold))
                    .tracking(1.5)
                    .foregroundStyle(.green)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
                    .background(.green.opacity(0.12))
                    .clipShape(Capsule())
            }

            Text("iOS System Lab")
                .font(.system(size: 30, weight: .bold))

            Text("Advanced iOS diagnostics and research")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var overview: some View {
        HStack(spacing: 12) {
            statistic(value: "16", title: "Engines", icon: "square.grid.2x2")
            statistic(value: "08", title: "Standard", icon: "cpu")
            statistic(value: "08", title: "Research", icon: "terminal")
        }
    }

    private func statistic(value: String, title: String, icon: String) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.blue)

            Text(value)
                .font(.system(size: 25, weight: .bold, design: .rounded))

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color.white.opacity(0.055))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.07), lineWidth: 1)
        }
    }

    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)

            TextField("Search all engines...", text: $searchText)
                .autocorrectionDisabled()
        }
        .padding(14)
        .background(Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var categoryPicker: some View {
        HStack(spacing: 8) {
            ForEach(categories, id: \.self) { category in
                Button {
                    selectedCategory = category
                } label: {
                    Text(category)
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 11)
                        .background(
                            selectedCategory == category
                            ? Color.blue.opacity(0.25)
                            : Color.white.opacity(0.045)
                        )
                        .foregroundStyle(
                            selectedCategory == category ? .blue : .secondary
                        )
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var engineList: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Analysis Engines")
                    .font(.title3.bold())

                Spacer()

                Text("\(filteredEngines.count) engines")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            ForEach(filteredEngines) { engine in
                HStack(spacing: 14) {
                    Image(systemName: engine.icon)
                        .font(.system(size: 19, weight: .medium))
                        .foregroundStyle(.blue)
                        .frame(width: 44, height: 44)
                        .background(.blue.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                    VStack(alignment: .leading, spacing: 5) {
                        Text(engine.name)
                            .font(.system(size: 15, weight: .semibold))

                        Text(engine.detail)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                    }

                    Spacer(minLength: 4)

                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.tertiary)
                }
                .padding(13)
                .background(Color.white.opacity(0.045))
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .overlay {
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(Color.white.opacity(0.055), lineWidth: 1)
                }
            }
        }
    }
}

private struct LabEngine: Identifiable {
    let name: String
    let detail: String
    let category: String
    let icon: String

    var id: String { name }
}
