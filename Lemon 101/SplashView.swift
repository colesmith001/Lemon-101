//
//  SplashView.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/20/26.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        NavigationStack{
            
            ZStack{
                Color.orange.ignoresSafeArea()
                
                VStack{
                    Image(systemName: "fork.knife.circle.fill")
                        .font(.system(size:150))
                        .bold()
                    
                    Text("Little Lemon")
                        .font(.title)
                    
                    NavigationLink(destination: DishListView()) {
                        HStack {
                            Image(systemName: "menucard")
                                .font(.system(size: 28))
                            Text("visit our menu")
                        }
                        .foregroundStyle(.orange)
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                    .padding()
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
