//
//  TimerIntents.swift
//  Buster
//
//  Created by Stephanie Staniswinata on 19/10/25.
//
import AppIntents
import ActivityKit


@available(iOS 16.1, *)
struct PauseTimerIntent: LiveActivityIntent {
//    var value: Never?
    
    static var title: LocalizedStringResource = "Pause Timer"
    static var description = IntentDescription("Pauses the running Live Activity timer")

    func perform() async throws -> some IntentResult & ProvidesDialog {
        guard let activity = Activity<TimeAttributes>.activities.first else {
            return .result(dialog: "No active timer found.")
        }

        let updatedState = TimeAttributes.ContentState(startTime: nil, isPaused: true)
        await activity.update(using: updatedState)
        return .result(dialog: "Timer paused.")
    }
}

@available(iOS 16.1, *)
struct StopTimerIntent: LiveActivityIntent {
//    var value: Never?
    
    static var title: LocalizedStringResource = "Stop Timer"
    static var description = IntentDescription("Stops and ends the Live Activity timer")
    
    init(){}

    func perform() async throws -> some IntentResult & ProvidesDialog {
      
      if let activity = Activity<TimeAttributes>.activities.first {
        let endContent = TimeAttributes.ContentState(
          isPaused: true
        )
        await activity.end(ActivityContent(state: endContent, staleDate: nil), dismissalPolicy: .immediate)
      } else {
          return .result(dialog: "No active timer found")
      }
      
      return .result(dialog: "Timer stopped")
    }
}


@available(iOS 16.0, *)
struct StopTimer: LiveActivityIntent {
  static var title: LocalizedStringResource = "Stop Timer"
  

  
  init() {}

  
  func perform() async throws -> some IntentResult & ProvidesDialog {
    
    if let activity = Activity<TimeAttributes>.activities.first {
      let endContent = TimeAttributes.ContentState(
        isPaused: true
      )
      await activity.end(ActivityContent(state: endContent, staleDate: nil), dismissalPolicy: .immediate)
    } else {
        return .result(dialog: "No active timer found")
    }
    
    return .result(dialog: "Timer stopped")
  }
}

@available(iOS 16.0, *)
struct StartTimerIntent: LiveActivityIntent {
    static var title: LocalizedStringResource = "Start Timer"
    init() {}

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let attributes = TimeAttributes(name: "test")
        let contentState = TimeAttributes.ContentState(
            startTime: .now,
            isPaused: false
        )

        // ✅ Wrap contentState in ActivityContent
        _ = try Activity<TimeAttributes>.request(
            attributes: attributes,
            content: ActivityContent(state: contentState, staleDate: nil),
            pushType: nil
        )

        return .result(dialog: "⏱️ Timer started!")
    }
}
