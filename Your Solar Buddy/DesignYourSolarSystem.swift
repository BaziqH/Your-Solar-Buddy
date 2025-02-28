//
//  DesignYourSolarSystem.swift
//  Your Solar Buddy
//
//  Created by Baziq100 on 13/02/2025.
//

import UIKit

class DesignYourSolarSystem: UIViewController, UITextFieldDelegate, UIPopoverPresentationControllerDelegate {
    
    //Default Values in text fields
    private var defaultPlaceholders: [UITextField: NSAttributedString] = [:]
    //private var defaultSwitchPosition: [CustomToggleSwitch]
    
    // MARK: - Data for Calculation
    // int? should be used for unwrapping better for crash protection
    // User Selected system Type ( can select inverter type and batteries later on depending on selected system type)
    
    var userSelectedOngridSystem: Bool!
    var userSelectedHybridSystem: Bool!
    
    // User Selected Inverter Data
    var userSelectedInverter: Int!
    
    // User selected Solar panels
    var userSelectedSolarPanel: Int!
    // number of solar panels
    var userSelectedNoOfSolarPanels: Int = 1
    // amount for solar panels
    var amountforSolarpanels: Int {
        return userSelectedSolarPanel * userSelectedNoOfSolarPanels
    }
    
    // User Selected frame value
    var userSelectedFrame: Int!
    
    // User selected if he want wants netmetering
    var userSelectedNetmetering: Int!
    // Additional Accessories
    var fireProtectorValue: Int!
    var surgeProtectorValue: Int!
    var waterProofPipingValue: Int!
    
    var userSelectedAddonValue: Int {
        return fireProtectorValue + surgeProtectorValue + waterProofPipingValue
    }
    
    // Discount percent
    var discountPercent: Double{
        return Double(discountField.text ?? "0") ?? 0
    }
    
    // Calculation of Costs
    var estimatedCost: Int!
    var discountCost:Int!
    var totalCost:Int!
    
    // MARK: - UI Components
    private let navBar = NavBar()
    private lazy var backButton = DesignYourSolarSystem.createButton(icon: "chevron.left", action: goBack)
    private let pageTitle = DesignYourSolarSystem.createLabel(text: "Design Your Solar System", fontSize: 25, weight: .bold, alignment: .center)
    
    // Scroll View & Content View
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    // Project Details Section
    private let projectDetailsFrame = DesignYourSolarSystem.createFrame()
    private let projectDetailsLabel = DesignYourSolarSystem.createFrameLabel("Project Details *")
    private let houseNumberLabel = DesignYourSolarSystem.createLabel(text: "House No.", weight: .bold)
    private let houseNumberField = DesignYourSolarSystem.createTextField(placeholder: "Enter House No.")
    private let houseCountLabel = DesignYourSolarSystem.createTextCounter()
    private let addressLabel = DesignYourSolarSystem.createLabel(text: "House Address", weight: .bold)
    private let addressField = DesignYourSolarSystem.createTextField(placeholder: "Enter House Address")
    private let addressCountLabel = DesignYourSolarSystem.createTextCounter()
    
    // System Type Section
    private let systemTypeFrame = DesignYourSolarSystem.createFrame()
    private let systemTypeLabel = DesignYourSolarSystem.createFrameLabel("System Type")
    private let ongridLabel = DesignYourSolarSystem.createLabel(text: "Ongrid")
    private let hybridLabel = DesignYourSolarSystem.createLabel(text: "Hybrid")
    private let ongridSwitch = CustomToggleSwitch()
    private let hybridSwitch = CustomToggleSwitch()
    
    // Inverter Type Section
    private let inverterFrame = DesignYourSolarSystem.createFrame()
    private let inverterLabel = DesignYourSolarSystem.createFrameLabel("Inverter Type *")
    private let inverterField = DesignYourSolarSystem.createTextField(placeholder: "Select Inverter Type")
    
    private lazy var inverterDropDownButton = DesignYourSolarSystem.createDropDownButton(icon: "chevron.down", action: { [weak self] button in
        guard let self = self else { return }
        self.InverterDropDown(button)
    })
    
    
    // Solar Panel Type Section
    private let solarPanelFrame = DesignYourSolarSystem.createFrame()
    private let solarPanelLabel = DesignYourSolarSystem.createFrameLabel("Solar Panel Type *")
    private let solarPanelField = DesignYourSolarSystem.createTextField(placeholder: "Select Solar Panel Type")
    private lazy var solarPanelDropDownButton = DesignYourSolarSystem.createDropDownButton(icon: "chevron.down", action: { [weak self] button in
        guard let self = self else { return }
        self.SolarPanelDropDown(button)
    })
    
    // Number of solar panels field
    private let noOfSolarPanelsBlankFrame = DesignYourSolarSystem.createFrame()
    private let noOfSolarPanelsFrame = DesignYourSolarSystem.createFrame()
    private let noOfSolarPanelsLabel = DesignYourSolarSystem.createFrameLabel("No. of Solar Panels")
    private let noOfSolarPanelsField = DesignYourSolarSystem.createTextField(placeholder: "1")
    // No of solar panels stepper
    private lazy var noOfSolarPanelsStepper: UIStepper = DesignYourSolarSystem.createStepper(action: addNoOfSolarPanels)
    
    // Frame Type Initialization
    private let frameStructureFrame = DesignYourSolarSystem.createFrame()
    private let frameStructureLabel = DesignYourSolarSystem.createFrameLabel("Frame Type *")
    private let frameStructureField = DesignYourSolarSystem.createTextField(placeholder: "Select Your Desired Frame")
    private lazy var frameStructureDropDownButton = DesignYourSolarSystem.createDropDownButton(icon: "chevron.down", action: { [weak self] button in
        guard let self = self else { return }
        self.FrameDropDown(button)
    })
    
    // Netmetering Section
    private let netmeteringFrame = DesignYourSolarSystem.createFrame()
    private let netmeteringFrameLabel = DesignYourSolarSystem.createFrameLabel("Netmetering")
    private let netmeteringLabel = DesignYourSolarSystem.createLabel(text: "Net-Metered System")
    private let netmeteringSwitch = CustomToggleSwitch()
    
    // Add on Section
    private let addOnFrame = DesignYourSolarSystem.createFrame()
    private let addOnFrameLabel = DesignYourSolarSystem.createFrameLabel("Additional Accessories")
    // Add On things
    private let surgeProtectorLabel = DesignYourSolarSystem.createLabel(text: "Surge Protector")
    private let surgeProtectorSwitch = CustomToggleSwitch()
    private let fireProtectorLabel = DesignYourSolarSystem.createLabel(text: "Fire Protector")
    private let fireProtectorSwitch = CustomToggleSwitch()
    private let pipingLabel = DesignYourSolarSystem.createLabel(text: "Water-Proof Piping")
    private let pipingSwitch = CustomToggleSwitch()
    
    // Additional Notes Frame
    private let notesFrame = DesignYourSolarSystem.createFrame()
    private let notesFrameLabel = DesignYourSolarSystem.createFrameLabel("Note:")
    private let notesLabel = DesignYourSolarSystem.createNotesLabel(text: "* For smaller roofs and larger systems, an additional pillar support cost of at least Rs. 10,500/- may apply. Prices are subject to change.")
    
    // Discount Frame
    private let discountBlankFrame = DesignYourSolarSystem.createFrame()
    private let discountFrame = DesignYourSolarSystem.createFrame()
    private let discountFrameLabel = DesignYourSolarSystem.createFrameLabel("Discount %")
    private let discountField = DesignYourSolarSystem.createTextField(placeholder: "Enter Discount If Any")
    private let discountSymbol = DesignYourSolarSystem.createPercentSymbol()
    
    // Cancel and Submit Buttons
    private var buttonView = UIView()
    private let endButtonBlankFrame = DesignYourSolarSystem.createFrame()
    private let endbuttonFrameLabel = DesignYourSolarSystem.createFrameLabel(" ")
    private lazy var cancelButton = DesignYourSolarSystem.createRecButton(title: "Cancel", action: cancelButtonTappedForGoBack)
    private lazy var calculateButton = DesignYourSolarSystem.createRecButton(title: "Calculate", action: CostCalculationCheck)
    
    // Calculation frame and field for the Selected Values
    private var calculationView = UIView()
    private let calculationBlackFrame = DesignYourSolarSystem.createFrame()
    private let calculationFrame = DesignYourSolarSystem.createFrame()
    private let calculationBlankFrameLabel = DesignYourSolarSystem.createFrameLabel(" ")
    private let calculationFrameLabel = DesignYourSolarSystem.createFrameLabel("Cost")
    // Labels
    private let estimateCostLabel = DesignYourSolarSystem.createLabel(text: "Estimated Cost", weight: .bold)
    private let discountCostLabel = DesignYourSolarSystem.createLabel(text: "Discount Cost", weight: .bold)
    private let totalCostLabel = DesignYourSolarSystem.createLabel(text: "Total Cost", fontSize: 17, weight: .bold)
    // Fields
    private let estimateCostTextField = DesignYourSolarSystem.createTextField(placeholder: "xx,xxx/-")
    private let discountCostTextField = DesignYourSolarSystem.createTextField(placeholder: "xx,xxx/-")
    private let totalCostTextField = DesignYourSolarSystem.createTextField(placeholder: "xx,xxx/-")
    private lazy var cancelButtonCostFrame = DesignYourSolarSystem.createRecButton(title: "Cancel", action: cancelButtonTapped)
    private lazy var saveButton = DesignYourSolarSystem.createRecButton(title: "Save", action: saveButtonTapped)
    
    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        setupUI()
        
        setupContentBottomAnchor()
        houseNumberField.delegate = self
        addressField.delegate = self
        discountField.delegate = self
    }
    
    // MARK: - Setup Functions
    private func setupUI() {
        view.backgroundColor = UIColor(red: 1.0, green: 0.95, blue: 0.95, alpha: 1.0) // Light pink
        
        setupNavBar()
        setupScrollView()
        setupProjectDetails()
        setupSystemType()
        setupInverterType()
        setupPanelType()
        setupNoOfPanels()
        setupFrameType()
        setupNetmetering()
        setupaddOn()
        setupNote()
        setupDiscount()
        setupCancelSubmitButton()
        setupCalculationFrame()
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
    
    // MARK: - Setup UI ComponentsSections
    private func setupProjectDetails() {
        addSection(frame: projectDetailsFrame, frameHeight: 180, titleLabel: projectDetailsLabel, parentView: contentView, topAnchor: contentView.topAnchor)
        addField(label: houseNumberLabel, textField: houseNumberField, counterLabel: houseCountLabel, parentView: projectDetailsFrame, topAnchor: projectDetailsLabel.bottomAnchor)
        addField(label: addressLabel, textField: addressField, counterLabel: addressCountLabel, parentView: projectDetailsFrame, topAnchor: houseNumberField.bottomAnchor)
    }
    
    private func setupSystemType() {
        addSection(frame: systemTypeFrame, frameHeight: 130, titleLabel: systemTypeLabel, parentView: contentView, topAnchor: projectDetailsFrame.bottomAnchor)
        addSubSection(label: ongridLabel, toggleswitch: ongridSwitch, parentView: systemTypeFrame, topAnchor: systemTypeFrame.topAnchor, centerYAnchor: ongridLabel.centerYAnchor)
        addSubSection(label: hybridLabel, toggleswitch: hybridSwitch, parentView: systemTypeFrame, topAnchor: ongridLabel.bottomAnchor, centerYAnchor: hybridLabel.centerYAnchor)
    }
    
    private func setupInverterType() {
        addSection(frame: inverterFrame, frameHeight: 80, titleLabel: inverterLabel, parentView: contentView, topAnchor: systemTypeFrame.bottomAnchor)
        addDropDownField(textField: inverterField, button: inverterDropDownButton, parentView: inverterFrame)
    }
    
    private func setupPanelType() {
        addSection(frame: solarPanelFrame, frameHeight: 80, titleLabel: solarPanelLabel, parentView: contentView, topAnchor: inverterFrame.bottomAnchor)
        addDropDownField(textField: solarPanelField, button: solarPanelDropDownButton, parentView: solarPanelFrame)
    }
    
    private func setupNoOfPanels() {
        addSection(frame: noOfSolarPanelsBlankFrame, frameHeight: 80, titleLabel: noOfSolarPanelsLabel, parentView: contentView, topAnchor: solarPanelFrame.bottomAnchor)
        addSectionHalf(frame: noOfSolarPanelsFrame , frameHeight: 80, parentView: noOfSolarPanelsBlankFrame, topAnchor: noOfSolarPanelsBlankFrame.topAnchor)
        addIntFieldAndStepper(textField: noOfSolarPanelsField, parentView: noOfSolarPanelsBlankFrame, stepper: noOfSolarPanelsStepper)
        
    }
    
    private func setupFrameType(){
        addSection(frame: frameStructureFrame, frameHeight: 80, titleLabel: frameStructureLabel, parentView: contentView, topAnchor: noOfSolarPanelsBlankFrame.bottomAnchor)
        addDropDownField(textField: frameStructureField, button: frameStructureDropDownButton, parentView: frameStructureFrame)
    }
    
    private func setupNetmetering(){
        addSection(frame: netmeteringFrame, frameHeight: 80, titleLabel: netmeteringFrameLabel, parentView: contentView, topAnchor: frameStructureFrame.bottomAnchor)
        addSubSection(label: netmeteringLabel, toggleswitch: netmeteringSwitch, parentView: netmeteringFrame, topAnchor: netmeteringFrame.topAnchor, centerYAnchor: netmeteringLabel.centerYAnchor)
    }
    
    private func setupaddOn(){
        addSection(frame: addOnFrame, frameHeight: 170, titleLabel: addOnFrameLabel, parentView: contentView, topAnchor: netmeteringFrame.bottomAnchor)
        addSubSection(label: fireProtectorLabel, toggleswitch: fireProtectorSwitch, parentView: addOnFrame, topAnchor: addOnFrame.topAnchor, centerYAnchor: fireProtectorLabel.centerYAnchor)
        addSubSection(label: surgeProtectorLabel, toggleswitch: surgeProtectorSwitch, parentView: addOnFrame, topAnchor: fireProtectorLabel.bottomAnchor, centerYAnchor: surgeProtectorLabel.centerYAnchor)
        addSubSection(label: pipingLabel, toggleswitch: pipingSwitch, parentView: addOnFrame, topAnchor: surgeProtectorLabel.bottomAnchor, centerYAnchor: pipingLabel.centerYAnchor)
    }
    
    private func setupNote(){
        addSection(frame: notesFrame, frameHeight: 120, titleLabel: notesFrameLabel, parentView: contentView, topAnchor: addOnFrame.bottomAnchor)
        addNoteSection(label: notesLabel, parentView: notesFrame)
    }
    
    private func setupDiscount(){
        addSection(frame: discountBlankFrame, frameHeight: 80, titleLabel: discountFrameLabel, parentView: contentView, topAnchor: notesFrame.bottomAnchor)
        addSectionHalf(frame: discountFrame, frameHeight: 80, parentView: discountBlankFrame, topAnchor: discountBlankFrame.topAnchor)
        addIntFieldAndSymbol(textField: discountField, parentView: discountBlankFrame, symbol: discountSymbol)
    }
    
    private func setupCancelSubmitButton(){
        addSection(frame: endButtonBlankFrame, frameHeight: 100, titleLabel: endbuttonFrameLabel, parentView: contentView, topAnchor: discountFrame.bottomAnchor)
        addEndButtons(parentView: endButtonBlankFrame, cancelButton: cancelButton, calculateButton: calculateButton)
    }
    
    private func setupCalculationFrame(){
        addSection(frame: calculationBlackFrame, frameHeight: 300, titleLabel: calculationBlankFrameLabel, parentView: contentView, topAnchor: discountFrame.bottomAnchor)
        addCalculationFrame(parentView: calculationBlackFrame, secondView: calculationFrame, label: calculationFrameLabel, estimatedCost: estimateCostLabel, discountCost: discountCostLabel, totalCost: totalCostLabel, estimatedField: estimateCostTextField, discountField: discountCostTextField, totalField: totalCostTextField)
        
    }
    // MARK: - Add Section and Components Functions - Seeting Constraints
    private func addSection(frame: UIView, frameHeight: CGFloat, titleLabel: UILabel, parentView: UIView, topAnchor: NSLayoutYAxisAnchor) {
        parentView.addSubview(frame)
        frame.addSubview(titleLabel)
        
        //        frame.layer.shadowColor = UIColor.black.cgColor
        //        frame.layer.shadowOpacity = 0.3
        //        frame.layer.shadowOffset = CGSize(width: 0, height: 3) // Moves shadow downward
        //        frame.layer.shadowRadius = 5
        //        let shadowRect = CGRect(x: 0, y: view.bounds.height, width: view.bounds.width, height: 5)
        //        frame.layer.shadowPath = UIBezierPath(rect: shadowRect).cgPath
        
        frame.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            frame.topAnchor.constraint(equalTo: topAnchor, constant: 30),
            frame.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 20),
            frame.trailingAnchor.constraint(equalTo: parentView.trailingAnchor, constant: -20),
            frame.heightAnchor.constraint(equalToConstant: frameHeight),
            
            titleLabel.topAnchor.constraint(equalTo: frame.topAnchor, constant: -10),
            titleLabel.leadingAnchor.constraint(equalTo: frame.leadingAnchor, constant: 18)
        ])
    }
    
    private func addField(label: UILabel, textField: UITextField, counterLabel: UILabel, parentView: UIView, topAnchor: NSLayoutYAxisAnchor) {
        parentView.addSubview(label)
        parentView.addSubview(textField)
        parentView.addSubview(counterLabel)
        
        label.translatesAutoresizingMaskIntoConstraints = false
        textField.translatesAutoresizingMaskIntoConstraints = false
        counterLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: topAnchor, constant: 15),
            label.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 12),
            
            textField.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 0),
            textField.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 12),
            textField.trailingAnchor.constraint(equalTo: parentView.trailingAnchor, constant: -12),
            textField.heightAnchor.constraint(equalToConstant: 40),
            
            counterLabel.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 0),
            counterLabel.trailingAnchor.constraint(equalTo: parentView.trailingAnchor, constant: -20)
        ])
        defaultPlaceholders[textField] = textField.attributedPlaceholder
    }
    
    private func addSubSection(label: UILabel, toggleswitch: CustomToggleSwitch, parentView: UIView, topAnchor: NSLayoutYAxisAnchor, centerYAnchor: NSLayoutYAxisAnchor){
        
        parentView.addSubview(label)
        parentView.addSubview(toggleswitch)
        
        label.translatesAutoresizingMaskIntoConstraints = false
        toggleswitch.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: topAnchor, constant: 30),
            label.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 12),
            
            toggleswitch.centerYAnchor.constraint(equalTo: centerYAnchor),
            toggleswitch.trailingAnchor.constraint(equalTo: parentView.trailingAnchor, constant: -20)
            
        ])
       // defaultSwitchPosition[toggleswitch] = toggleswitch.isOn
    }
    
    private func addDropDownField(textField: UITextField, button: UIButton, parentView: UIView) {
        textField.isUserInteractionEnabled = false
        parentView.addSubview(textField)
        parentView.addSubview(button)
        
        textField.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            textField.topAnchor.constraint(equalTo: parentView.topAnchor, constant: 20),
            textField.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 12),
            textField.trailingAnchor.constraint(equalTo: button.leadingAnchor, constant: -12),
            textField.heightAnchor.constraint(equalToConstant: 40),
            
            button.centerYAnchor.constraint(equalTo: textField.centerYAnchor),
            button.trailingAnchor.constraint(equalTo: parentView.trailingAnchor, constant: -10),
            button.widthAnchor.constraint(equalToConstant: 30),
            button.heightAnchor.constraint(equalToConstant: 30)
        ])
        defaultPlaceholders[textField] = textField.attributedPlaceholder
    }
    private func addSectionHalf(frame: UIView, frameHeight: CGFloat, parentView: UIView, topAnchor: NSLayoutYAxisAnchor) {
        parentView.addSubview(frame)
        parentView.backgroundColor = .clear
        // frame.addSubview(titleLabel)
        
        frame.translatesAutoresizingMaskIntoConstraints = false
        //titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            frame.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            frame.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 0),
            frame.trailingAnchor.constraint(equalTo: parentView.centerXAnchor),
            frame.heightAnchor.constraint(equalToConstant: frameHeight),
            //
            //            titleLabel.topAnchor.constraint(equalTo: frame.topAnchor, constant: -10),
            //            titleLabel.leadingAnchor.constraint(equalTo: frame.leadingAnchor, constant: 16)
        ])
    }
    private func addIntFieldAndStepper(textField: UITextField, parentView: UIView, stepper: UIView) {
        textField.isUserInteractionEnabled = false
        textField.text = "1"
        stepper.isUserInteractionEnabled = true
        textField.keyboardType = .decimalPad
        parentView.addSubview(textField)
        parentView.addSubview(stepper)
        
        textField.translatesAutoresizingMaskIntoConstraints = false
        stepper.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            textField.topAnchor.constraint(equalTo: parentView.topAnchor, constant: 20),
            textField.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 12),
            textField.trailingAnchor.constraint(equalTo: parentView.trailingAnchor, constant: -5),
            textField.heightAnchor.constraint(equalToConstant: 40),
            
            stepper.centerYAnchor.constraint(equalTo: parentView.centerYAnchor),
            stepper.trailingAnchor.constraint(equalTo: parentView.trailingAnchor)
        ])
        defaultPlaceholders[textField] = textField.attributedPlaceholder
    }
    private func addNoteSection(label: UILabel, parentView: UIView){
        parentView.addSubview(label)
        label.lineBreakMode = .byWordWrapping
        label.adjustsFontSizeToFitWidth = true
        // label.spacing
        label.textAlignment = .center
        label.minimumScaleFactor = 0.9
        label.numberOfLines = 3
        
        label.translatesAutoresizingMaskIntoConstraints = false
        
        
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: parentView.topAnchor, constant: 0),
            label.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 10),
            label.trailingAnchor.constraint(equalTo: parentView.trailingAnchor, constant: -10),
            label.heightAnchor.constraint(equalTo: parentView.heightAnchor)
            
        ])
    }
    private func addIntFieldAndSymbol(textField: UITextField, parentView: UIView, symbol: UIImageView) {
        textField.isUserInteractionEnabled = true
        textField.keyboardType = .decimalPad
        parentView.addSubview(textField)
        parentView.addSubview(symbol)
        
        textField.translatesAutoresizingMaskIntoConstraints = false
        symbol.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            textField.topAnchor.constraint(equalTo: parentView.topAnchor, constant: 20),
            textField.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 12),
            textField.trailingAnchor.constraint(equalTo: discountFrame.trailingAnchor, constant: -10),
            textField.heightAnchor.constraint(equalToConstant: 40),
            
            symbol.centerYAnchor.constraint(equalTo: parentView.centerYAnchor),
            symbol.trailingAnchor.constraint(equalTo: parentView.trailingAnchor)
        ])
        defaultPlaceholders[textField] = textField.attributedPlaceholder
    }
    private func addEndButtons(parentView: UIView, cancelButton: UIButton, calculateButton: UIButton){
        buttonView = parentView
        buttonView.isHidden = false
        parentView.backgroundColor = .clear
        parentView.addSubview(cancelButton)
        parentView.addSubview(calculateButton)
        
        calculateButton.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.9)
        
        cancelButton.translatesAutoresizingMaskIntoConstraints = false
        calculateButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            cancelButton.topAnchor.constraint(equalTo: parentView.topAnchor, constant: 0),
            cancelButton.leadingAnchor.constraint(equalTo: parentView.leadingAnchor, constant: 0),
            cancelButton.trailingAnchor.constraint(equalTo: parentView.centerXAnchor),
            cancelButton.widthAnchor.constraint(equalTo: parentView.widthAnchor, multiplier: 0.45),
            cancelButton.heightAnchor.constraint(equalTo: parentView.heightAnchor),
            
            calculateButton.topAnchor.constraint(equalTo: parentView.topAnchor),
            calculateButton.widthAnchor.constraint(equalTo: parentView.widthAnchor, multiplier: 0.45),
            calculateButton.heightAnchor.constraint(equalTo: parentView.heightAnchor),
            calculateButton.trailingAnchor.constraint(equalTo: parentView.trailingAnchor)
        ])
    }
    
    private func addCalculationFrame(parentView: UIView, secondView: UIView, label: UILabel, estimatedCost: UILabel, discountCost: UILabel, totalCost: UILabel, estimatedField: UITextField, discountField: UITextField, totalField: UITextField){
        calculationView = parentView
        calculationView.isHidden = true
        parentView.backgroundColor = .clear
        saveButton.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.9)
        
        parentView.addSubview(secondView)
        parentView.addSubview(label)
        parentView.addSubview(estimatedCost)
        parentView.addSubview(discountCost)
        parentView.addSubview(totalCost)
        parentView.addSubview(estimatedField)
        parentView.addSubview(discountField)
        parentView.addSubview(totalField)
        parentView.addSubview(cancelButtonCostFrame)
        parentView.addSubview(saveButton)
        
        estimatedField.isUserInteractionEnabled = false
        discountField.isUserInteractionEnabled = false
        totalField.isUserInteractionEnabled = false
        
        secondView.translatesAutoresizingMaskIntoConstraints = false
        label.translatesAutoresizingMaskIntoConstraints = false
        estimatedCost.translatesAutoresizingMaskIntoConstraints = false
        discountCost.translatesAutoresizingMaskIntoConstraints = false
        totalCost.translatesAutoresizingMaskIntoConstraints = false
        estimatedField.translatesAutoresizingMaskIntoConstraints = false
        discountField.translatesAutoresizingMaskIntoConstraints = false
        totalField.translatesAutoresizingMaskIntoConstraints = false
        cancelButtonCostFrame.translatesAutoresizingMaskIntoConstraints = false
        saveButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            secondView.topAnchor.constraint(equalTo: parentView.topAnchor, constant: 20),
            //            secondView.bottomAnchor.constraint(equalTo: parentView.bottomAnchor, constant: -20),
            secondView.heightAnchor.constraint(equalTo: parentView.heightAnchor, multiplier: 0.55),
            secondView.leadingAnchor.constraint(equalTo: parentView.leadingAnchor),
            secondView.trailingAnchor.constraint(equalTo: parentView.trailingAnchor),
            
            label.topAnchor.constraint(equalTo: secondView.topAnchor, constant: -10),
            label.leadingAnchor.constraint(equalTo: secondView.leadingAnchor, constant: 18),
            
            estimatedCost.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 20),
            estimatedCost.leadingAnchor.constraint(equalTo: secondView.leadingAnchor, constant: 12),
            estimatedField.centerYAnchor.constraint(equalTo: estimatedCost.centerYAnchor),
            //            estimatedField.centerXAnchor.constraint(equalTo: secondView.centerXAnchor, constant: 20),
            estimatedField.trailingAnchor.constraint(equalTo: secondView.trailingAnchor, constant: -20),
            
            discountCost.topAnchor.constraint(equalTo: estimatedCost.bottomAnchor, constant: 30),
            discountCost.leadingAnchor.constraint(equalTo: secondView.leadingAnchor, constant: 12),
            discountField.centerYAnchor.constraint(equalTo: discountCost.centerYAnchor),
            discountField.trailingAnchor.constraint(equalTo: secondView.trailingAnchor, constant: -20),
            
            totalCost.topAnchor.constraint(equalTo: discountCost.bottomAnchor, constant: 30),
            totalCost.leadingAnchor.constraint(equalTo: secondView.leadingAnchor, constant: 12),
            totalField.centerYAnchor.constraint(equalTo: totalCost.centerYAnchor),
            totalField.trailingAnchor.constraint(equalTo: secondView.trailingAnchor, constant: -20),
            
            cancelButtonCostFrame.topAnchor.constraint(equalTo: secondView.bottomAnchor, constant: 10),
            cancelButtonCostFrame.leadingAnchor.constraint(equalTo: parentView.leadingAnchor),
            cancelButtonCostFrame.widthAnchor.constraint(equalTo: parentView.widthAnchor, multiplier: 0.45),
            cancelButtonCostFrame.trailingAnchor.constraint(equalTo: parentView.centerXAnchor),
            cancelButtonCostFrame.heightAnchor.constraint(equalTo: parentView.heightAnchor, multiplier: 0.35),
            
            saveButton.centerYAnchor.constraint(equalTo: cancelButtonCostFrame.centerYAnchor),
            saveButton.widthAnchor.constraint(equalTo: parentView.widthAnchor, multiplier: 0.45),
            saveButton.heightAnchor.constraint(equalTo: parentView.heightAnchor, multiplier: 0.35),
            saveButton.trailingAnchor.constraint(equalTo: parentView.trailingAnchor)
            
            
        ])
        
    }
    
    // MARK: - Helper Functions for Creating Single UI Components
    static func createButton(icon: String, action: @escaping () -> Void) -> UIButton {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: icon), for: .normal)
        button.tintColor = .black
        button.addAction(UIAction(handler: { _ in action() }), for: .touchUpInside)
        return button
    }
    static func createDropDownButton(icon: String, action: @escaping (UIButton) -> Void) -> UIButton {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: icon), for: .normal)
        button.tintColor = .black
        button.addAction(UIAction(handler: { sender in
            if let senderbutton = sender.sender as? UIButton { action(senderbutton) }
        }), for: .touchUpInside)
        return button
    }
    static func createRecButton(title: String, action: @escaping () -> Void) -> UIButton{
        let button = UIButton()
        button.setTitle(title, for: .normal)
        button.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.2)
        button.layer.cornerRadius = 30
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        button.titleLabel?.numberOfLines = 2 // Allows multiline titles
        button.titleLabel?.lineBreakMode = .byWordWrapping
        button.titleLabel?.textAlignment = .center
        button.contentVerticalAlignment = .center
        //button.frame = CGRect(x: 0, y: 0, width: 200, height: 50)
        button.addAction(UIAction(handler: { _ in action() }), for: .touchUpInside)
        return button
    }
    
    
    static func createFrame() -> UIView {
        let view = UIView()
        view.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.2)
        view.layer.cornerRadius = 30
        return view
    }
    
    static func createFrameLabel(_ text: String) -> UILabel {
        return createLabel(text: text, fontSize: 15, weight: .bold, alignment: .left)
    }
    
    static func createNotesLabel(text: String) -> UILabel {
        return createLabel(text: text, fontSize: 14, weight: .regular, alignment: .left)
    }
    
    static func createLabel(text: String, fontSize: CGFloat = 15, weight: UIFont.Weight = .regular, alignment: NSTextAlignment = .left) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = UIFont.systemFont(ofSize: fontSize, weight: weight)
        label.textAlignment = alignment
        return label
    }
    
    static func createTextField(placeholder: String) -> UITextField {
        let field = UITextField()
        field.attributedPlaceholder = NSAttributedString(string: placeholder, attributes: [.foregroundColor: UIColor.gray.withAlphaComponent(0.7), .font: UIFont.systemFont(ofSize: 14)])
        return field
    }
    
    static func createTextCounter() -> UILabel {
        let label = UILabel()
        label.text = "0/75"
        label.textColor = .gray
        label.font = UIFont.systemFont(ofSize: 8)
        return label
    }
    
    static func createStepper(action: @escaping()-> Void) -> UIStepper {
        let stepper = UIStepper()
        stepper.minimumValue = 1
        stepper.maximumValue = 25
        stepper.value = 0
        
        // Set plus and minus button images
        let plusImage = UIImage(systemName: "plus")?.withTintColor(.white, renderingMode: .alwaysOriginal)
        let minusImage = UIImage(systemName: "minus")?.withTintColor(.white, renderingMode: .alwaysOriginal)
        
        stepper.setIncrementImage(plusImage, for: .normal)
        stepper.setDecrementImage(minusImage, for: .normal)
        stepper.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.9)
        stepper.layer.cornerRadius = 12
        stepper.layer.masksToBounds = true
        //stepper.addAction(UIAction(handler: action()), for: .valueChanged)
        stepper.addAction(UIAction(handler: { _ in action() }), for: .valueChanged)
        return stepper
    }
    
    static func createPercentSymbol() -> UIImageView {
        let percentImage = UIImage(systemName: "percent")?
            .withConfiguration(UIImage.SymbolConfiguration(pointSize: 30, weight: .regular))
        let percentView = UIImageView(image: percentImage)
        
        percentView.tintColor = UIColor.systemBlue.withAlphaComponent(0.9)
        
        return percentView
    }
    
    
    // MARK: - Delegate function for house no and house address and discount on order
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        if textField == discountField {
            let allowedCharacters = CharacterSet.decimalDigits
            let characterSet = CharacterSet(charactersIn: string)
            
            // Ensure only numbers are allowed
            if !allowedCharacters.isSuperset(of: characterSet) {
                return false
            }
            
            // Get the updated text after adding the new input
            let currentText = textField.text ?? ""
            guard let stringRange = Range(range, in: currentText) else {
                return false
            }
            let updatedText = currentText.replacingCharacters(in: stringRange, with: string)
            
            // Convert to number and check if it's greater than 100
            if let newValue = Int(updatedText), newValue > 100 {
                return false
            }
            
            return true
        }
        else{
            let currentText = textField.text ?? ""
            guard let stringRange = Range(range, in: currentText) else {
                return false
            }
            let updatedText = currentText.replacingCharacters(in: stringRange, with: string)
            
            let maxLength = 75
            if updatedText.count <= maxLength {
                if textField == houseNumberField {
                    houseCountLabel.text = "\(updatedText.count)/75"
                } else if textField == addressField {
                    addressCountLabel.text = "\(updatedText.count)/75"
                }
                return true
            } else {
                return false
            }
        }
        
    }
    // MARK: - DropDown List Functions
    private func InverterDropDown(_ sender: UIButton) {
        
        let inverters = Inverter.allInverters
        let inverterNames = inverters.map { $0.name }
        
        dropdownVCSetup(sender, sentData: inverters, options: inverterNames, field: inverterField) { selectedValue in
            self.userSelectedInverter = selectedValue
        }
    }
    
    private func SolarPanelDropDown(_ sender: UIButton) {
        
        let solarpanels = SolarPanel.allSolarPanels
        let solarpanelNames = solarpanels.map { $0.name }
        
        dropdownVCSetup(sender, sentData: solarpanels, options: solarpanelNames, field: solarPanelField) { selectedValue in
            self.userSelectedSolarPanel = selectedValue
        }
    }
    
    private func FrameDropDown(_ sender: UIButton) {
        
        let frames = FrameType.allFrameTypes
        let framesNames = frames.map { $0.name }
        
        dropdownVCSetup(sender, sentData: frames, options: framesNames, field: frameStructureField) { selectedValue in
            self.userSelectedFrame = selectedValue
        }
    }
    
    
    
    // MARK: - Button Functions
    private func goBack() {
        navigationController?.popViewController(animated: false)
    }
    private func cancelButtonTappedForGoBack() {
        navigationController?.popViewController(animated: false)
    }
    // Ressetting fields when cancel button is tapped after cost estimation
    private func cancelButtonTapped() {
        
        for (textField, defaultPlaceholder) in defaultPlaceholders {
            textField.text = nil
            textField.attributedPlaceholder = defaultPlaceholder
        }

        resetToggleSwitches(in: contentView)
            
            view.subviews.forEach { $0.removeFromSuperview() } // Remove all subviews
            viewDidLoad() // Recreate the UI
            
            
            buttonView.isHidden = false
            calculationView.isHidden = true
        
        for subview in contentView.subviews{
            if subview != contentView.subviews.last{
                subview.isUserInteractionEnabled = true
            }
        }
            
            DispatchQueue.main.async {
                self.scrollView.setContentOffset(.zero, animated: true)
            }
        }
    
    //MARK: - Cost Calculation Function
    private func CostCalculationCheck(){
        
        var checkingBool: Bool = false
        
        if (discountField.text?.isEmpty ?? true){
            discountField.text = "0"
        }
        
        estimateCostTextField.text = "xx,xxx/-"
        discountCostTextField.text = "xx,xxx/-"
        totalCostTextField.text = "xx,xxx/-"
        
        CheckFields(in: contentView)
        func CheckFields(in view: UIView) {
            for subview in view.subviews {
                if let textField = subview as? UITextField {
                    if (textField.text?.isEmpty ?? true){ // Check if empty
                        print(textField)
                        checkingBool = ((textField.text?.isEmpty) != nil)
                        showAlert(title: "Error", message: "Fill All Required (*) Fields", actionTitle: "OK")
                        return
                    }
                } else {
                    CheckFields(in: subview) // Recursively check nested views
                }
            }
            // If all fields are filled, proceed with cost calculation

        }
        if checkingBool == false{
                CostCalculation()
        }
        
    }
    private func CostCalculation(){
        
        buttonView.isHidden = true
        calculationView.isHidden = false
        
        for subview in contentView.subviews{
            if subview != contentView.subviews.last{
                subview.isUserInteractionEnabled = false
            }
        }
        
        userSelectedNetmetering = netmeteringSwitch.isOn ? 200000 : 0
        fireProtectorValue = fireProtectorSwitch.isOn ? 20000 : 0
        surgeProtectorValue = surgeProtectorSwitch.isOn ? 5000 : 0
        waterProofPipingValue = pipingSwitch.isOn ? 4500 : 0
        
        
        print(amountforSolarpanels)
        
        estimatedCost = userSelectedInverter + amountforSolarpanels + userSelectedNetmetering + fireProtectorValue + surgeProtectorValue + waterProofPipingValue
 
        if discountPercent != 0{
            discountCost = Int(Double(estimatedCost)*(discountPercent/100))
        }
        else{
            discountCost = 0
        }
        totalCost = estimatedCost - discountCost
        
        estimateCostTextField.text = "Rs." + String(estimatedCost) + "/-"
        discountCostTextField.text = "Rs." + String(discountCost) + "/-"
        totalCostTextField.text = "Rs." + String(totalCost) + "/-"

        estimateCostTextField.textColor = .blue
        discountCostTextField.textColor = .blue
        totalCostTextField.font = UIFont.systemFont(ofSize: 20)
        totalCostTextField.textColor = .blue
        
    }
    
    // MARK: - DropDown List And Selection
    private func dropdownVCSetup<T: DropDownItems>(_ sender: UIButton, sentData: [T],  options: [String], field: UITextField, selectionHandler: @escaping (Int) -> Void){
        
        let dropDown = DropDownViewController(options: options)
        dropDown.modalPresentationStyle = .popover
        dropDown.preferredContentSize = CGSize(width: 370, height: 170)
        
        if let popover = dropDown.popoverPresentationController {
            popover.sourceView = sender
            popover.sourceRect = sender.bounds
            popover.permittedArrowDirections = .up
            popover.delegate = self
        }
        dropDownSelection(dropDown: dropDown, sentData: sentData, field: field, selectionHandler: selectionHandler)
    }
    private func dropDownSelection<T: DropDownItems>(dropDown: DropDownViewController, sentData: [T], field: UITextField, selectionHandler: @escaping (Int) -> Void){
        dropDown.onSelect = {
            
            [weak self] selection in
            guard self != nil else { return }
            
            if let selectedDropDown = sentData.first(where: {$0.name == selection}) {
                field.text = selectedDropDown.name
                selectionHandler(selectedDropDown.value)
            }
        }
        present(dropDown, animated: true)
    }
    
    func adaptivePresentationStyle(for controller: UIPresentationController) -> UIModalPresentationStyle {
        return .none
    }
    
    // MARK: - Stepper Function
    @objc private func addNoOfSolarPanels() {
        
        noOfSolarPanelsField.text = "\(Int(noOfSolarPanelsStepper.value))"
        userSelectedNoOfSolarPanels = Int(noOfSolarPanelsStepper.value)
        print(userSelectedNoOfSolarPanels)
    }
    
    //
    // MARK: - Bottom anchor of content View setup
    private func setupContentBottomAnchor(){
        
        if let lastSubview = contentView.subviews.last {
            lastSubview.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 0).isActive = true
        }
        
    }
    private func resetToggleSwitches(in view: UIView) {
        for subview in view.subviews {
            if let toggleSwitch = subview as? CustomToggleSwitch {
                print("Found toggle switch:", toggleSwitch) // Debugging
                DispatchQueue.main.async {
                    toggleSwitch.isOn = false
                }
            } else {
                resetToggleSwitches(in: subview) // Recursively check nested views
            }
        }
    }
    
    // MARK: - Alert messages function
    func showAlert(title: String, message: String, actionTitle: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: actionTitle, style: .default, handler: nil))
        present(alert, animated: true)
    }
    
    //MARK: - USER DEFAULTS functions here to store data
    
    // loading stored data
    func loadSolarSystemInfoList() -> [SolarSystemInfo] {
        if let data = UserDefaults.standard.data(forKey: "SolarSystemRecords") {
            let decoder = JSONDecoder()
            if let savedSystems = try? decoder.decode([SolarSystemInfo].self, from: data) {
                return savedSystems
            }
        }
        return [] // Return an empty array if no data exists
    }
    
    // saving data
    func saveSolarSystemInfoList(_ systems: [SolarSystemInfo]) {
        let encoder = JSONEncoder()
        if let encodedData = try? encoder.encode(systems) {
            UserDefaults.standard.set(encodedData, forKey: "SolarSystemRecords")
        }
    }
    
    // adding data
    func addSolarSystemInfo(_ newSystem: SolarSystemInfo) -> Bool {
        var storedSystems = loadSolarSystemInfoList() // Load existing records

        // Check if house number already exists
        if storedSystems.contains(where: { $0.houseNo == newSystem.houseNo }) {
            return false // Duplicate house number, do not save
        }

        // Append new system and save updated list
        storedSystems.append(newSystem)
        saveSolarSystemInfoList(storedSystems)
        return true
    }
    
    // Save button function
    private func saveButtonTapped() {
        
        if addSolarSystemInfo(SolarSystemInfo(
            houseNo: houseNumberField.text!,
            houseAddress: addressField.text!,
            onGridSystemType: ongridSwitch.isOn,
            hybridSystemType: hybridSwitch.isOn,
            inverterType: inverterField.text!,
            solarPanelType: solarPanelField.text!,
            numberOfSolarPanels: userSelectedNoOfSolarPanels,
            frameType: frameStructureField.text!,
            netMetering: netmeteringSwitch.isOn,
            fireProtector: fireProtectorSwitch.isOn,
            surgeProtector: surgeProtectorSwitch.isOn,
            waterProofPiping: pipingSwitch.isOn,
            discount: discountPercent
        )) {
            showAlert(title: "Project Saved", message: "New solar system info saved successfully!", actionTitle: "Ok")

        } else {
            showAlert(title: "Saving Failed",message: "Error: A record with House No \(houseNumberField.text!) already exists!", actionTitle: "OK")
            
            contentView.subviews.first?.isUserInteractionEnabled = true
            addressField.isUserInteractionEnabled = false
            houseNumberField.isUserInteractionEnabled = true
            
            DispatchQueue.main.async {
                    self.scrollView.setContentOffset(.zero, animated: true)
                    
                }
        }
    }
    
    

    
}
#Preview {
    let navController = UINavigationController(rootViewController: DesignYourSolarSystem())
    return navController
}

