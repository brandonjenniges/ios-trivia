//
//  TriviaApp.swift
//  ios-trivia
//
//  Created by Brandon Jenniges on 3/14/26.
//

import SwiftUI

@main
struct TriviaApp: App {
    var body: some Scene {
        WindowGroup {
            QuizView()
                .preferredColorScheme(.dark)
        }
    }
}
