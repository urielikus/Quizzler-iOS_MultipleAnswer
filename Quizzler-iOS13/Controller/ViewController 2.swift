
//  ViewController 2.swift
//
//  Created by Uriel Villalobos on 08/05/26.
//  Copyright © 2026 The App Brewery. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    //private let swiftBetaImageView: UIImageView = {
//        let imageView = UIImageView()
//        imageView.image = UIImage(named: "1024")
//        imageView.translatesAutoresizingMaskIntoConstraints = false
//        return imageView
//    }()
    //view.backgroungImage  
    @IBOutlet weak var scoreLabel: UILabel! //etiqueta de puntuación
    @IBOutlet weak var questionLabel: UILabel! //etiqueta para mostrar pregunta
    @IBOutlet weak var progressBar: UIProgressView! //barra de progreso
    @IBOutlet weak var Button1: UIButton! //boton opción 1
    @IBOutlet weak var Button2: UIButton! //boton opción
    @IBOutlet weak var Button3: UIButton! //botón opción 3
    
    // Instancia para llamar QuizBrain
    var quizBrain = QuizBrain()
    
    //función para agregar lo que se ve al iniciar la app
    override func viewDidLoad() {
        super.viewDidLoad()
        
        updateUI()
    }
    
    @IBAction func answerButtonPressed(_ sender: UIButton) {
        //constante para guardar según respuesta de usuario. Sender.currentTitle se refiere al titulo mostrado en el boton
        let userAnswer = sender.currentTitle!
        
        // instancia para guardar respuesta correcta de usuario
        let userGotItRight = quizBrain.checkAnswer(userAnswer)
        
        //condicional para comparar respuesta usuario vs respuesta correcta, cambiar de color los botones según sea el caso de correcta/incorrecta
        if userGotItRight == true {
            sender.backgroundColor = UIColor.green
        }else{
            sender.backgroundColor = UIColor.red
        }
        
        quizBrain.nextQuestion()
        
        //delay para esperar 0.2 seg antes de actualizar el color de los botones
        Timer.scheduledTimer(
            timeInterval: 0.2, target:self,
            selector:#selector(updateUI ),
            userInfo: nil, repeats: false)
    }
        //función para actualizar texto en la etiqueta de pregunta, el color de los botones y progreso de la barra
        @objc func updateUI(){
            questionLabel.text = quizBrain.getQuestionText()
            
            //para que un botón muestre algún texto, se requiere setTitle, para esto creamos una instancia que toma el resultado de la función getAnswerText
            let answers = quizBrain.getAnswerText()
            Button1.setTitle(answers[0], for: .normal)
            Button2.setTitle(answers[1], for: .normal)
            Button3.setTitle(answers[2], for: .normal)
            
            progressBar.progress = quizBrain.getProgress()
            scoreLabel.text = "Score: \(quizBrain.getScore())/\(quizBrain.getQuestionCount())  Usted esta en la pregunta #\(Int(quizBrain.getCurrentQuestion()))"
            
            Button1.backgroundColor = UIColor.clear
            Button2.backgroundColor = UIColor.clear
            Button3.backgroundColor = UIColor.clear
        }
}

