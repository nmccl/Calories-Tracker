//
//  HistoryView.swift
//  CaloriesAI
//
//  Created by Noah McClung on 1/22/26.
//
import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var history: HistoryModel
    @State private var noHistory = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("History")
                .font(.system(size: 38, weight: .heavy))
                .padding(.top, 32)
                .padding(.leading, 30)
                .padding(.bottom, 1)

            if history.entries.isEmpty {
                ZStack {
                    Color.clear
                    VStack(spacing: 8) {
                        Text("No history")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            } else {
                List(history.entries) { entry in
                    HStack {
                        Text(entry.date.formatted(date: .abbreviated, time: .omitted))
                        Spacer()
                        Text("\(entry.calories) kcal")
                            .font(.body.monospacedDigit())
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
    }
        
}

