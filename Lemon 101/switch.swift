//
//  switch.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/2/26.
//

/*
 -----SWITCH-----
 lets you compare one value against multiple possible cases and run different
 code depending on which cases matches . Its used when you want to check conditions in a clean organized way
 
 --SYNTAX--
 
 switch value {
 case pattern1
 //code to run if matches pattern1
 }
 case pattern2
 //code to run if values matches pattern2
 
 default:
 //code to run if no cases match
 */

import Playgrounds

#Playground {
    
    print("----switch----")
    
    print("\n-- numbers (Int) ---" )
    
    let number = 4
    
    switch number {
    case 1:
        print("One")
        
    case 2 :
        print("two")
        
    default:
        print("other")
    }
    
    let position = 4
    
    switch position {
    case 1:
        print("You came first 🏅")
        
    case 2:
        print("You came second 🥈")
        
    case 3:
        print("you came third 🥉")
        
    default:
        print("You placed \(position)th")
    }
    
    //example 3
    
    print("\n --Text (String), Matching multiple values")
    /*
     A, excellent
     B, Good Job
     C, You passed
     */
    
    let grade = "A+"
    
    switch grade {
    case "A", "A+":
        print("Excellent")
        
    case "B", "B+":
        print("Good Job")
        
    case "C", "C+":
        print("You, passed")
        
    default:
        print("Try again")
    }
    
    //example 4
    
    let score = 99
}
