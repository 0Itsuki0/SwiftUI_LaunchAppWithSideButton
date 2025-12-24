//
//  ContentView.swift
//  LaunchAppWithSideButton
//
//  Created by Itsuki on 2025/12/03.
//

import SwiftUI
import AppIntents

struct ContentView: View {
    @Environment(AppManager.self) private var appManager
    var body: some View {
        @Bindable var appManager = appManager

        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Launch App With Side Button!")
                    .font(.headline)
                
                Text("""
                - Long Press on the side button
                - App launches
                - Navigate to the Voice Feature View automatically
                - Set `isRecording` to true. A flag to start some voice-based conversational functionality
                """)
                .foregroundStyle(.secondary)
                
                
                Button(action: {
                    appManager.route = .voiceFeature
                }, label: {
                    Text("Voice Feature View")
                })
            }
            .padding(.horizontal, 32)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.yellow.opacity(0.1))
            .navigationTitle("Main")
            .navigationDestination(item: $appManager.route, destination: { route in
                switch route {
                case .voiceFeature:
                    VoiceFeatureView()
                        .environment(appManager)
                }
            })

        }
    }
}

struct VoiceFeatureView: View {
    @Environment(AppManager.self) private var appManager

    var body: some View {
        @Bindable var appManager = appManager
        VStack {
            Toggle(isOn: $appManager.isRecording, label: {
                Text("Start Recording")
                    .font(.headline)
                Text("Dummy Voice-based Feature for demonstrating control from App intent!")
                Text("Please actually start recording or perform some voice-based conversational functionality when this variable is set to true!")
            })
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.yellow.opacity(0.1))
        .navigationTitle("Voice Feature")
        .onDisappear {
            appManager.isRecording = false
        }
    }
}


@AppIntent(schema: .assistant.activate)
struct ActivateAppIntent: AppIntent {
    
    static let supportedModes: IntentModes = .foreground
    
    static let title: LocalizedStringResource = "Open App"

    static let description = IntentDescription("Opens the app.")

    @Dependency
    private var appManager: AppManager

    @MainActor
    func perform() async throws -> some IntentResult {
        appManager.route = .voiceFeature
        appManager.isRecording = true
        return .result()
    }
}

@Observable
class AppManager {
    enum Route: Hashable {
        case voiceFeature
    }
    
    var route: Route? = nil
        
    // please actually start recording or perform some voice-based conversational functionality when this variable is set to true!
    var isRecording: Bool = false
}



#Preview {
    ContentView()
        .environment(AppManager())
}
