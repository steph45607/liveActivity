////
////  BusterSessionLiveActivity.swift
////  BusterSession
////
////  Created by Stephanie Staniswinata on 19/10/25.
////
//
//import ActivityKit
//import WidgetKit
//import SwiftUI
//
//struct TimeAttributes: ActivityAttributes {
//    public typealias timeStatus = ContentState
//    
//    public struct ContentState: Codable, Hashable {
//        var startDate: Date?
//        var isAnimatedPaused: Bool
//        var totalElasped: TimeInterval
//        
//        init(startDate: Date? = nil, isAnimatedPaused: Bool = false, totalElasped: TimeInterval = 0) {
//            self.startDate = startDate
//            self.isAnimatedPaused = isAnimatedPaused
//            self.totalElasped = totalElasped
//        }
//    }
//}
//
//struct BusterSessionLiveActivity: Widget {
//    var body: some WidgetConfiguration {
//        ActivityConfiguration(for: TimeAttributes.self) { context in
//            VStack {
//                Text(context.state.startDate!, style: .timer)
//                    .frame(alignment: .trailing)
//                    .font(.largeTitle)
//            }
//            .activityBackgroundTint(Color.purple)
//            .activitySystemActionForegroundColor(Color.black)
//
//        } dynamicIsland: { context in
//            DynamicIsland {
//                DynamicIslandExpandedRegion(.leading) {
//                    Text("Leading")
//                }
//                DynamicIslandExpandedRegion(.trailing) {
//                    Text("Trailing")
//                }
//                DynamicIslandExpandedRegion(.bottom) {
//                    Text(context.state.startDate!, style: .timer)
//                        .frame(alignment: .trailing)
//                        .font(.largeTitle)
//                    // more content
//                }
//            } compactLeading: {
//                Text("L")
//            } compactTrailing: {
//                Text("T")
//            } minimal: {
//                Image(systemName: "clock.fill")
//            }
//            .widgetURL(URL(string: "http://www.apple.com"))
//            .keylineTint(Color.red)
//        }
//    }
//}
//
//extension TimeAttributes {
//    fileprivate static var preview: TimeAttributes {
//        TimeAttributes()
//    }
//}
//
//extension TimeAttributes.ContentState {
//    fileprivate static var nowState: TimeAttributes.ContentState {
//        TimeAttributes.ContentState(startDate: .now)
//     }
//     
////     fileprivate static var starEyes: BusterSessionAttributes.ContentState {
////         TimeAttributes.ContentState(emoji: "🤩")
////     }
//}
//
////#Preview("Notification", as: .content, using: TimeAttributes.preview) {
////   BusterSessionLiveActivity()
////} contentStates: {
////    TimeAttributes.ContentState.nowState
//////    TimeAttributes.ContentState.starEyes
////}
//
//struct LiveActivitiesPreviewProvider: PreviewProvider {
//    static let activityAttributes = TimeAttributes()
//    
//    static let state = TimeAttributes.ContentState(startDate: .now)
//    
//    static var previews: some View {
//        activityAttributes
//            .previewContext(state, viewKind: .dynamicIsland(.compact))
//            .previewDisplayName("Compact")
//        
//        activityAttributes
//            .previewContext(state, viewKind: .dynamicIsland(.expanded))
//            .previewDisplayName("Expanded")
//        
//        activityAttributes
//            .previewContext(state, viewKind: .content)
//            .previewDisplayName("Notification")
//        
//        activityAttributes
//            .previewContext(state, viewKind: .dynamicIsland(.minimal))
//            .previewDisplayName("Minimal")
//        
//    }
//}

import ActivityKit
import WidgetKit
import SwiftUI

struct TimerLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: TimeAttributes.self) { context in
            // Lock screen / Notification view
            VStack {
                if let startTime = context.state.startTime, !context.state.isPaused {
                    Text("⏱️ Running...")
                    Text(startTime, style: .timer)
                        .font(.system(size: 30, weight: .bold))
                } else if context.state.isPaused {
                    Text("⏸️ Paused")
                } else {
                    Text("Stopped")
                }
            }
            .padding()
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    if let startTime = context.state.startTime, !context.state.isPaused {
                        Text(startTime, style: .timer)
                            .font(.title2)
                    } else {
                        Text("⏸️ Paused")
                    }
                }

                DynamicIslandExpandedRegion(.bottom) {
                    HStack {
//                        Button(intent: PauseTimerIntent()) {
//                            Label("Pause", systemImage: "pause.fill")
//                        }
                        Button(intent: StopTimerIntent()) {
                            Label("Stop", systemImage: "stop.fill")
                        }
                    }
                    .buttonStyle(.borderedProminent)
                }
            } compactLeading: {
                Image(systemName: "stopwatch")
            } compactTrailing: {
//                Button(intent: PauseTimerIntent()) {
//                    Text(context.state.startTime!, style: .timer)
                Text("00:00")
                    .font(.largeTitle)
                    .frame(alignment: .trailing)
                    .hidden()
                    .overlay(alignment: .trailing) {
                        Text(context.state.startTime!, style: .timer)
                            .frame(alignment: .trailing)
                            .font(.largeTitle)
                    }
                    .frame(height: 50)
                    .padding(2)
//                        .font(.system(size: 30, weight: .bold))
//                }
            } minimal: {
                Image(systemName: "stopwatch")
            }
        }
    }
}
