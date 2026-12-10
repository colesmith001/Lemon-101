//
//  DrinkSizeSwitcher.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/7/26.
//

import SwiftUI

struct DrinkSizeSwitcher: View {
    @State var size = 2
    var body: some View {
        VStack{
            switch size {
                case 1 :
                  Text("🥤")
                        .font(.system(size: 100))
                Text("Small drink")
                    .font(.title2)
                
                case 2:
                    Text("🥤")
                        .font(.system(size: 140))
                Text("Medium drink")
                    .font(.title2)
                    
                case 3:
                    Text("🥤")
                        .font(.system(size: 170))
                    Text("Large drink")
                        .font(.title2)
                default:
                    Text("🥤")
                        .font(.system(size: 100))
            }
//            .animation(.easeInOut(duration: 0.4), value: size)
            //Labels (Small, Medium, Large
            
            //Buttons
            HStack{
                Button("Small"){
                    //logic here
                    size = 1
                }
                Button("Medium"){
                    size = 2
                }
                Button("Large"){
                    size = 3
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.blue.opacity(0.2))
    }
}

#Preview {
    DrinkSizeSwitcher()
}
