////
////  TimerView.swift
////  Buster
////
////  Created by Stephanie Staniswinata on 19/10/25.
////
//
//import Foundation
//import SwiftUI
//import ActivityKit
//
//struct TimerView: View {
//    @State private var activity: Activity<TimeAttributes>? = nil
//    
//    @State private var startDate: Date?
//    @State private var pausedDate: Date?
//    @State private var totalElapsed: TimeInterval = 0
//    @State private var isAnimationPaused = true
//    @State private var showResult = false
//    @State private var showContinuePrompt = false
//    
//    // user input
//    @State private var inputHours: String = ""
//    @State private var inputMinutes: String = ""
//    @State private var inputSeconds: String = ""
//    @State private var targetSeconds: TimeInterval? = nil
//    
//    // internal tracking
//    @State private var nextTriggerTime: TimeInterval? = nil
//    @State private var timer: Timer? = nil
//    
//    func startTimer() {
//        if startDate == nil {
//            // starting fresh
//            startDate = .now
//            pausedDate = nil
//            totalElapsed = 0
//            if let targetSeconds = targetSeconds {
//                nextTriggerTime = targetSeconds
//            }
//        } else if let pausedDate {
//            // resuming from pause
//            let pausedDuration = Date.now.timeIntervalSince(pausedDate)
//            startDate = startDate?.addingTimeInterval(pausedDuration)
//        }
//        
//        isAnimationPaused = false
//        let attributes = TimeAttributes()
//        let state = TimeAttributes.ContentState(startDate: .now)
//        activity = try? Activity<TimeAttributes>.request(attributes: attributes, contentState: state, pushType: nil)
//        startCheckingTimer()
//    }
//    
//    func pauseTimer() {
//        guard !isAnimationPaused else { return }
//        pausedDate = .now
//        stopCheckingTimer()
//        isAnimationPaused = true
//    }
//    
//    func stopTimer() {
//        guard let startDate else { return }
//        
//        let endTime = pausedDate ?? Date.now
//        totalElapsed = endTime.timeIntervalSince(startDate)
//        
//        let originalStartDate = startDate // keep a copy before nil
//        
//        self.startDate = nil
//        pausedDate = nil
//        stopCheckingTimer()
//        isAnimationPaused = true
//        showResult = true
//        
//        let state = TimeAttributes.ContentState(startDate: originalStartDate)
//        Task {
//            let content = ActivityContent(state: state, staleDate: nil)
//            await activity?.end(content, dismissalPolicy: .immediate)
//        }
//    }
//
//    
//    func startCheckingTimer() {
//        stopCheckingTimer() // cancel any existing timer
//        timer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { _ in
//            guard let startDate = startDate else { return }
//            let elapsed = Date.now.timeIntervalSince(startDate)
//            if let nextTriggerTime = nextTriggerTime, elapsed >= nextTriggerTime {
//                pauseTimer() // ✅ auto-pause at each interval
//                showContinuePrompt = true
//            }
//        }
//    }
//    
//    func stopCheckingTimer() {
//        timer?.invalidate()
//        timer = nil
//    }
//    
//    var body: some View {
//        VStack(spacing: 20) {
//            
//            // Timer display
//            Group {
//                if let startDate {
//                    if isAnimationPaused {
//                        Text(pausedDate ?? .now, format: .stopwatch(startingAt: startDate))
//                    } else {
//                        Text(TimeDataSource<Date>.currentDate, format: .stopwatch(startingAt: startDate))
//                    }
//                } else {
//                    Text("00:00.00")
//                }
//            }
//            .font(.system(size: 40, weight: .bold, design: .monospaced))
//            
//            // Input field for stop interval
//            VStack {
//                Text("Stop every:")
//                HStack {
//                    VStack {
//                        TextField("h", text: $inputHours)
//                            .keyboardType(.numberPad)
//                            .textFieldStyle(.roundedBorder)
//                            .frame(width: 50)
//                        Text("hours")
//                            .font(.caption)
//                    }
//                    VStack {
//                        TextField("m", text: $inputMinutes)
//                            .keyboardType(.numberPad)
//                            .textFieldStyle(.roundedBorder)
//                            .frame(width: 50)
//                        Text("mins")
//                            .font(.caption)
//                    }
//                    VStack {
//                        TextField("s", text: $inputSeconds)
//                            .keyboardType(.numberPad)
//                            .textFieldStyle(.roundedBorder)
//                            .frame(width: 50)
//                        Text("secs")
//                            .font(.caption)
//                    }
//                    Button("Set") {
//                        let hours = TimeInterval(inputHours) ?? 0
//                        let minutes = TimeInterval(inputMinutes) ?? 0
//                        let seconds = TimeInterval(inputSeconds) ?? 0
//                        let total = hours * 3600 + minutes * 60 + seconds
//                        if total > 0 {
//                            targetSeconds = total
//                            nextTriggerTime = total
//                        }
//                    }
//                    .buttonStyle(.bordered)
//                    .tint(.orange)
//                }
//            }
//            
//            // Buttons
//            HStack {
//                Button("Start") {
//                    startTimer()
//                }
//                .buttonStyle(.bordered)
//                .tint(.green)
//                .disabled(!isAnimationPaused && startDate != nil)
//                
//                Button("Pause") {
//                    pauseTimer()
//                }
//                .buttonStyle(.bordered)
//                .tint(.blue)
//                .disabled(isAnimationPaused || startDate == nil)
//                
//                Button("Stop") {
//                    stopTimer()
//                }
//                .buttonStyle(.borderedProminent)
//                .tint(.red)
//                .disabled(startDate == nil)
//            }
//        }
//        .padding()
//        .alert("Time’s Up!", isPresented: $showContinuePrompt) {
//            Button("Continue") {
//                if let target = targetSeconds, let next = nextTriggerTime {
//                    // ✅ schedule next multiple (3, 6, 9, …)
//                    self.nextTriggerTime = next + target
//                }
//                startTimer()
//            }
//            Button("Stop", role: .destructive) {
//                stopTimer()
//            }
//        } message: {
//            Text("You’ve reached \(Int(nextTriggerTime ?? 0)) seconds. Continue or stop?")
//        }
//        .alert("Timer Stopped", isPresented: $showResult) {
//            Button("OK", role: .cancel) {}
//        } message: {
//            Text("Total time elapsed: \(formatTime(totalElapsed))")
//        }
//    }
//    
//    // helper
//    func formatTime(_ time: TimeInterval) -> String {
//        let minutes = Int(time) / 60
//        let seconds = Int(time) % 60
//        let milliseconds = Int((time - floor(time)) * 100)
//        return String(format: "%02d:%02d.%02d", minutes, seconds, milliseconds)
//    }
//}
//
//#Preview {
//    TimerView()
//}
