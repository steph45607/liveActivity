//
//  TimeAttributes.swift
//  Buster
//
//  Created by Stephanie Staniswinata on 19/10/25.
//

import ActivityKit
import Foundation

struct TimeAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var startTime: Date?
        var isPaused: Bool
    }

    var name: String
}
