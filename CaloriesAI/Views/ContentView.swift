//
//  ContentView.swift
//  CaloriesAI
//
//  Created by Noah McClung on 1/14/26.
//

import SwiftUI
import Combine
import Foundation

class HistoryModel: ObservableObject {
    @Published var entries: [CalorieEntry] = []

    struct CalorieEntry: Identifiable {
        let id = UUID()
        let date: Date
        let calories: Int
    }
}

enum ColorSchemeOption: String, CaseIterable, Identifiable {
    case system
    case light
    case dark
    var id: String { rawValue }
    var displayName: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }
    var scheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

class SettingsModel: ObservableObject {
    @Published var calorieGoal: Int = 0
    @Published var todaysCalories: Int = 0
    @Published var inputCalories: String = ""
    @Published var preferredScheme: ColorSchemeOption = .system
}

struct ContentView: View {
    @StateObject private var settings = SettingsModel()
    @StateObject private var history = HistoryModel()
    
    var body: some View {
        TabView {
            // Home tab
            NavigationStack {
                HomeView()
                    .environmentObject(settings)
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }

            // History tab
            NavigationStack {
                HistoryView()
                    .environmentObject(history)
            }
            .tabItem {
                Label("History", systemImage: "clock")
            }

            // Settings tab
            NavigationStack {
                SettingsView()
                    .environmentObject(settings)
                    //.navigationTitle("Settings")
            }
            .tabItem {
                Label("Settings", systemImage: "gear")
            }
        }
        .background(
            ZStack {
                LinearGradient(colors: [.blue.opacity(0.25), .purple.opacity(0.25)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                    .blur(radius: 30)
                Color.clear.background(.ultraThinMaterial)
                    .ignoresSafeArea()
            }
        )
        .preferredColorScheme(settings.preferredScheme.scheme)
    }
}
#Preview {
    ContentView()
}



    
    
    
    
    




