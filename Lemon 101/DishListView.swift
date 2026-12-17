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
                                VStack {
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

#Preview {
    DishListView()
}
