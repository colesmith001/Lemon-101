//
//  IfStatements.swift
//  Lemon 101
//
//  Created by Cole Smith on 11/28/26.
//

/*
 --- If Statements ---
 
 -- Syntax --
 
 If condition 1 {
    this block runs if condition 1 is true
 } else if condition 2 {
    this block runs if condition 1 is false and condition 2 is true
 } else {
    this block runs if none of the conditions are true
 }
 */
import Playgrounds
#Playground {
    var guests: Int = 10
    let capacity: Int = 10
    
    
    if guests > capacity{
        print("We are over capacity")
        
    } else {
        print("we can sit this party")
    }
    
    //Example 2
    // r >= 4.5 - Excellent
    // r >= 3.5 - Good
    // needs improvement
    
    let rating: Double = 3.1
    
    if rating >= 4.5 {
        print("Excellent rating")
    }
    else if rating >= 3.5 {
        print("rating is good")
    }
    else {
        print("Needs improvement")
    }
    
    //example 3
    
    let userName: String = "Cole"
    
    if userName == "Cole"{
        print("welcome Cole")
    }
        else {
        print("Unknown user")
    }
    
    //example 4
    let price: Double = 9.00
    
    if price > 10.00 {
        print("Premium")
    }else {
        print("Regular")
    }
    
    // ternary operator
    
    //condition ? result if true     result if false
    price > 10 ? print("Premium") : print("Regular")
}





