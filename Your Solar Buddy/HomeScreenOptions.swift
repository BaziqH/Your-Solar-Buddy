import UIKit

protocol ButtonCellDelegate: AnyObject {
    
    func navigateToScreen(for index: Int)
}


class HomeOptionsCollectionView: UIView, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, ButtonCellDelegate {
    
    private let buttonTitles = ["Automated      Design", "Design Your Solar System", "Saved Projects", "Our Plans"]
    weak var parentViewController: UIViewController?

    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 10
        layout.minimumLineSpacing = 10

        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(ButtonCell.self, forCellWithReuseIdentifier: "ButtonCell")
        return collectionView
    }()

    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCollectionView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupCollectionView() {
        addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        collectionView.layoutIfNeeded() // Force layout update
    }

    // MARK: - UICollectionViewDataSource
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return buttonTitles.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ButtonCell", for: indexPath) as! ButtonCell
        cell.configure(title: buttonTitles[indexPath.item], index: indexPath.item)
        cell.delegate = self
        return cell
    }

    // MARK: - UICollectionViewDelegateFlowLayout
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let screenWidth = collectionView.frame.width
        let isWideScreen = screenWidth > 600
        let columns: CGFloat = isWideScreen ? 4 : 2
        let spacing: CGFloat = 10 * (columns - 1)
        let buttonWidth = (screenWidth - spacing) / columns
        return CGSize(width: buttonWidth, height: 150)
    }
    
    func navigateToScreen(for index: Int) {
        guard let parentVC = parentViewController else {return}
        var screen: UIViewController?
        
        switch index {
        case 1:
            screen = DesignYourSolarSystem()
        case 2:
            screen = SavedProjects()
        default:
            return
        }
        
        if let screen = screen {
        screen.navigationItem.leftBarButtonItem = UIBarButtonItem(customView: UIView())
        parentVC.navigationController?.pushViewController(screen, animated: false)
        }
    }
}

// MARK: - Custom UICollectionViewCell for Buttons
class ButtonCell: UICollectionViewCell {
    private let button = UIButton()
    weak var delegate: ButtonCellDelegate?

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(button)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 30
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        button.titleLabel?.numberOfLines = 2 // Allows multiline titles
        button.titleLabel?.lineBreakMode = .byWordWrapping
        button.titleLabel?.textAlignment = .center
        button.contentVerticalAlignment = .center // Positions text at the bottom

        NSLayoutConstraint.activate([
            button.topAnchor.constraint(equalTo: contentView.topAnchor),
            button.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            button.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            button.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
        
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(title: String, index: Int) {
        button.setTitle(title, for: .normal)
        button.tag = index
        
        let colorlightblue = UIColor.systemBlue.withAlphaComponent(0.8)
        if index == 1 || index == 2 {
            button.backgroundColor = colorlightblue
            }
        }
    @objc private func buttonTapped() {
        delegate?.navigateToScreen(for: button.tag)
    }
}


#Preview()
{
    HomeOptionsCollectionView()
}
