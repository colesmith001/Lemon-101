//
//  Dictionaries.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/7/26.
//

/*
 -----dictionaries-----
 Unordered collection that stores key-value pairs
 Each key must be unique
 Keys and values can be any type, but all keys must share the same type and all values must share the same type
 
 --Syntax--
 var/let dictionaryName: [keyType: valuetype] = [
 key1 : value1
 key2 : value2
 key3 : value3
 ...]
 */

import Playgrounds

#Playground {
    print("-----DICTIONARIES------")
    
    //String values
    
    let studentInformation: [String:String] = [
        "firstName":"Cole",
        "lastName": "Smith",
        "cohort" : "Fifteen",
        "email" : "coledabest223@gmail.com"
    ]
    print(studentInformation)
    print(studentInformation["firstName"])
    print(studentInformation["firstName"]!)
    print(studentInformation["firstName"] ?? "not found")
    
    //Example 2
    
    let courseInformation:[String:String] = [
        "courseName" : "iOS development",
        "courseCode" : "MDI1-102",
        "schedule" : "Mon-Thu 5pm-8pm"
    ]
    print(courseInformation["courseName"] ?? "not found")
    print(courseInformation["courseCode"] ?? "not found")
    
    
    //Int values
    var servingsAvailable: [String:Int] = [
        "Pizza" : 12,
        "Pasta" : 7,
        "Salad" : 8
    ]
    print(servingsAvailable)
    
    //adding values
    servingsAvailable["Soup"] = 4
    print(servingsAvailable)
    
    //Update value
    servingsAvailable["Pizza"] = 7
    print(servingsAvailable)
    
    //Remove value
    
    servingsAvailable["Soup"] = nil
    print(servingsAvailable)
    
    //.count
    print("Today we have \(servingsAvailable) dishes in stock")
    
    //get all keys
    print(servingsAvailable.keys)
    
    //get all values
    print(servingsAvailable.values)
    
    //forEach
    var total = 0
    servingsAvailable.forEach{key,value in
        total+=value
    }
    print(total)
    
    //remove all values
    servingsAvailable.removeAll()
    print(servingsAvailable)
    
    
    
}
