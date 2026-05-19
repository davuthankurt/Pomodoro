//
//  SelectPetCell.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 28.01.2026.
//

import UIKit
import RevenueCat

final class SelectPetCell: UICollectionViewCell {
    
    var petImage = UIImageView()
    
    let config = UIImage.SymbolConfiguration(pointSize: 25, weight: .bold)
    
    override var isSelected: Bool {
        didSet {
            updateSelectionAppearance()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupViews()
        setupConstraints()
        updateSelectionAppearance()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        configureContentView()
        configureImage()
    }
    
    private func configureContentView() {
        contentView.layer.cornerRadius = 16
        contentView.backgroundColor = .myDark2
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOpacity = 1
        contentView.layer.shadowOffset = CGSize(width: 0, height: 0)
        contentView.layer.shadowRadius = 4
    }
    
    private func configureImage() {
        contentView.addSubview(petImage)

        petImage.contentMode = .scaleAspectFit
    }
    
    private func setupConstraints() {
        
        petImage.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            petImage.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
//            petImage.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
//            petImage.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.7),
            petImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            petImage.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            petImage.widthAnchor.constraint(lessThanOrEqualTo: contentView.widthAnchor, multiplier: 1)
        ])
    }
        
    private func updateSelectionAppearance() {
        if isSelected {
            contentView.layer.shadowColor = UIColor.myBlue.cgColor
            contentView.layer.shadowOpacity = 0.9
            contentView.layer.shadowRadius = 6
            contentView.layer.borderWidth = 1.5
            contentView.layer.borderColor = UIColor.myBlue.cgColor
        } else {
            contentView.layer.shadowColor = UIColor.black.cgColor
            contentView.layer.shadowOpacity = 1
            contentView.layer.shadowRadius = 4
            contentView.layer.borderWidth = 0
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        updateSelectionAppearance()
    }
    
    func configureCell(with pet: PetModel, at index: Int) {
        petImage.image = UIImage(named: pet.happy)
        
        let isUnlocked = index == 0 || SubscriptionManager.shared.isPremium
        
        if isUnlocked {
            petImage.alpha = 1.0
            contentView.subviews.filter { $0 is UIImageView && $0 != petImage }.forEach { $0.removeFromSuperview() }
        } else {
            petImage.alpha = 0.5
            addLockIcon()
        }
    }
    
    private func addLockIcon() {
        let lockImageView = UIImageView()
        lockImageView.image = UIImage(systemName: "lock.fill", withConfiguration: config)
        lockImageView.tintColor = .white
        contentView.addSubview(lockImageView)
        
        lockImageView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            lockImageView.rightAnchor.constraint(equalTo: contentView.rightAnchor, constant: -4),
            lockImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -4),
            lockImageView.heightAnchor.constraint(equalToConstant: 20),
            lockImageView.widthAnchor.constraint(equalToConstant: 20)
        ])
    }
}
