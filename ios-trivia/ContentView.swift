//
//  ContentView.swift
//  ios-trivia
//
//  Created by Brandon Jenniges on 3/14/26.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = QuizViewModel()

    var body: some View {
        VStack(spacing: 0) {
            // Progress
            Text(viewModel.progress)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal)
                .padding(.top)

            // Card
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.secondarySystemBackground))

                VStack(alignment: .leading, spacing: 12) {
                    Text(viewModel.isShowingAnswer ? "Answer" : "Question")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.secondary)
                        .textCase(.uppercase)

                    Text(viewModel.isShowingAnswer ? viewModel.currentQuestion.answer : viewModel.currentQuestion.question)
                        .font(.title3)
                        .fontWeight(.medium)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding()
            .animation(.easeInOut(duration: 0.2), value: viewModel.isShowingAnswer)

            Spacer()

            // Actions
            if viewModel.isShowingAnswer {
                Button {
                    viewModel.next()
                } label: {
                    Label("Next Question", systemImage: "arrow.right")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(!viewModel.hasNext)
                .padding(.horizontal)
                .padding(.bottom, 32)
            } else {
                HStack(spacing: 24) {
                    // X — reveal answer
                    Button {
                        viewModel.revealAnswer()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.title2.weight(.bold))
                            .frame(width: 72, height: 72)
                            .background(Color.red.opacity(0.15))
                            .foregroundStyle(.red)
                            .clipShape(Circle())
                    }

                    // Checkmark — got it, move on
                    Button {
                        viewModel.markCorrect()
                    } label: {
                        Image(systemName: "checkmark")
                            .font(.title2.weight(.bold))
                            .frame(width: 72, height: 72)
                            .background(Color.green.opacity(0.15))
                            .foregroundStyle(.green)
                            .clipShape(Circle())
                    }
                    .disabled(!viewModel.hasNext)
                }
                .padding(.bottom, 48)
            }
        }
        .navigationTitle("iOS Interview Prep")
    }
}

#Preview {
    ContentView()
}
