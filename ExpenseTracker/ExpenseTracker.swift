//expense tracker
import SwiftUI
import Foundation

struct ExpenseTracker:View {
    @State var name:String=""
    @State var amount:Double=0
    @State var expenseDetails:[String:Double]=[:]
    @State var total:Double=0.0
    func calculateTotal() -> Double {
        var total: Double = 0.0

        for value in expenseDetails.values {
            total += value
        }

        return total
    }
    var body: some View {
        VStack(spacing: 20){
            Text("Expense Tracker")
                .font(.headline)
            Text("EXPENSE NAME")
            TextField("Enter expense name",text:$name)
                .textFieldStyle(.roundedBorder)
            Text("AMOUNT")
            TextField("Enter amount",value:$amount ,format: .number).textFieldStyle(.roundedBorder)
            Button("Add Expense"){
                expenseDetails[name]=amount
            }
            .padding(.horizontal,100)
            .padding(.vertical,20)
            .background(Color.blue)
            .foregroundStyle(.white)
            
            List{
                ForEach(expenseDetails.keys.sorted(),id:\.self){key in
                    HStack{
                        Text(key)
                        Spacer()
                        Text("\(expenseDetails[key] ?? 0)")
                    }
                }
            }
            Text("Total Expenses")
            Text("Total,\(calculateTotal())")
            Button("reset"){
                name=""
                amount=0
                expenseDetails=[:]
                
            }
            .padding(.horizontal,100)
            .padding(.vertical,20)
            
            
        }
        .padding()
        
    }
}
