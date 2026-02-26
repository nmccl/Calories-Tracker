//
//  AddCalorySheet.swift
//  CaloriesAI
//
//  Created by Noah McClung on 1/22/26.
//
import SwiftUI

struct AddCaloriesSheet: View {
    @Binding var inputCalories: String
    @FocusState private var isInputFocused: Bool
    var onSave: () -> Void
    var onCancel: () -> Void
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Add Calories") {
                    TextField("Calories", text: $inputCalories)
                        .keyboardType(.numberPad)
                        .focused($isInputFocused)
                }
            }
            .navigationTitle("New Entry")
            .onAppear { isInputFocused = true }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isInputFocused = false
                        onCancel()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        isInputFocused = false
                        onSave()
                    }
                    .disabled(Int(inputCalories) == nil)
                }
            }
        }
    }
}
