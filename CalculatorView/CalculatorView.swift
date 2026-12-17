
import SwiftUI
import Foundation

enum Display: Error {
    case reEnterData
}

struct CalculatorView: View {
    @State private var bill: Double = 0.0
    @State private var tip: Double = 0.0
    @State private var tipAmount: Double = 0.0
    @State private var totalAmount: Double = 0.0

    var body: some View {
        VStack {
            Text("Tip Calculator")

            TextField("Enter bill amount", value: $bill, format: .number)
                .keyboardType(.decimalPad)

            TextField("Enter tip percentage", value: $tip, format: .number)
                .keyboardType(.decimalPad)

            Button("Calculate") {
                guard tip > 0 && bill > 0 else {
                    return
                }

                tipAmount = (bill * tip) / 100
                totalAmount = bill + tipAmount
            }

            Text("Tip Amount: \(tipAmount)")
            Text("Total Amount: \(totalAmount)")

            Button("Reset") {
                bill = 0.0
                tip = 0.0
                tipAmount = 0.0
                totalAmount = 0.0
            }
        }
        .padding()
    }
}
