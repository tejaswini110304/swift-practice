
import UIKit

class AddAccountViewController: UIViewController {
    let acctxt = UITextField()
    let balancetxt = UITextField()
    var onSave: ((String, Double) -> Void)?
    var isEditingAccount = false
    var oldAccountName = ""
    var existingBalance: Double = 0
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        navigationItem.title = isEditingAccount ? "Edit Account" : "Add Account"
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Cancel",style: .plain,target: self,action: #selector(cancelAccount))
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: isEditingAccount ? "Edit" :"Save",
            style: .done,target: self,action: #selector(saveAccount))
        // add heading
        let heading = UILabel()
        heading.text = isEditingAccount ? "Edit Account" : "Add Account"
        heading.font = .systemFont(ofSize: 28, weight: .bold)
        heading.frame = CGRect(x: 70, y: 30, width: 300, height: 50)
        view.addSubview(heading)
        // add Account Name
        let accName = UILabel()
        accName.text = "Account Name"
        accName.frame = CGRect(x: 20, y: 120, width: 250, height: 40)
        view.addSubview(accName)
        //enter account name textfield
        acctxt.placeholder = "Enter account name"
        acctxt.borderStyle = .roundedRect
        acctxt.frame = CGRect(x: 20, y: 165, width: 350, height: 45)
        view.addSubview(acctxt)
        //add  Balance label
        let balance = UILabel()
        balance.text = "Balance"
        balance.frame = CGRect(x: 20, y: 230, width: 350, height: 40)
        view.addSubview(balance)
        //add  balance txtfield
        balancetxt.placeholder = "Enter balance"
        balancetxt.keyboardType = .decimalPad
        balancetxt.borderStyle = .roundedRect
        balancetxt.frame = CGRect(x: 20, y: 270, width: 350, height: 45)
        view.addSubview(balancetxt)
        // Existing Details
        if isEditingAccount {
            acctxt.text = oldAccountName
            balancetxt.text = String(existingBalance)
        }
        // Add & Update Button
        let addButton = UIButton(type: .system)
        addButton.setTitle(isEditingAccount ? "Update Account" : "Add Account",for: .normal)
        addButton.backgroundColor = .systemBlue
        addButton.setTitleColor(.white, for: .normal)
        addButton.titleLabel?.font = .systemFont(ofSize: 18, weight: .bold)
        addButton.frame = CGRect(x: 20, y: 350, width: 350, height: 50)
        addButton.layer.cornerRadius = 10
        addButton.addTarget(self,action: #selector(saveAccount),for: .touchUpInside)
        view.addSubview(addButton)
    }
    // Cancel
    @objc func cancelAccount() {
        dismiss(animated: true)
    }
    // Save Account
    @objc func saveAccount() {
        guard let name = acctxt.text,
              !name.trimmingCharacters(in: .whitespaces).isEmpty,
              let amountText = balancetxt.text,
              let amount = Double(amountText),
              amount >= 0 else {
            print("Enter valid details")
            return
        }
        onSave?(name, amount)
        dismiss(animated: true)
    }
}
