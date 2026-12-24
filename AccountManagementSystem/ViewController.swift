
import UIKit

class ViewController: UIViewController {
    // Account Balances
    var savingsBalance: Double = 0
    var walletBalance: Double = 0
    var currentBalance: Double = 0
    // all labels
    let totalLabel = UILabel()
    let savingsAmount = UILabel()
    let walletAmount = UILabel()
    let currentAmount = UILabel()
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        createHomeScreen()
        updateBalances()
    }
    func createHomeScreen() {
        // add Heading to home
        let heading = UILabel()
        heading.text = "My Accounts Anusha and Tejeswini"
        heading.font = .systemFont(ofSize: 28, weight: .bold)
        heading.frame = CGRect(x: 20, y: 100, width: 250, height: 50)
        view.addSubview(heading)
        // Plus Button to add account
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 30, weight: .bold)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.frame = CGRect(x: 330, y: 100, width: 45, height: 45)
        button.layer.cornerRadius = 22.5
        //it will call the addAccount function
        button.addTarget(self,action: #selector(addAccount),for: .touchUpInside
        )
        view.addSubview(button)
        // Total Balance label
        let balance = UIView()
        balance.backgroundColor = .systemBlue
        balance.frame = CGRect(x: 20, y: 170, width: 350, height: 100)
        balance.layer.cornerRadius = 15
        view.addSubview(balance)
        //text inside that label
        let title = UILabel()
        title.text = "Total Balance"
        title.textColor = .white
        title.font = .systemFont(ofSize: 20, weight: .medium)
        title.frame = CGRect(x: 15, y: 10, width: 320, height: 30)
        balance.addSubview(title)
        //total amount textfield
        totalLabel.textColor = .white
        totalLabel.font = .systemFont(ofSize: 24, weight: .bold)
        totalLabel.frame = CGRect(x: 15, y: 45, width: 320, height: 40)
        balance.addSubview(totalLabel)

        // it will create a savings Account  heading and label
        let savings = createAccountCard(
            name: "Savings Account",
            amountLabel: savingsAmount,
            y: 290
        )
        view.addSubview(savings)
        // it will create a Wallet heading and label
        let wallet = createAccountCard(
            name: "Wallet",
            amountLabel: walletAmount,
            y: 390
        )
        view.addSubview(wallet)

        // it will create aCurrent Account heading and label
        let current = createAccountCard(
            name: "Current Account",
            amountLabel: currentAmount,
            y: 490
        )
        view.addSubview(current)
    }

    // Create Account Card
    //it is common function to create heading ,label
    func createAccountCard(name: String,amountLabel: UILabel,y: CGFloat) -> UIView {
        let card = UIView()
        card.backgroundColor = .white
        card.frame = CGRect(x: 20, y: y, width: 350, height: 80)
        card.layer.cornerRadius = 15
        //it will create the textinside the label
        let heading = UILabel()
        heading.text = name
        heading.font = .systemFont(ofSize: 18, weight: .medium)
        heading.frame = CGRect(x: 15, y: 10, width: 230, height: 25)
        card.addSubview(heading)
        amountLabel.text = "₹0"
        amountLabel.font = .systemFont(ofSize: 20, weight: .bold)
        amountLabel.frame = CGRect(x: 15, y: 40, width: 230, height: 30)
        card.addSubview(amountLabel)
        // Edit Buttton
        let editButton = UIButton(type: .system)
        editButton.setTitle("Edit", for: .normal)
        editButton.frame = CGRect(x: 270, y: 10, width: 60, height: 25)
        //it will call the editaccount function
        editButton.addTarget(self,action: #selector(editAccount(_:)),for: .touchUpInside
        )

        card.addSubview(editButton)

        // Delete Button
        let deleteButton = UIButton(type: .system)
        deleteButton.setTitle("Delete", for: .normal)
        deleteButton.setTitleColor(.systemRed, for: .normal)
        deleteButton.frame = CGRect(x: 270, y: 45, width: 60, height: 25)
        //it will call the deleet account function
        deleteButton.addTarget(self,action: #selector(deleteAccount(_:)),for: .touchUpInside)
        card.addSubview(deleteButton)
        return card
    }

    // it will Update Balances after performing actions
    func updateBalances() {

        totalLabel.text = "₹\(savingsBalance + walletBalance + currentBalance)"
        savingsAmount.text = "₹\(savingsBalance)"
        walletAmount.text = "₹\(walletBalance)"
        currentAmount.text = "₹\(currentBalance)"
    }
    // whenever we clcik the plus button it will call the function
    @objc func addAccount() {
        //it is the call add account function and it will return name and amount
        let addScreen = AddAccountViewController()
        addScreen.onSave = { [weak self] name, amount in
            switch name.lowercased().trimmingCharacters(in: .whitespaces) {
            case "savings", "savings account":
                self?.savingsBalance += amount
            case "wallet":
                self?.walletBalance += amount
            case "current", "current account":
                self?.currentBalance += amount
            default:
                print("Invalid account name")
                return
            }
            //it waill call the uopdate balance function
            self?.updateBalances()
        }
        let navigation = UINavigationController(rootViewController: addScreen)
        present(navigation, animated: true)
    }
    // Edit Account
    @objc func editAccount(_ sender: UIButton) {

        let card = sender.superview!

        let accountName = card.subviews.compactMap { $0 as? UILabel }.first?.text ?? ""
        let addScreen = AddAccountViewController()
        addScreen.isEditingAccount = true
        addScreen.oldAccountName = accountName
        switch accountName {
        case "Savings Account":
            addScreen.existingBalance = savingsBalance
        case "Wallet":
            addScreen.existingBalance = walletBalance
        case "Current Account":
            addScreen.existingBalance = currentBalance
        default:
            break
        }
        addScreen.onSave = { [weak self] newName, newAmount in
            guard let self = self else { return }
            let name = newName.lowercased().trimmingCharacters(in: .whitespaces)
            switch name {
            case "savings", "savings account",
                 "wallet",
                 "current", "current account":
                break
            default:
                print("Invalid account name")
                return
            }
            // Remove old account balance
            switch accountName {
            case "Savings Account":
                self.savingsBalance = 0
            case "Wallet":
                self.walletBalance = 0
            case "Current Account":
                self.currentBalance = 0
            default:
                break
            }
            // Add new balance
            switch name {

            case "savings", "savings account":
                self.savingsBalance += newAmount

            case "wallet":
                self.walletBalance += newAmount

            case "current", "current account":
                self.currentBalance += newAmount

            default:
                break
            }
            self.updateBalances()
        }
        let navigation = UINavigationController(rootViewController: addScreen)
        present(navigation, animated: true)
    }

    // Delete Account
    @objc func deleteAccount(_ sender: UIButton) {
        let card = sender.superview!
        let accountName = card.subviews
            .compactMap { $0 as? UILabel }
            .first?.text ?? ""
        let alert = UIAlertController(
            title: "Delete Account",
            message: "Are you sure you want to delete \(accountName)?",
            preferredStyle: .alert
        )
        // Cancel Option
        alert.addAction(UIAlertAction(
            title: "Cancel",
            style: .cancel
        ))
        // Delete Option
        alert.addAction(UIAlertAction(
            title: "Delete",
            style: .destructive
        ) { _ in
            switch accountName {
        case "Savings Account":
                self.savingsBalance = 0
            case "Wallet":
                self.walletBalance = 0
            case "Current Account":
                self.currentBalance = 0
            default:
                break
            }
            self.updateBalances()
        })
        present(alert, animated: true)
    }
}
