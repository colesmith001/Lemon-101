//
//  variables.swift
//  Lemon 101
//
//  Created by Cole Smith on 11/25/26.
//

import Foundation
import Playgrounds

#Playground ("variables"){
    //variables - change
    var restaurantName = "Little lemon"
    print("Hello \(restaurantName)")
    
    restaurantName = "Little lemon Bistro"
    print("now we are called \(restaurantName)")
    
    //constants
    let city = "fresno" // cant change the value of constants
    
    print("our restaurant is located in \(city)")
    print("Hello welcome to \(restaurantName) located in \(city)")
    
    //string
    var specialDish = "Pasta"
    
    //Int
    var availableTables = 5
    
    //Double
    var dishPrice = 10.98
    
    //bool
    var isOpen = true
    
    print("Hello and welcome to \(restaurantName) located in \(city) the cooks choice of the day is \(specialDish) priced at \(dishPrice) so we recommend trying it , we have \(availableTables) open tables and you can choose where you sit  ")
}
