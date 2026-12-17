//
//  Functions.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/2/26.
//

import Playgrounds

#Playground {
    func add(a: Int, b: Int) -> Int {

    return a + b

    }

    print(add(a: 3, b: 5))
    //Example 1
    
    func printWelcome() {
        print("hello cohort 15")
    }
    printWelcome()
    
    //ex 2 1 parameter
    
    func greet(person: String) -> String {
        let greeting = "hello " + person + "!"
        return greeting
    }
    let msg = greet (person: "mark")
    print (msg)
    
    func add(number1: Int, number2:Int) -> Int{
        return number1 + number2
    }
    var result = add(number1: -2, number2: -6)
    print(result)
    
    //ex 4 unamed parameters
    
//    func mult (number1: Int, number2: Int) -> Int {
//        return number1 * number2
//    }
//    result = mult(2,3)
//    print(result)
    
//    func welcomeStudent(student: String)  -> String{
//        return "welcome to class  \(student)!  Ready to learn swift"
//
//    }
//    print (welcomeStudent("Cole"))
    
    func deliveryStatus(minutes: Int) -> String {
        if minutes == 0 {
            return "Your order is ready"
        } else if minutes <= 15 {
            return "almost ready - ready in \(minutes)"
        }else if minutes <= 45 {
            return "on its way ready in \(minutes) minutes"
        }else {
            return "runninf late estimated time \(minutes) minutes"
        }
        
    }
    print (deliveryStatus(minutes: 0))
    
}
