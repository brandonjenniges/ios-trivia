//
//  QuizViewModel.swift
//  ios-trivia
//
//  Created by Brandon Jenniges on 3/14/26.
//

import Observation

@Observable
class QuizViewModel {
    private(set) var questions: [Question] = interviewQuestions.shuffled()
    private(set) var currentIndex: Int = 0
    private(set) var isShowingAnswer: Bool = false

    var currentQuestion: Question {
        questions[currentIndex]
    }

    var hasNext: Bool {
        currentIndex < questions.count - 1
    }

    var progress: String {
        "\(currentIndex + 1) / \(questions.count)"
    }

    func markCorrect() {
        advance()
    }

    func revealAnswer() {
        isShowingAnswer = true
    }

    func next() {
        advance()
    }

    private func advance() {
        isShowingAnswer = false
        if hasNext {
            currentIndex += 1
        }
    }
}
