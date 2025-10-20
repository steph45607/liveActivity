//
//  IntentController.swift
//  Buster
//
//  Created by Stephanie Staniswinata on 19/10/25.
//

import AppIntents

struct IntentController: AppIntent {
    static var title =  LocalizedStringResource("Intent")
    static var desc =  LocalizedStringResource("Testing app intent")
//    to open app
//    static var openAppWhenRun: Bool = true
    
    func perform() async throws -> some IntentResult {
        print("test")
        return .result(value: "test")
    }
}
