//
//  ViewController.swift
//  Your Solar Buddy
//
//  Created by Baziq100 on 12/02/2025.
//

import UIKit

class HomePage: UIViewController {
    
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemPink  // Container background color
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let navBar = NavBar()

    private let imageView: UIImageView = {
        let image = UIImageView()
        image.image = UIImage(named: "images")
        image.contentMode = .scaleAspectFill
        //image.contentMode = .scaleAspectFit
        image.backgroundColor = .systemPink.withAlphaComponent(0.08)
        image.frame = CGRect(x: 0, y: 0, width: 300, height: 300)
        image.layer.cornerRadius = 30
        image.layer.masksToBounds = true
        return image
    }()
    
    private let homePageOptions = HomeOptionsCollectionView()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = UIColor(red: 1.0, green: 0.95, blue: 0.95, alpha: 1.0) // Very Light Pink

        //overrideUserInterfaceStyle = .light
        AddNavBar()
        AddContainer()
        AddImage()
        AddOptions()
    }
    
    private func AddNavBar()
    {
        view.addSubview(navBar)

        navBar.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            navBar.topAnchor.constraint(equalTo: view.topAnchor),
            navBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            navBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            navBar.heightAnchor.constraint(equalToConstant: 140)
        ])
    }
    
    private func AddContainer(){
        
        
        
    }
    private func AddImage(){
    
        //imageView.image = UIImage(systemName: "camera.fill")
        view.addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        // Ensure navigationController exists
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: navBar.bottomAnchor, constant: 30),
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            imageView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.3)
        ])
    }
    private func AddOptions(){
        
        homePageOptions.parentViewController = self
        view.addSubview(homePageOptions)
        homePageOptions.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            homePageOptions.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 30),
            homePageOptions.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            homePageOptions.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            homePageOptions.heightAnchor.constraint(equalTo: view.heightAnchor),
        ])
    }
    
}

#Preview {
    let navController = UINavigationController(rootViewController: HomePage())
    return navController
}

