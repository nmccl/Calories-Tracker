//
//  HomeView.swift
//  CaloriesAI
//
//  Created by Noah McClung on 1/22/26.
//
import SwiftUI


struct HomeView: View {
    @EnvironmentObject var settings: SettingsModel
    @Environment(\.colorScheme) private var colorScheme
    @State private var isPresentingAddCalories = false
    @State private var inputCalories: String = ""
    @State private var date = Date()
    var body: some View {
        VStack(alignment: .leading, spacing: 26) {
            // Inline header with title and action button
            HStack(alignment: .center) {
                VStack(alignment: .leading,) {
                    Text("Today's Stats")
                        .font(.system(size: 38, weight: .heavy))
                        .padding(.top, 20)
                        .padding(.leading, 10)
                        .padding(.bottom, 1)
                    Text("Today • \(date.formatted(.dateTime.weekday().month(.wide).day()))")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.leading, 15)
                        
                }
                
                    
                Spacer()
                Button {
                    isPresentingAddCalories = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title3)
                        .foregroundStyle(colorScheme == .dark ? .white : .black)
                        .frame(width: 32, height: 42)
                }
                .buttonStyle(.glass)
                .padding(.top, 20)
                .sheet(isPresented: $isPresentingAddCalories) {
                    AddCaloriesSheet(
                        inputCalories: $inputCalories,
                        onSave: {
                            if let value = Int(inputCalories) {
                                settings.todaysCalories += value
                            }
                            inputCalories = ""
                            isPresentingAddCalories = false
                        },
                        onCancel: {
                            inputCalories = ""
                            isPresentingAddCalories = false
                        }
                    )
                }
            }
            HStack {
                    VStack(alignment: .leading, spacing: 8) {
                
                            
                            Text("Calories")
                                .font(.caption).foregroundStyle(.secondary)
                        HStack {
                            Text("\(settings.todaysCalories) / \(settings.calorieGoal)")
                                .font(.system(size: 30, weight: .bold))
                            Text("kcal")
                                .padding(.top, 10)
                        }
                    }
                    Spacer()
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(Color(.secondarySystemBackground))
                )
                
                
                // Rest of Home content
                // ...
                
                Spacer()
            }
            .padding()
    }
}

