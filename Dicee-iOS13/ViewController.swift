//
//  ViewController.swift
//  Dicee-iOS13
//
//  Created by Angela Yu on 11/06/2019.
//  Copyright © 2019 London App Brewery. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var diceImageView1: UIImageView!
    @IBOutlet weak var diceImageView2: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // WHO          WHAT =  VALUE
        // diceImageView2.image = UIImage(named: "DiceThree")
        // diceImageView1.image = UIImage(named: "DiceSix")
        // diceImageView2.alpha = 1.0
        // diceImageView1.alpha = 0.5
    }
    
    
    
    var leftDiceNumber = 0
    var rigthDiceNumber = 5
    
    @IBAction func rollButtonPressed(_ sender: UIButton) {
        // print("Button got tapped.")
        // diceImageView2.image = UIImage(named: "DiceFour")
        // diceImageView1.image = UIImage(named: "DiceFour")
        // let randomNumber = Int.random(in: 0...5)
        // let randomNumber2 = Int.random(in: 0...5)
        let diceImagesArray: [UIImage?] = [
            UIImage(named: "DiceOne"),
            UIImage(named: "DiceTwo"),
            UIImage(named: "DiceThree"),
            UIImage(named: "DiceFour"),
            UIImage(named: "DiceFive"),
            UIImage(named: "DiceSix")
        ]
        
        // ==========   LEFT DICE   ========== //
        print("leftDiceNumber at beginig = \(leftDiceNumber)")
        // diceImageView1.image = diceImages[leftDiceNumber]
        leftDiceNumber += 1
        // diceImageView1.image = diceImagesArray[randomNumber]
        diceImageView1.image = diceImagesArray.randomElement() as? UIImage
        print("leftDiceNumber at the end = \(leftDiceNumber)")
        
        // ==========   RIGHT DICE   ========== //
        // diceImageView2.image = diceImagesArray[randomNumber2]
        diceImageView2.image = diceImagesArray.randomElement() as? UIImage
        rigthDiceNumber -= 1
        
        print("Random number:", Int.random(in: 1...10))
    }


}

