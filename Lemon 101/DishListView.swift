//
//  DishListView.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/16/26.
//

import SwiftUI

struct DishListView: View {
    @State private var dishes:[Dish] = [
        Dish(
        name: "pancake",
        category:"Breakfast",
        price: 7.25,
        description: "fluffy pancakes topped with butter and maple syrup",
        imageName: "pancake"
        
        ),
        
        Dish(
            name: "Greek salad",
            category: "Salads",
            price: 12.99,
            description: "A classic Caesar salad featuring crisp Romaine lettuce leaves tossed with crunchy croutons and creamy dressing.",
            imageName: "greek-salad",
        ),
        
        Dish(
        name: "Choclate cake",
        category:"Desserts",
        price: 11.99,
        description: "Nice chocolate cake with a chocolate syrup drizzle on it ",
        imageName: "chocolate-cake"
        
        ),
        
        Dish(
            name: "Coffee",
            category: "Drinks",
            price: 7.99,
            description: "A nice coffee with your choice of sweetner or not made with naturally sourced cocoa beans",
            imageName: "coffee",
        ),
        
        Dish(
            name: "Grilled Chicken",
            category: "Main courses",
            price: 16.99,
            description: "Juicy grilled chicken breast seasoned with herbs and served with a side of roasted vegetables",
            imageName: "grilled-chicken"
        ),

        Dish(
            name: "Classic Cheeseburger",
            category: "Main courses",
            price: 14.50,
            description: "A quarter-pound beef patty topped with melted cheddar, lettuce, tomato, and pickles on a toasted bun",
            imageName: "classic-cheeseburger"
        ),

        Dish(
            name: "Eggs Benedict",
            category: "Breakfast",
            price: 10.99,
            description: "A stack of three warm buttermilk pancakes topped with butter and pure maple syrup",
            imageName: "eggs-benedict"
        ),

        Dish(
            name: "Bacon & Eggs",
            category: "Breakfast",
            price: 12.49,
            description: "Two farm-fresh eggs cooked your way served with crispy smoked bacon and crispy hash browns",
            imageName: "bacon-and-eggs"
        )
    ]
    
    var categories = ["All", "Breakfast", "Salads", "Main courses",
    "Desserts", "Drinks"]
    
    @State private var selectedCategory:String = "All"
    
    //computed property
    var filteredDishes:[Dish] {
        if selectedCategory == "All" {
            return dishes
        } else {
            return dishes.filter {$0.category == selectedCategory}
        }
            
    }
    
    
    var body: some View {
        NavigationStack{
            ZStack{
                VStack{
                    //title
                    Text("Find the best food around you")
                    
                    //subtitle
                    Text("Discover food")
                        .font(.system(size: 20, weight: .bold))
                    //categories menu
                    ScrollView(.horizontal, showsIndicators: false){
                        HStack{
                            ForEach(categories, id:\.self){ category in
                                Text(category)
                                    .bold()
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(
                                        selectedCategory == category
                                        ? .black
                                        : .gray.opacity(0.3)
                                        )
                                
                                        .foregroundStyle(
                                            selectedCategory == category
                                            ? .white
                                            : .black
                                        )
                                        .onTapGesture {
                                            //logic here
                                            selectedCategory = category
                                        }
                                        

                        }
                    }
                        
                                    }
                    ScrollView {
                        LazyVGrid(columns: [GridItem(spacing:20), GridItem() ],spacing: 20){
                            ForEach(filteredDishes) { dish in
                                NavigationLink(destination: DishDetailView(dish: dish)){
                                    VStack (alignment:.leading){
                                        Image(dish.imageName)
                                            .resizable()
                                            .scaledToFill()
                                            .frame( height: 100)
                                            .clipped()
                                            .clipShape(RoundedRectangle(cornerRadius: 10))
                                        
                                        Text(dish.name)
                                            .bold()
                                        
                                        Text(dish.description)
                                            .lineLimit(2)
                                            .multilineTextAlignment(.leading)
                                            .foregroundStyle(.black)
                                        
                                        Text("$\(dish.price,  specifier: "%.2f")")
                                            .foregroundStyle(.green)
                                            
                                        
                                        
                                    }
                                }
                            }
                                
                            
                        }
                            
                    }
                }
            }
        }
        
    }
}

#Preview {
    DishListView()
}
