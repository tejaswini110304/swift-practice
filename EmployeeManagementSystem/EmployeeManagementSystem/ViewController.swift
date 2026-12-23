import UIKit

class ViewController: UIViewController {

    let heading = UILabel()
    var tableView = UITableView()
    let textField = UITextField()
    let roleField = UITextField()
    let select = UILabel()
    let addbutton = UIButton(type: .system)

    var employees = ["tejaswini", "rahul", "priya", "kiran", "sneha"]
    var roles = ["IOS Developer", "Java Developer", "UI Designer", "Software Engineer", "Tester"]

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        // Create a heading
        heading.text = "Employee Management"
        heading.font = .systemFont(ofSize:30, weight: .bold)
        heading.textAlignment = .center
        view.addSubview(heading)

        // Call createTable function
        createTable()
    }

    func createTable() {

        tableView.dataSource = self
        tableView.delegate = self
        view.addSubview(tableView)

        // Text field for employee name
        textField.placeholder = "Enter employee name"
        textField.borderStyle = .roundedRect
        view.addSubview(textField)

        // Text field for employee role
        roleField.placeholder = "Enter a role"
        roleField.borderStyle = .roundedRect
        view.addSubview(roleField)

        // Create button to add employee
        addbutton.setTitle("Add Employee", for: .normal)
        addbutton.backgroundColor = .systemBlue
        addbutton.layer.cornerRadius = 10
        addbutton.tintColor = .white
        addbutton.addTarget(self, action: #selector(addEmployee), for: .touchUpInside)
        view.addSubview(addbutton)

        // Selected employee label
        select.text = "Selected Employee: None"
        select.textAlignment = .center
        view.addSubview(select)

        // Auto Layout
        heading.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        textField.translatesAutoresizingMaskIntoConstraints = false
        roleField.translatesAutoresizingMaskIntoConstraints = false
        addbutton.translatesAutoresizingMaskIntoConstraints = false
        select.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            // Heading
            heading.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            heading.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            heading.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            heading.heightAnchor.constraint(equalToConstant: 50),

            // TableView
            tableView.topAnchor.constraint(equalTo: heading.bottomAnchor, constant: 10),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            tableView.bottomAnchor.constraint(equalTo: textField.topAnchor, constant: -10),

            // Name field
            textField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            textField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            textField.bottomAnchor.constraint(equalTo: roleField.topAnchor, constant: -10),
            textField.heightAnchor.constraint(equalToConstant: 40),

            // Role field
            roleField.leadingAnchor.constraint(equalTo: textField.leadingAnchor),
            roleField.trailingAnchor.constraint(equalTo: textField.trailingAnchor),
            roleField.bottomAnchor.constraint(equalTo: addbutton.topAnchor, constant: -10),
            roleField.heightAnchor.constraint(equalToConstant: 40),

            // Button layout
            addbutton.leadingAnchor.constraint(equalTo: textField.leadingAnchor),
            addbutton.trailingAnchor.constraint(equalTo: textField.trailingAnchor),
            addbutton.bottomAnchor.constraint(equalTo: select.topAnchor, constant: -10),
            addbutton.heightAnchor.constraint(equalToConstant: 45),

            // Selected employee label
            select.leadingAnchor.constraint(equalTo: textField.leadingAnchor),
            select.trailingAnchor.constraint(equalTo: textField.trailingAnchor),
            select.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10),
            select.heightAnchor.constraint(equalToConstant: 35)
        ])
    }

    @objc func addEmployee() {

        guard let name = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              let role = roleField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !name.isEmpty,
              !role.isEmpty else {
            return
        }

        employees.append(name)
        roles.append(role)

        tableView.reloadData()

        textField.text = ""
        roleField.text = ""
    }
}

extension ViewController: UITableViewDelegate, UITableViewDataSource {

    // Return number of rows
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {

        return employees.count
    }

    // Display content
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)

        cell.accessoryType = .disclosureIndicator
        cell.textLabel?.text = employees[indexPath.row]
        cell.detailTextLabel?.text = roles[indexPath.row]

        return cell
    }

    // Select an employee
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {

        let selectedName = employees[indexPath.row]
        select.text = "Selected: \(selectedName)"
    }

    // Delete an employee
    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {

        if editingStyle == .delete {

            employees.remove(at: indexPath.row)
            roles.remove(at: indexPath.row)

            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
}
