//
//  MenuView.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/9/26.
//

import SwiftUI

struct MenuView: View {
    var body: some View {
        //navigationstack needed to work with links
        NavigationStack{
            VStack{
                // title
                Text("Lemon Restaurant")
                    .foregroundStyle(.yellow.opacity(0.60))
                    .font(.system(size:50, weight: .heavy))
                    .multilineTextAlignment(.center)
                
                    
                // subtitle
                Text("Your favorite food")
                    .font(.system(size:20, weight: .bold))
                    
                
                // icon
                Image(systemName:"fork.knife")
                    .font(.system(size:100))
                    .foregroundStyle(.yellow.opacity(0.60))
                
                // menu buttons
                VStack(spacing: 15){
                    NavigationLink{
                        DrinkSizeSwitcher()
                        
                    }label:{
                        HStack{
                            Image(systemName:"cup.and.saucer.fill")
                                .font(.system(size: 28))
                                .foregroundStyle(.white)
                                .bold()

                            Text("Show drink size")
                                .font(.system(size: 20))
                                .foregroundStyle(.white)
                                .bold()
                            
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.yellow.opacity(0.60))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                    //button 2
                        NavigationLink{
                            DataListView()
                        }label:{
                            HStack{
                                Image(systemName: "list.bullet")
                                    .font(.system(size: 28))
                                    .foregroundStyle(.white)
                                    .bold()
                                Text("Data list view")
                                    .font(.system(size: 20))
                                    .foregroundStyle(.white)
                                    .bold()
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(.yellow.opacity(0.60))
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            
                    }
                    //button 3
                    NavigationLink{
                        ResterauntInfoView()
                    }label:{
                        HStack{
                            Image(systemName:"fork.knife.circle.fill")
                                .font(.system(size: 28))
                                .foregroundStyle(.white)
                                .bold()
                            Text("Restaurant info")
                                .font(.system(size:20))
                                .foregroundStyle(.white)
                                .bold()
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.yellow.opacity(0.60))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                    NavigationLink{
                        Buildcalculator()
                    }label:{
                        HStack{
                            Image(systemName: "wallet.bifold.fill")
                                .font(.system(size: 28))
                                .foregroundStyle(.white)
                                .bold()
                            Text("Bill calculator")
                                .font(.system(size: 20))
                                .foregroundStyle(.white)
                                .bold()
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.yellow.opacity(0.60))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                    NavigationLink{
                        Reservation_form()
                    }label:{
                        HStack{
                            Image(systemName: "calendar")
                                .font(.system(size: 28))
                                .foregroundStyle(.white)
                                .bold()
                            Text("Reservations")
                                .font(.system(size: 20))
                                .foregroundStyle(.white)
                                .bold()
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.yellow.opacity(0.60))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                    
                }
                .padding(35)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.pink.opacity(0.15))
        }
        
    }
}

#Preview {
    MenuView()
}
