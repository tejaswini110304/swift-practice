import Foundation

//Protocol

protocol AccountOperations {
    func deposit(_ amount: Double) throws
    func withdraw(_ amount: Double) throws
    func displayDetails()
    func calculateInterest(_ balance:Double,_ rate:Double,_ year:Int)
}

// Bank Account Class

class BankAccount: AccountOperations {

    let accountNumber: Int
    let accountHolder: String
    let accountType: AccountType
    private(set) var balance: Double

    var transactions: [Transaction] = []

    init(accountNumber: Int,accountHolder: String,balance: Double,accountType: AccountType) {
        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.balance = balance
        self.accountType = accountType
    }
    //function to deposit
    func deposit(_ amount: Double) throws {

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        balance += amount

        let transaction = Transaction(
            id: transactions.count + 1,
            accountNumber: accountNumber,
            amount: amount,
            transactionType: "Deposit",
            date: Date(),
            updatedBalance: balance
        )

        addTransaction(transaction)
    }

    // Withdraw Money

    func withdraw(_ amount: Double) throws {

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        guard amount <= balance else {
            throw BankingError.insufficientBalance
        }

        balance -= amount

        let transaction = Transaction(
            id: transactions.count + 1,
            accountNumber: accountNumber,
            amount: amount,
            transactionType: "Withdrawal",
            date: Date(),
            updatedBalance: balance
        )

        addTransaction(transaction)
    }

    // Display Account Details

    func displayDetails() {

        print("--------------------------------")
        print("Account Number : \(accountNumber)")
        print("Account Holder : \(accountHolder)")
        print("Balance        : \(balance.currency)")

        switch accountType {

        case .SAVINGS:
            print("Account Type   : Savings Account")

        case .CURRENT:
            print("Account Type   : Current Account")
        }

        print("--------------------------------")
    }

    // Add Transaction

    func addTransaction(_ transaction: Transaction) {
        transactions.append(transaction)
    }

    // Display Transaction History

    func displayTransactionHistory() {

        guard !transactions.isEmpty else {
            print("No transactions available.")
            return
        }

        print("\n----- TRANSACTION HISTORY -----")

        for transaction in transactions {

            print("Transaction ID : \(transaction.id)")
            print("Account Number : \(transaction.accountNumber)")
            print("Type           : \(transaction.transactionType)")
            print("Amount         : \(transaction.amount.currency)")
            print("Date           : \(transaction.date)")
            print("Balance        : \(transaction.updatedBalance.currency)")

            print("--------------------------------")
        }
    }
    //calculate interest
    func calculateInterest(_ balance:Double, _ rate:Double,_ year:Double) {
        var interest:Double=(balance*rate*year)/100
        print("Interest:\(interest)")
    }
    deinit {
        print("Account \(accountNumber) released from memory")
    }
}


