//
//  main.swift
//  BankingApplication
//
//  Created by Venkata Yaswanth on 15/12/26.
//

import Foundation

//extension

extension Double {
    var currency: String {
    String(format: "₹%.2f", self)
    }
}

//Account Type

enum AccountType: String {
    case SAVINGS
    case CURRENT
}
//transaction
struct Transaction {
    let id: Int
    let accountNumber: Int
    let amount: Double
    let transactionType: String
    let date: Date
    let updatedBalance: Double
}

// Banking Errors

enum BankingError: Error {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
}
    
//Closure Based Transaction Wrapper

func performTransaction(
    operation: () throws -> Void,
    completion: (Bool) -> Void
) {
    do {
        try operation()
        completion(true)
    } catch {
        printError(error)
        completion(false)
    }
}
// Error Handling
func printError(_ error: Error) {
    switch error {
    case BankingError.accountNotFound:
        print("Error: Account not found!")
    case BankingError.invalidAmount:
        print("Error: Invalid amount!")
    case BankingError.insufficientBalance:
        print("Error: Insufficient balance!")
    case BankingError.accountAlreadyExists:
        print("Error: Account already exists!")
    case BankingError.sameAccountTransfer:
        print("Error: Cannot transfer to the same account!")
    default:
        print("Unexpected error!")
    }
}

// Main Function
func main() {

    print("BANKING APPLICATION STARTED")

    let bank = AccountManager()

    var isRunning = true

    while isRunning {

        print("""

        ====================================
             BANK ACCOUNT MANAGEMENT
        ====================================

        1. Create Account
        2. View Account Details
        3. Deposit Money
        4. Withdraw Money
        5. Transfer Money
        6. Display All Accounts
        7. Transaction History
        8. Exit

        Enter your choice:

        """)

        guard let choice = readLine(),
              let option = Int(choice) else {

            print("Invalid menu choice!")
            continue
        }

        switch option {
        // Create Account
        case 1:
            print("Enter account holder name:")
            let name = readLine() ?? ""
            print("Enter account number:")

            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter initial deposit:")

            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }

            print("Enter account type (Savings / Current):")

            let typeInput = (readLine() ?? "")
                .trimmingCharacters(in: .whitespacesAndNewlines)
                .uppercased()

            guard let accountType = AccountType(rawValue: typeInput) else {
                print("Invalid account type!")
                continue
            }

            performTransaction(operation: {

                try bank.createAccount(
                    name: name,
                    accountNumber: number,
                    initialDeposit: amount,
                    accountType: accountType
                )

            }, completion: { success in

                if success {
                    print("Welcome, \(name)!")
                }
            })

        // View Account

        case 2:

            print("Enter account number:")

            if let number = Int(readLine() ?? "") {
                bank.displayAccount(number)
            } else {
                print("Invalid account number!")
            }

        // Deposit

        case 3:

            print("Enter account number:")

            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter deposit amount:")

            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }

            performTransaction(operation: {

                try bank.depositMoney(
                    accountNumber: number,
                    amount: amount
                )

            }, completion: { success in

                if success {
                    print("Transaction completed.")
                }
            })

        // Withdraw

        case 4:

            print("Enter account number:")

            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter withdrawal amount:")

            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }

            performTransaction(operation: {

                try bank.withdrawMoney(
                    accountNumber: number,
                    amount: amount
                )

            }, completion: { success in

                if success {
                    print("Transaction completed.")
                }
            })

        // Transfer

        case 5:

            print("Enter sender account number:")

            guard let sender = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter receiver account number:")

            guard let receiver = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter transfer amount:")

            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }

            performTransaction(operation: {

                try bank.transferMoney(
                    from: sender,
                    to: receiver,
                    amount: amount
                )

            }, completion: { success in

                if success {
                    print("Money transferred successfully!")
                }
            })

        // Display All Accounts

        case 6:
            bank.displayAllAccounts()

        // Transaction History
        case 7:

            print("Enter account number:")
            if let number = Int(readLine() ?? "") {
                bank.displayTransactionHistory(number)
            } else {
                print("Invalid account number!")
            }
        case 8:
            print("enter the rate")
            guard let rate=Double(readLine())?.isZero{
                
            }
        // Exit

        case 8:

            isRunning = false

            print("Thank you for using our banking application!")

        default:

            print("Invalid choice!")
        }
    }
}



