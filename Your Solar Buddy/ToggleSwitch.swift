//
//  ToggleSwitch.swift
//  Your Solar Buddy
//
//  Created by Baziq100 on 19/02/2025.
//

import UIKit

class CustomToggleSwitch: UISwitch {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupToggle()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupToggle()
    }
    
    private func setupToggle() {
        self.isOn = false
        self.onTintColor = .clear  // No default color when ON
        self.tintColor = .clear     // No default color when OFF
        self.backgroundColor = .clear
        
        // Customize Thumb (Make it bold)
        self.thumbTintColor = .systemBlue // Change thumb color
        
        self.transform = CGAffineTransform(scaleX: 0.6, y: 0.6) // Scales the entire switch

        // Add an Outline (Bold border effect)
        self.layer.borderWidth = 2
        self.layer.borderColor = UIColor.black.cgColor
        self.layer.cornerRadius = 16  // Rounded edges
    }
}

