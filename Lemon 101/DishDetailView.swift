//
//  DishDetailView.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/12/26.
//

import SwiftUI



struct DishDetailView: View {
    //logic here
    let dish:Dish
    
//    let dish = Dish(
//        name: "Greek salad",
//        category: "salads",
//        price: 12.99,
//        description: "A classic Caesar salad featuring crisp Romaine lettuce leaves tossed with crunchy croutons and creamy dressing.",
//        imageName: "greek-salad"
//    )
    
    var body: some View {
        ScrollView{
            VStack(alignment:.leading, spacing: 5) {
                Image(dish.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 250)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 25))
                
                Text(dish.name)// name
                    .font(.title)
                    .bold()
                
                Text(dish.category) //category
                
                Text("\(dish.price, specifier:"%.2f")")
                    .foregroundStyle(.green)
                
                Text(dish.description) //description
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .navigationTitle(dish.name)
    }
}

#Preview {
//    DishDetailView()
}
