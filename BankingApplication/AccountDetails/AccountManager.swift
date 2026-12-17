// Account Manager

class AccountManager {
    private var accounts: [Int: BankAccount] = [:]
    // Create Account
    func createAccount(
        name: String,
        accountNumber: Int,
        initialDeposit: Double,
        accountType: AccountType
    ) throws {
        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
        }
        guard initialDeposit >= 0 else {
            throw BankingError.invalidAmount
        }
        let account = BankAccount(
            accountNumber: accountNumber,
            accountHolder: name,
            balance: initialDeposit,
            accountType: accountType
        )
        accounts[accountNumber] = account
        print("Account created successfully!")
    }
    // Find Account
    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }
    // Deposit Money
    func depositMoney(
        accountNumber: Int,
        amount: Double
    ) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.deposit(amount)
        print("Deposit successful!")
        print("New Balance: \(account.balance.currency)")
    }
    // Withdraw Money
    
    func withdrawMoney(
        accountNumber: Int,
        amount: Double
    ) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.withdraw(amount)
        print("Withdrawal successful!")
        print("Remaining Balance: \(account.balance.currency)")
    }
    
    // Transfer Money
    func transferMoney(
        from senderNumber: Int,
        to receiverNumber: Int,
        amount: Double
    ) throws {
        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }
        guard let sender = findAccount(senderNumber),
              let receiver = findAccount(receiverNumber) else {
            throw BankingError.accountNotFound
        }
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard sender.balance >= amount else {
            throw BankingError.insufficientBalance
        }
        try sender.withdraw(amount)
        try receiver.deposit(amount)
        print("Transfer successful!")
    }
    
    // Display Account
    
    func displayAccount(_ accountNumber: Int) {
        
        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }
        
        account.displayDetails()
    }
    
    // Display Transaction History
    
    func displayTransactionHistory(_ accountNumber: Int) {
        
        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }
        
        account.displayTransactionHistory()
    }
    
    // Display All Accounts
    
    func displayAllAccounts() {
        
        guard !accounts.isEmpty else {
            print("No accounts available.")
            return
        }
        
        print("\nACCOUNT NUMBER     NAME     ACCOUNT TYPE     BALANCE")
        
        for account in accounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber}) {
            print("\(account.accountNumber)   " +
                "\(account.accountHolder)   " +
                "\(account.accountType.rawValue)   " +
                "\(account.balance.currency)"
            )
        }
    }
}

