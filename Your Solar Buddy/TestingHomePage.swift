


import UIKit

class HomePage2: UIViewController {
    
    private let navBar = NavBar()
    
    // Container for the image and options
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 255/255.0, green: 45/255.0, blue: 85/255.0, alpha: 0.05)
        view.layer.cornerRadius = 60
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let imageView: UIImageView = {
        let image = UIImageView()
        image.image = UIImage(named: "images")
        image.contentMode = .scaleAspectFill
        image.backgroundColor = .systemPink.withAlphaComponent(0.08)
        image.layer.cornerRadius = 30
        image.layer.masksToBounds = true
        return image
    }()
    
    private let homePageOptions = HomeOptionsCollectionView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        AddNavBar()          // Add navBar directly to self.view
        AddContainer()       // Add containerView below navBar
        AddImage()           // Add imageView inside containerView
        AddOptions()         // Add options inside containerView
    }
    
    private func AddNavBar() {
        view.addSubview(navBar)
        navBar.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            navBar.topAnchor.constraint(equalTo: view.topAnchor),
            navBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            navBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            navBar.heightAnchor.constraint(equalToConstant: 140)
        ])
    }
    
    private func AddContainer() {
        view.addSubview(containerView)
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: navBar.bottomAnchor),
            containerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            containerView.leadingAnchor.constraint(lessThanOrEqualToSystemSpacingAfter: view.leadingAnchor, multiplier: 0.6),
            containerView.trailingAnchor.constraint(lessThanOrEqualToSystemSpacingAfter: view.trailingAnchor, multiplier: 0.6),
            containerView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func AddImage() {
        containerView.addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 30),
            imageView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            imageView.widthAnchor.constraint(equalTo: containerView.widthAnchor, multiplier: 0.9),
            imageView.heightAnchor.constraint(equalTo: containerView.heightAnchor, multiplier: 0.3)
        ])
    }
    
    private func AddOptions() {
        homePageOptions.parentViewController = self
        containerView.addSubview(homePageOptions)
        homePageOptions.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            homePageOptions.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 30),
            homePageOptions.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            homePageOptions.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            homePageOptions.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])
    }
}

#Preview {
    HomePage2()
}
