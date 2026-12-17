//
//  structs.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/12/26.
//

/*
 ------STRUCTS------
 custome data type that lets you group related values and behaviors together
 -struct is like a blueprint (defines a plan
 -structs define the shape of data, instances bring to life
 
 --syntax--
 var/let propertyname1: elementtype
 var/let propertyname2 : elementtype
 
 func functionname() {
//function body } */
import Playgrounds

#Playground {
    print("-----STRUCTS-----")
    
    //example 1
    struct Dish {
        var name: String
        var price: Double
        var imageName: String
        
        func printDishDetails() {
            print("\(name), price $\(price), image name:\(imageName)")
        }
    }
    var pizza = Dish(name: "pizza", price: 12.45, imageName: "Pizza")
    print(pizza)
    
    //accessing properties
    print(pizza.name)
    print(pizza.price)
    print(pizza.imageName)
    pizza.printDishDetails()
    
    //example 2
    var pasta = Dish(name:"Pasta", price:10.99, imageName:"pasta.png")
    
    print(pasta.name)
    print(pasta.price)
    print(pasta.imageName)
    pasta.printDishDetails()
    
    struct Book {
        var title: String
        var author: String
        var pages: Int
        
        func printBookDetails(){
            print("\(title), author:\(author), pages:\(pages)")
        }
        
    }
    var book1 = Book(title: "the best book ever", author: "cole j smith", pages: 345)
    var book2 = Book(title: "the worst book ever", author: "cole j smith", pages: 344)
    
    book1.printBookDetails()
    book2.printBookDetails()
    
    
    //array of structs
    struct Movie {
        var title: String
        var Director: String
        var Genre: Int
        
        func printMovieDetails(){
            print("\(title), author:\(Director), pages:\(Genre)")
        }
        
    }
    var movie1 = Movie(title: "the best movie ever", Director: "cole j smith", Genre: 345)
    var movie2 = Movie(title: "the worst movie ever", Director: "cole j smith", Genre: 344)
    
    book1.printBookDetails()
    book2.printBookDetails()
    
}
