//
//  Filter.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/16/26.
//
/*
 Array method that creates a new array containing only elements that satisfy the given condition
 filter keeps only the items that return true
 it does not modify the original array it returnsa new one
 
 collection.filter {0$ condition}
 */

import Playgrounds

#Playground {
    let values = [2, 41, 16, 1, 35]
    
   let bigValues =  values.filter{ $0 > 5}
    print(bigValues)
    
    let students = [
        "Cole" : 23,
        "Tim" : 38,
        "Aaron" : 19,
        "Mark" : 34,
        "Leo" : 27,
        "Michael" : 22
    ]
   let longNames =  students.filter { $0.key.count > 5 }
    print(longNames.isEmpty ? "No element yet" : longNames)
    
    
    let studentLevels = [
        "Micheal" : "beginner",
        "Dwight" : "beginner",
        "Jim" : "advanced",
        "pam" : "intermediate",
        "angela": "intermediate",
        "oscar" : "advanced"
    ]
    
    let advancedStudents = studentLevels.filter {$0.value == "advanced" }
}
