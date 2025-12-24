//
//  LaunchAppWithSideButtonApp.swift
//  LaunchAppWithSideButton
//
//  Created by Itsuki on 2025/12/03.
//

import SwiftUI
import AppIntents

@main
struct LaunchAppWithSideButtonApp: App {
    private let appManager: AppManager
    init() {
        let appManager = AppManager()
        AppDependencyManager.shared.add(dependency: appManager)
        self.appManager = appManager
        
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(self.appManager)
        }
    }
}
