//
//  QuizBrain.swift
//  
//
//  Created by Uriel Villalobos on 07/05/26.
//  Copyright © 2026 The App Brewery. All rights reserved.
//
import Foundation

struct QuizBrain{
    //matriz 2D de preguntas y su respuesta
    let quiz = [
        Question(q: "Which is the largest organ in the human body?", a: ["Heart", "Skin", "Large Intestine"], correctAnswer: "Skin"),
        Question(q: "Five dollars is worth how many nickels?", a: ["25", "50", "100"], correctAnswer: "100"),
        Question(q: "What do the letters in the GMT time zone stand for?", a: ["Global Meridian Time", "Greenwich Mean Time", "General Median Time"], correctAnswer: "Greenwich Mean Time"),
        Question(q: "What is the French word for 'hat'?", a: ["Chapeau", "Écharpe", "Bonnet"], correctAnswer: "Chapeau"),
        Question(q: "In past times, what would a gentleman keep in his fob pocket?", a: ["Notebook", "Handkerchief", "Watch"], correctAnswer: "Watch"),
        Question(q: "How would one say goodbye in Spanish?", a: ["Au Revoir", "Adiós", "Salir"], correctAnswer: "Adiós"),
        Question(q: "Which of these colours is NOT featured in the logo for Google?", a: ["Green", "Orange", "Blue"], correctAnswer: "Orange"),
        Question(q: "What alcoholic drink is made from molasses?", a: ["Rum", "Whisky", "Gin"], correctAnswer: "Rum"),
        Question(q: "What type of animal was Harambe?", a: ["Panda", "Gorilla", "Crocodile"], correctAnswer: "Gorilla"),
        Question(q: "Where is Tasmania located?", a: ["Indonesia", "Australia", "Scotland"], correctAnswer: "Australia")
        
    ]
    
    // variable para guardar el consecutivo de la pregunta mediante una función de archivo Question
    var questionNumber = 0
    
    // variable para guardar el puntaje del usuario
    var score = 0
    
    
    //función para revisar y enviar respuesta de usuario, userAnswer es una instancia exterior que viene del archivo ViewController
    mutating func checkAnswer(_ userAnswer: String) -> Bool {
        
        if userAnswer == quiz[questionNumber].correctAnswer {
            score += 1
            return true
        }else{
            return false
        }
        
    }
    //función para suministrar la pregunta en turno
    func getQuestionText() -> String {
        return quiz[questionNumber].text
        
    }
    func getAnswerText() -> [String] {
        return quiz[questionNumber].answers
    }
    
    // Función para regresar el porcentaje para la barra de progreso
    func getProgress() -> Float {
        let progress = Float(questionNumber+1) / Float(quiz.count)
        return progress
    }
    
    // Función para avanzar a la siguiente pregunta y cuando sea mayor no rompa el programa y regrese a la pregunta inicial
    mutating func nextQuestion(){
        //condicional para avanzar o regresar a la pregunta cero
        if questionNumber + 1 < quiz.count{
            questionNumber += 1
        }else{
            questionNumber = 0
            score = 0
        }
        
    }
    
    func getQuestionCount () -> Int {
        return quiz.count
    }
    
    func getScore() -> Int {
        return score
    }
    
    func getCurrentQuestion() -> Int {
        return questionNumber + 1
    }
   
}

