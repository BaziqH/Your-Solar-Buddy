//
//  SavedProjects.swift
//  Your Solar Buddy
//
//  Created by Baziq100 on 27/02/2025.
//

import UIKit

class SavedProjects: UIViewController {

    
    private let design = DesignYourSolarSystem()
    
    // MARK: - UI Components
    private let navBar = NavBar()
    private lazy var backButton = DesignYourSolarSystem.createButton(icon: "chevron.left", action: goBack)
    private let pageTitle = DesignYourSolarSystem.createLabel(text: "Saved Projects", fontSize: 25, weight: .bold, alignment: .center)
    
    // Scroll View & Content View
    private let scrollView = UIScrollView()
    private let contentView = UIView()

    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        displayAllSolarSystemInfo()
        setupContentBottomAnchor()
    }
    
    // MARK: - Setup Functions
    private func setupUI() {
        view.backgroundColor = UIColor(red: 1.0, green: 0.95, blue: 0.95, alpha: 1.0) // Light pink
        
        setupNavBar()
        setupScrollView()

    }
    
    // MARK: - Navbar
    private func setupNavBar() {
        view.addSubview(navBar)
        view.addSubview(backButton)
        view.addSubview(pageTitle)
        
        navBar.translatesAutoresizingMaskIntoConstraints = false
        backButton.translatesAutoresizingMaskIntoConstraints = false
        pageTitle.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            navBar.topAnchor.constraint(equalTo: view.topAnchor),
            navBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            navBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            navBar.heightAnchor.constraint(equalToConstant: 140),
            
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 6),
            backButton.topAnchor.constraint(equalTo: navBar.bottomAnchor, constant: 10),
            backButton.widthAnchor.constraint(equalToConstant: 44),
            backButton.heightAnchor.constraint(equalToConstant: 44),
            
            pageTitle.leadingAnchor.constraint(equalTo: backButton.trailingAnchor),
            pageTitle.centerYAnchor.constraint(equalTo: backButton.centerYAnchor),
            pageTitle.centerXAnchor.constraint(equalTo: navBar.centerXAnchor),
            pageTitle.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -16)
        ])
    }
    // MARK: - Scroll And Content View
    private func setupScrollView() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        scrollView.showsVerticalScrollIndicator = false
        // scroll even if content is small to scroll
        scrollView.alwaysBounceVertical = true
        contentView.backgroundColor = .red
        scrollView.backgroundColor = .systemBlue
        
        //contentView.heightAnchor.constraint(equalToConstant: 900).isActive = true // Adjust the height
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: pageTitle.bottomAnchor, constant: 10),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            contentView.heightAnchor.constraint(greaterThanOrEqualTo: scrollView.heightAnchor)
        ])
        contentView.layoutIfNeeded()
        scrollView.layoutIfNeeded()

    }
    

    
    // MARK: - Helper Functions for Creating Single UI Components

    private func goBack(){
        navigationController?.popViewController(animated: false)
    }
    
//    func printAllSolarSystemInfo() {
//        let allStoredSystems = loadSolarSystemInfoList()
//        if allStoredSystems.isEmpty {
//            print("No records found.")
//        } else {
//            for system in allStoredSystems {
//                print("House No: \(system.houseNo), Address: \(system.houseAddress), Panels: \(system.numberOfSolarPanels), Discount: \(system.discount)%")
//            }
//        }
//    }
    
    func displayAllSolarSystemInfo() {
        let allStoredSystems = design.loadSolarSystemInfoList()
        
        // Remove any existing subviews (to refresh UI)
        for subview in contentView.subviews {
            subview.removeFromSuperview()
        }
        
        if allStoredSystems.isEmpty {
            let noSavedFrame = DesignYourSolarSystem.createFrame()
            let noSavedLabel = DesignYourSolarSystem.createLabel(
                text: "There Are No Saved Projects",
                fontSize: 20,
                weight: .bold,
                alignment: .center
            )
            
            noSavedFrame.backgroundColor = .systemBlue.withAlphaComponent(0.8)
            
            // Enable Auto Layout
            noSavedLabel.translatesAutoresizingMaskIntoConstraints = false
            noSavedFrame.translatesAutoresizingMaskIntoConstraints = false
            noSavedFrame.addSubview(noSavedLabel)
            contentView.addSubview(noSavedFrame)
            
            // Center the label in the contentView
            NSLayoutConstraint.activate([
                
                noSavedFrame.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
                noSavedFrame.centerYAnchor.constraint(equalTo: contentView.centerYAnchor, constant: -80),
                noSavedFrame.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.1),
                noSavedFrame.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.8),
                
                noSavedLabel.centerXAnchor.constraint(equalTo: noSavedFrame.centerXAnchor),
                noSavedLabel.centerYAnchor.constraint(equalTo: noSavedFrame.centerYAnchor)
            ])
        }

        
        var yOffset: CGFloat = 20 // Start position for adding fields dynamically
        
        for (index, system) in allStoredSystems.enumerated() {
            // Create a container view for each record
            
            let projectFrame = UIView(frame: CGRect(x: 10, y: yOffset, width: contentView.frame.width - 20, height: 80))
            projectFrame.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.2)
            projectFrame.layer.cornerRadius = 30
            projectFrame.tag = index // Assign a tag for easy identification
            contentView.addSubview(projectFrame)
            
            
            // Create labels for the system info
            let houseLabel = UILabel()
            houseLabel.text = "House No: \(system.houseNo)"
            houseLabel.font = UIFont.boldSystemFont(ofSize: 16)
            projectFrame.addSubview(houseLabel)

            
            let deleteButton = UIButton(frame: CGRect(x: 0, y: 0, width: 40, height: 40))
            let trashImage = UIImage(systemName: "trash") // SF Symbol for trash icon
            deleteButton.setImage(trashImage, for: .normal)
            deleteButton.tintColor = .red // Set color to red
            deleteButton.tag = index // Assign the same index for deletion reference
            deleteButton.addTarget(self, action: #selector(confirmDeleteSolarSystem(_:)), for: .touchUpInside)
            projectFrame.addSubview(deleteButton)

            houseLabel.translatesAutoresizingMaskIntoConstraints = false
            deleteButton.translatesAutoresizingMaskIntoConstraints = false
            
            NSLayoutConstraint.activate([
                
                houseLabel.centerYAnchor.constraint(equalTo: projectFrame.centerYAnchor),
                houseLabel.leadingAnchor.constraint(equalTo: projectFrame.leadingAnchor, constant: 20),
                houseLabel.trailingAnchor.constraint(equalTo: deleteButton.leadingAnchor, constant: -10),
                houseLabel.heightAnchor.constraint(equalToConstant: 30),
                
                deleteButton.centerYAnchor.constraint(equalTo: houseLabel.centerYAnchor),
                deleteButton.trailingAnchor.constraint(equalTo: projectFrame.trailingAnchor, constant: -20)
                
            ])
            // Move to next block
            yOffset += 100
        }
        
        // Adjust contentView height dynamically
        
        contentView.frame.size.height = yOffset
//        contentView.frame.size.height = CGFloat(100 * allStoredSystems.count)
//        scrollView.contentSize = contentView.frame.size
        setupContentBottomAnchor()
    }

    @objc func confirmDeleteSolarSystem(_ sender: UIButton) {
        let allStoredSystems = design.loadSolarSystemInfoList()
        let indexToRemove = sender.tag

        guard indexToRemove < allStoredSystems.count else { return }
        
        let houseNoToDelete = allStoredSystems[indexToRemove].houseNo

        let alert = UIAlertController(
            title: "Delete Confirmation",
            message: "Are you sure you want to delete House No \(houseNoToDelete)?",
            preferredStyle: .alert
        )

        // "Delete" button
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in
            self.deleteSolarSystem(at: indexToRemove)
        })

        // "Cancel" button
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))

        present(alert, animated: true)
    }

    
    func deleteSolarSystem(at index: Int) {
        var allStoredSystems = design.loadSolarSystemInfoList()
        
        guard index < allStoredSystems.count else { return }
        
        // Get the house number before deleting (for confirmation message)
        let deletedHouseNo = allStoredSystems[index].houseNo

        // Remove from array
        allStoredSystems.remove(at: index)

        // Save updated list back to UserDefaults
        design.saveSolarSystemInfoList(allStoredSystems)
        
//        DispatchQueue.main.async {
//            self.contentView.frame.size.height = CGFloat(100 * allStoredSystems.count) // Adjust height dynamically
//            self.scrollView.contentSize = self.contentView.frame.size
//        }
        design.showAlert(title: "Deleted", message: "House No \(deletedHouseNo) has been removed.", actionTitle: "OK")
        
        // Refresh UI after deletion
        displayAllSolarSystemInfo()
        setupContentBottomAnchor()

    }


    func showAlert(title: String, message: String, actionTitle: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: actionTitle, style: .default, handler: nil))
        present(alert, animated: true)
    }

    // MARK: - Bottom anchor of content View setup
    private func setupContentBottomAnchor(){
        
        if let lastSubview = contentView.subviews.last {
            lastSubview.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 0).isActive = true
        }
        
    }
}
    

#Preview {
    let navController = UINavigationController(rootViewController: SavedProjects())
    return navController
}


