// ==========================================================
// File: NewME/App/NewMEApp.swift
// ==========================================================

import SwiftUI
import SwiftData

#if canImport(FirebaseCore)
import FirebaseCore
#endif

@main
struct NewMEApp: App {
    // Toggle this when Firebase is fully wired (SPM + plist).
    private let enableFirebase: Bool = false

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            DiaryEntry.self,
            TimerSession.self,
            DecisionRecord.self
        ])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }()

    init() {
        if enableFirebase {
            #if canImport(FirebaseCore)
            FirebaseApp.configure()
            #endif
        }
    }

    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
        .modelContainer(sharedModelContainer)
    }
}
