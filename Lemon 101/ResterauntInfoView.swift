//
//  ResterauntInfoView.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/7/26.
//

import SwiftUI

struct ResterauntInfoView: View {
        let socialMedia:[String:String] = [
            "Instagram" : "@Lemon",
            "Facebook" : "facebook.com/lemon",
            "TikTok" : "@Lemonrest"
        ]
        let services:[String:String] = [
            "Wi-Fi" : "Free",
            "Reservations" : "yes",
            "Takeout" : "Available"
        ]
    
    var body: some View {
        NavigationStack{
            List {
                Section(header: Text("Social Media")){
                    ForEach(Array(socialMedia), id: \.key){key, value in
                        HStack{
                            Text(key)
                                .font(.headline)
                                Spacer()
                            
                            Text(value)
                                .foregroundStyle(.gray)
                        }
                    }
                }
                
                Section(header:Text("Services")){
                    ForEach(Array(services), id: \.key){key, value in
                        HStack{
                            Text(key)
                                .font(.headline)
                                Spacer()
                            Text(value)
                                .foregroundStyle(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Resteraunt Information")
            
        }
        
    }
}

#Preview {
    ResterauntInfoView()
}
