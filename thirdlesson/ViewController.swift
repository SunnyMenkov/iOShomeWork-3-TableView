//
//  ViewController.swift
//  thirdlesson
//
//  Created by меньков александр on 17.03.2026.
//

import UIKit

class ViewController: UIViewController {
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        
        return tableView
        
    }()
    
    private let statusLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.text = "Choose a fruit"
        return label
    }()

    private let fruits = ["Apple","Banana","Orange","Pear","Kiwi"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = .white
        title = "Fruits"
        
        view.addSubview(tableView)
        view.addSubview(statusLabel)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
             tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
             tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
             tableView.heightAnchor.constraint(equalToConstant: 300),
             
             statusLabel.topAnchor.constraint(equalTo: tableView.bottomAnchor, constant: 50),
             statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        
        ])
        
    }
    
    
    

}

// MARK: - UITableViewDataSource
extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return fruits.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = fruits[indexPath.row]
        cell.accessoryType = .disclosureIndicator
        return cell
    }
}

// MARK: - UITableViewDelegate
extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let selectedFruit = fruits[indexPath.row]
        statusLabel.text = "Вы выбрали: \(selectedFruit)"
        
        // Меняем цвет фона в зависимости от выбранного фрукта
        switch selectedFruit {
        case "Яблоко":
            view.backgroundColor = .red
        case "Банан":
            view.backgroundColor = .yellow
        case "Апельсин":
            view.backgroundColor = .orange
        case "Груша":
            view.backgroundColor = .green
        case "Киви":
            view.backgroundColor = .brown
        default:
            view.backgroundColor = .white
        }
    }
}
