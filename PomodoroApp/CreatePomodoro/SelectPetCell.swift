//
//  SelectPetCell.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 28.01.2026.
//

import UIKit

final class SelectPetCell: UICollectionViewCell {
    
    var petImage = UIImageView()
    var imageContainer = UIView()
    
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
//        configureContainer()
        configureImage()
    }
    
    private func configureContentView() {
        contentView.layer.cornerRadius = 16
        contentView.backgroundColor = .myDark
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOpacity = 1
        contentView.layer.shadowOffset = CGSize(width: 0, height: 0)
        contentView.layer.shadowRadius = 4
    }
    
//    private func configureContainer() {
//        contentView.addSubview(imageContainer)
//        
//        imageContainer.backgroundColor = .myLightDark
//        imageContainer.layer.cornerRadius = 16
//        imageContainer.clipsToBounds = true
//    }
    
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

    
    func configureCell(with pet: PetModel) {
        petImage.image = UIImage(named: pet.happy)
    }
    
    
}
