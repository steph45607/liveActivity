//
//  ContentView.swift
//  Buster
//
//  Created by Stephanie Staniswinata on 19/10/25.
//

import SwiftUI
import ActivityKit

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Button("Start Live Activity") {
                startActivity()
            }
        }
        .padding()
    }

    func startActivity() {
        let attributes = TimeAttributes(name: "Stopwatch")
        let contentState = TimeAttributes.ContentState(startTime: Date(), isPaused: false)

        do {
            _ = try Activity.request(attributes: attributes, content: .init(state: contentState, staleDate: nil))
            print("Live Activity started!")
        } catch {
            print("Error starting Live Activity: \(error)")
        }
    }
}


#Preview {
    ContentView()
}
