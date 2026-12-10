//
//  AboutView.swift
//  Lemon 101
//
//  Created by Cole Smith on 11/25/26.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        VStack{
            Text("Welcome to Little Lemon")
                .font(.title2)
                .foregroundStyle(.indigo)
            Text("Little Lemon is our restaurant that we opened to give people a nice and calm place to eat and enjoy the community we have local art and local musicians ")
                .padding()
                .foregroundStyle(.blue)
                .multilineTextAlignment(.center)
            HStack{
                Image(systemName: "carrot.fill")
                Image(systemName: "fork.knife")
                Image(systemName: "spoon.serving")
            }
        }
    }
}

#Preview {
    AboutView()
}
