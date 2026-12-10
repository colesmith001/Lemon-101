//
//  DataListView.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/9/26.
//

import SwiftUI

struct DataListView: View {
    //logic here
    let studentsList:[String] = ["Tim", "Mark", "Aaron", "Cole", "Leo"]
    let favoriteSport:[String] = ["Basketball", "Football", "Baseball", "Soccer", "Hockey"]
    
    var body: some View {
        List{
            Section(header: Text("Students")){
                ForEach(studentsList, id:\.self){student in
                    Text(student)
                    
                }
            }
            
            Section(header: Text("Favorite sports")){
                ForEach(favoriteSport, id:\.self){sport in
                    Text(sport)
                }
                
            }
        }
    }
}

#Preview {
    DataListView()
}
