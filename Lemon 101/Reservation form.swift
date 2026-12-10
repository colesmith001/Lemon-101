//
//  Reservation form.swift
//  Lemon 101
//
//  Created by Cole Smith on 11/25/26.
//

import SwiftUI

struct Reservation_form: View {
    //constants
    let restaurantName = "Little lemon"
    
    //State variables
    // "If this value changes , update the UI
    @State private var userName = ""
    @State private var guestCount = 1
    @State private var userNumber: String = ""
    @State private var previewText = ""
    @State private var userNotes = ""
    @State private var userChildren = 1
    
    
    var body: some View {
        Form{
            Section{
                HStack{
                    Image(systemName:"fork.knife")
                        .foregroundStyle(.green)
                        .font(.title2)
                    
                    VStack{
                        Text("\(restaurantName)")
                            .font(.title3)
                            .bold()
                        Text("Reservation form")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }//VStack
                }//HStack
                .padding(.vertical,4)
            }//section
            
            //reservation details
            Section(header: Text("Reservation details")){
                TextField("Name", text: $userName)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled(true)
                
                Stepper("Guests \(guestCount)",value:$guestCount, in:1...10)
                
                if guestCount > 8 {
                    Text("This is a large party we will do our best to accomodate you")
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
                
            }//Section2
            
            //Contact
            Section(header: Text("Contact information")){
                TextField("Phone Number", text: $userNumber)
                    .keyboardType(.phonePad)
                    .textContentType(.telephoneNumber)
                
                if userNumber.isEmpty {
                    Text("Phone number is required")
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
                else if userNumber.count < 9 {
                    Text("Number is too short")
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
                else {
                    Text("Looks good!")
                        .font(.footnote)
                        .foregroundStyle(.green)
                }
            }
            
            Section(header: Text("Optional")){
                TextField("Notes", text: $userNotes)
                Stepper("Children \(userChildren)",value:$userChildren, in:1...10)
                
                if userChildren > 0 {
                    Text("Thank you for letting us know we wll make sure to accomdate you")
                        .font (.footnote)
                        .foregroundStyle(.blue)
                }
                
            }
            
            Section(header:Text("Actions")){
                            Button("Preview reservatoin"){
                                previewText="""
                                    Name:\(userName)
                                    Guest: \(guestCount)
                                    Contact Info: \(userNumber)
                                    Notes: \(userNotes)
                                    Children: \(userChildren)
                                    
                                    """
                            }
                        
                        
                        Section{
                            Text(previewText)
                        }                }
                
            }
            
        }//form
}

#Preview {
    Reservation_form()
}
