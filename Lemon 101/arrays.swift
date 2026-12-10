//
//  arrays.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/9/26.
//
/*
 Ordered collection that stores multiple values of the same type in a single variable each has an index starting at 0
 
 ---syntax---
 var\let arrayName: [datatype] = [value1, value2, value3]
 */
import Playgrounds

#Playground {
    //example 1 basic array
    var dishes:[String] = ["Pizza","Soup","pasta"]
    print(dishes)
    print(dishes[2])
    
    //example 2 count
    print(dishes.count)
    
    // append adding items
    dishes.append("cake")
    print(dishes)
    
    //adding items to certain index posititons
    dishes.insert("Coffee", at:1)
    print(dishes)
    
    //update an element
    dishes[1] = "Soda"
    print(dishes)
    
    //remove an element
    dishes.remove(at: 3)
    print(dishes)
    
    var desserts:[String] = ["Cake", "Ice cream", "cupcake"]
    print(desserts)
    print(desserts.count)
    
    var hobbies:[String] = ["Gaming", "walking", "Drawing"]
    hobbies.append("Chillen")
    print(hobbies)
    
    hobbies.remove(at:1)
    print(hobbies.count)
    
    hobbies.insert("Running", at:0)
    print(hobbies)
    
    /*
     ---forEach---
     
     modern way to loop this method like a for loop
     
     --syntax--
     collection.forEach{loopVariuable in
     // do something with element}
     */
    
    hobbies.forEach{ hobby in
        print(hobby)
        
        //for loop
        for hobby in hobbies {
            print(hobby)
        }
        
    }
}
