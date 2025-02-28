//
//  DropDownViewController.swift
//  Your Solar Buddy
//
//  Created by Baziq100 on 21/02/2025.
//

import UIKit

class DropDownViewController: UITableViewController {
    
    let options: [String]
    var onSelect: ((String) -> Void)?
    
    init(options: [String]) {
        self.options = options
        super.init(style: .plain)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return options.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
        cell.textLabel?.text = options[indexPath.row]
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedOption = options[indexPath.row]
        onSelect?(selectedOption) // Send selected inverter name back
        dismiss(animated: true)
    }
}
