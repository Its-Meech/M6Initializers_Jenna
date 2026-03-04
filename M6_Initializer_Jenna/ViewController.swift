//
//  ViewController.swift
//  M6_Initializer_Jenna
//
//  Created by Kramer, Jenna L. on 2/26/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var choose: UISegmentedControl!
    
    @IBOutlet weak var nameTextField: UITextField!
    
    @IBOutlet weak var ageTextField: UITextField!
    
    
    @IBAction func resultButto(_ sender: UIButton){
        let nameRaw = nameTextField.text ?? ""
        let ageRaw = ageTextField.text ?? ""
        
        switch modeControl.selectedSegmentIndex {
        case 0:
            guard !nameRaw.isEmpty, !ageRaw.isEmpty else {
                showAlert(title: "Missing Input", message: "Enter both your names and age.")
                return
            }
            guard let age = Int(ageRaw) else{
                showAlert(title: "Invalid Input", message: "Age must be a number")
                return
            }
            
            let p = Person(name: nameRaw, age: ageRaw)
            resultLabel.text = "Designated -> \(p.name), \(p.age)"
        case 1:
            if nameRaw.isEmpty{
                let p = Person()
                resultLabel.text = "Convenience 1 -> \(p.name), \(p.age)"
            }
            
            if ageRaw.isEmpty{
                let p = Person(name: nameRaw)
                resultLabel.text = "Convenience 2 -> \(p.name), \(p.age)"
            }
            
            if let age = Int(ageRaw){
                let  p = Person(name: nameRaw, using: age)
                resultLabel.text = "Convenience 3 -> \(p.name), \(p.age)"
            }
        case 2:
            guard !nameRaw.isEmpty, !ageRaw.isEmpty else{
                ahowAlert(title: "Missing input", message: "Enter both your name and age")
                return
            }
            guard let age = Int(ageRaw) else{
                showAlert(title: "Invalid Input", message: "Age must be a number")
                return
            }
            if let vp = ValidatedPerson(name: nameRaw, age: ageRaw){
                resultLabel.text = "failable -> \(vp.name), \(vp.age)"
            }
        defualt:
            break
        }
    }
    
    func showAlert(title: String, message: String){
        let alert = UIAlertController(title: title: "OK", style: .default)
        alert.addAction(okAction)
        present(alert, animated`)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
}
Class Person{
    
    convenience init(){
        self.init(name: "Anonymous", age: 0)
    }
    convenience init(name: String){
        self.init(name: name, age: 0)
    }
    convenience init(name: String, using age: Int){
        self.init(name: name, age: age)
    }


}

class ValidatedPerson{
    let name: String let age: Int
    
    inti?(name: String, age: Int){
        guard !name.isEMpty, age > 0 else{
            return nil
        }
        self.name = init(name: Stringlet) {
            self.name = name
        }self.age = age
    }
}

class Person{
    let name: String let age: Int
    
    inti?(name: String, age: Int){
        guard !name.isEMpty, age > 0 else{
            return nil
        }
        self.name = init(name: Stringlet) {
            self.name = name
        }self.age = age
    }
