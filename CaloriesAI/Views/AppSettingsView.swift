//
//  AppSettingsView.swift
//  CaloriesAI
//
//  Created by Noah McClung on 1/22/26.
//

import SwiftUI

struct AppSettingsView: View {
    @EnvironmentObject var settings: SettingsModel
    @State public var calorieGoal: String = ""
    @State public var isPresented: Bool = false
    @State public var isEditing: Bool
    @FocusState var isCalorieFeildFocused: Bool
    var onSave: () -> Void
    var onCancel: () -> Void
    var body: some View  {
        VStack {
            Form {
                Section("Cal goal") {
                    TextField("Calorie Goal", text: $calorieGoal)
                        .keyboardType(.numberPad)
                        .focused($isCalorieFeildFocused)
                }
                Section {
                    Button(role: .destructive) {
                        clearCalories()
                    } label: {
                        Text("Clear Today's Calories")
                    }
                }
            }
            .onChange(of: isCalorieFeildFocused){ focused in
                isEditing = focused
                isPresented = focused
                
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    if isPresented == true {
                        Button("Save") {
                            if let value = Int(calorieGoal) {
                                settings.calorieGoal = value
                                isCalorieFeildFocused = false
                                onSave()
                            }}
                        .disabled(Int(calorieGoal) == nil)
                    }
                        
                        
                }
            }
        }
        .onAppear {
            calorieGoal = String(settings.calorieGoal)
        }
        
        
    }
    func clearCalories() {
        settings.todaysCalories = 0
    }
    
}
