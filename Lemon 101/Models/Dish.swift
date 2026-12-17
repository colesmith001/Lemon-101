//
//  Dish.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/16/26.
//

import Foundation

struct Dish: Identifiable {
    var id = UUID()
    var name: String
    var category: String
    var price: Double
    var description: String
    var imageName: String
}
