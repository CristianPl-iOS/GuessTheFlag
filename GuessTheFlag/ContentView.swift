//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Cristian Plascencia on 27/06/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State var correctAnswer = Int.random(in: 0..<3)
    
    @State private var showScore = false
    @State private var scoreTitle: String = ""
    @State private var score: Int = 0
    @State private var chanses: Int = 0
    @State private var gameOver: Bool = false
    
    var body: some View {
        
        ZStack {
            
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3)
            ], center: .top, startRadius: 200, endRadius: 700)
            .ignoresSafeArea()
            
            VStack {
                
                Spacer()
                
                Text("Guess the flag")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                
                VStack(spacing: 15) {
                    
                    VStack() {
                        
                        Text("Tap the flag of:")
                            .foregroundStyle(.secondary)
                            .font(.subheadline.weight(.heavy))
                        
                        Text(countries[correctAnswer])
                            .font(.largeTitle.weight(.semibold))
                        
                    }// End VStack
                    .padding()
                    
                    ForEach(0...3, id: \.self) { number in
                        
                        Button {
                            flagTapped(number)
                        } label: {
                            Image(countries[number])
                            //                            .foregroundStyle(.white)
                                .clipShape(.capsule)
                                .shadow(radius: 8)
                        }
                        
                    }// End Foreach
                    
                } // End VStack
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                Spacer()
                Spacer()
                
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                
                Spacer()
            }// End VStack
            .padding()
            
        }// End ZStack
        .alert(scoreTitle, isPresented: $showScore) {
            Button("Continue", action: askQuestion)
        } message: {
            Text("Your score is \(score)")
        }
        .alert("Game Over", isPresented: $gameOver) {
            Button("Reset", action: askQuestion)
        } message: {
            Text("Your score is \(score)")
        }
        
    }// End body
    
    func flagTapped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct!"
            score += 1
        } else {
            scoreTitle = "Incorrect! Thats the flag of \(countries[number])"
        }
        handleChanses()
        showScore = true
    }
    
    func handleChanses() {
        chanses += 1
        if chanses >= 8 {
            gameOver = true
        }
    }
    
    func reset() {
        score = 0
        gameOver = false
        askQuestion()
    }
    
    func askQuestion() {
        self.countries = countries.shuffled()
        self.correctAnswer = Int.random(in: 0..<3)
    }
}

#Preview {
    ContentView()
}
