//
//  Buildcalculator.swift
//  Lemon 101
//
//  Created by Cole Smith on 12/2/26.
//

import SwiftUI

struct Buildcalculator: View {
    // contants
    let restName = "little lemon"
    let adultPrice = 15.00
    let childPrice = 8.00
    let taxRate = 0.08
    
    //state vars
    @State private var adults = 2
    @State private var children = 0
    @State private var hasDiscount = false
    
    
    //functions
    func calculateSubTotal(adults:Int, children:Int) -> Double {
        return Double(adults) * adultPrice + Double(children) * childPrice
        
    }
    func calculateDiscount(subtotal:Double, hasDiscount:Bool) -> Double {
        if !hasDiscount {
            return 0.0
        }
        if subtotal >= 100 {
            return subtotal * 0.20
        }else {
            return subtotal * 0.10
        }
    }
    
    func calculateTaxes(amount:Double) -> Double {
        return amount * taxRate
    }
    
    func calculateTotal(afterDiscount: Double, taxes: Double) -> Double {
        return afterDiscount + taxes
    }
    
    var body: some View {
        Form{
            //header
            Section{
                HStack{
                    Image(systemName:"fork.knife")
                        .foregroundStyle(.green)
                        .font(.title)
                    VStack(alignment:.leading){
                        Text("Bill calculator")
                            .font(.title2)
                            .bold()
                        Text(restName)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                        
                }
            }
            //inputs
            
            Section{
                Stepper("Adults \(adults)", value: $adults, in: 1...10)
                Stepper("Children \(children)", value: $children, in: 1...10)
                Toggle("Apply discount", isOn:$hasDiscount)
            }
            Section{
                let subtotal =
                    calculateSubTotal(adults:adults,children:children)
                let discount = calculateDiscount(subtotal:subtotal,hasDiscount:hasDiscount)
                
                let afterDiscount = subtotal - discount
                
                let taxes = calculateTaxes(amount:afterDiscount)
                
                let price = calculateTotal(afterDiscount: afterDiscount, taxes: taxes)
                
                HStack{
                    Text("Subtotal:")
                    Spacer()
                    Text("\(String(format:"%.2f",subtotal))")
                }
                
                if hasDiscount {
                    HStack {
                        Text("Discount")
                        Spacer()
                        Text("\(discount)")
                    }
                }
                HStack {
                    Text("Taxes 8%")
                    Spacer()
                    Text("\(taxes)")
                }
                
                HStack {
                    Text("Total")
                        .bold()
                    Spacer()
                    Text(String(format: "$%.2f", price))
                        .bold()
                }
            }
        }
    }
}

#Preview {
    Buildcalculator()
}
