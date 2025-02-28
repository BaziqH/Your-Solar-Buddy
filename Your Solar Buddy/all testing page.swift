import UIKit


class SolarViewController: UIViewController {

    // UI Elements
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let textField1 = UITextField()
    private let textField2 = UITextField()
    
    private let cancelButton = UIButton()

    // Store default values
    private var defaultFieldValues: [UITextField: String] = [:]
    private var defaultPlaceholders: [UITextField: NSAttributedString] = [:]

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        storeDefaultValues()
    }

    private func setupUI() {
        view.backgroundColor = .white
        
        // ScrollView setup
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        // Configure Text Fields
        configureTextField(textField1, placeholder: "Enter value 1")
        configureTextField(textField2, placeholder: "Enter value 2")

        // Configure Cancel Button
        configureButton(cancelButton, title: "Cancel", action: #selector(cancelButtonTapped))

        // Add Views
        contentView.addSubview(textField1)
        contentView.addSubview(textField2)
        contentView.addSubview(cancelButton)

        // Layout Constraints
        NSLayoutConstraint.activate([
            textField1.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 30),
            textField1.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            textField1.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            textField1.heightAnchor.constraint(equalToConstant: 40),

            textField2.topAnchor.constraint(equalTo: textField1.bottomAnchor, constant: 20),
            textField2.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            textField2.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            textField2.heightAnchor.constraint(equalToConstant: 40),

            cancelButton.topAnchor.constraint(equalTo: textField2.bottomAnchor, constant: 30),
            cancelButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            cancelButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
    private func configureTextField(_ textField: UITextField, placeholder: String) {
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.borderStyle = .roundedRect
        textField.placeholder = placeholder
        
        let attributedPlaceholder = NSAttributedString(string: placeholder, attributes: [.foregroundColor: UIColor.gray])
        textField.attributedPlaceholder = attributedPlaceholder
        
        // Store default placeholders
        defaultPlaceholders[textField] = attributedPlaceholder
    }

    private func configureButton(_ button: UIButton, title: String, action: Selector) {
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .red
        button.layer.cornerRadius = 5
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: action, for: .touchUpInside)
    }

    private func storeDefaultValues() {
        for subview in contentView.subviews {
            if let textField = subview as? UITextField {
                defaultFieldValues[textField] = textField.text ?? ""
                print(textField.text ?? "0")
            }
        }
    }

    @objc private func cancelButtonTapped() {
//         Reset fields to default values
        for (textField, defaultText) in defaultFieldValues {
            textField.text = defaultText
        }
        
        for (textField, defaultPlaceholder) in defaultPlaceholders {
            textField.attributedPlaceholder = defaultPlaceholder
            print(defaultPlaceholder)
        }

        // Scroll to top
        scrollView.bouncesVertically = true
        scrollView.setContentOffset(.zero, animated: true)
    }
}
//#Preview
//{
//    SolarViewController()
//}
