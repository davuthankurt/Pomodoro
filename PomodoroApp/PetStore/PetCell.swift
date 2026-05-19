//
//  PetCell.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 16.01.2026.
//

import UIKit

final class PetCell: UICollectionViewCell {
    
    var petImage = UIImageView()
    var petName = UILabel()
    var imageContainer = UIView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        configureContentView()
        configureName()
        configureContainer()
        configureImage()
    }
    
    private func configureContentView() {
        contentView.layer.cornerRadius = 16
        contentView.backgroundColor = .myLightDark3
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOpacity = 1
        contentView.layer.shadowOffset = CGSize(width: 0, height: 0)
        contentView.layer.shadowRadius = 4
    }
    
    private func configureName() {
        contentView.addSubview(petName)
        
        petName.text = ""
        petName.textAlignment = .center
        petName.font = UIFont.boldSystemFont(ofSize: 20)
        petName.textColor = .white
    }
    
    private func configureContainer() {
        contentView.addSubview(imageContainer)
        
        imageContainer.backgroundColor = .myDark2
        imageContainer.layer.cornerRadius = 16
        imageContainer.clipsToBounds = true
    }
    
    private func configureImage() {
        imageContainer.addSubview(petImage)

        petImage.contentMode = .scaleAspectFit
    }
    
    private func setupConstraints() {
        imageContainer.translatesAutoresizingMaskIntoConstraints = false
        petImage.translatesAutoresizingMaskIntoConstraints = false
        petName.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            imageContainer.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            imageContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            imageContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            imageContainer.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.7),
            petImage.topAnchor.constraint(equalTo: imageContainer.topAnchor, constant: 12),
            petImage.leadingAnchor.constraint(equalTo: imageContainer.leadingAnchor, constant: 12),
            petImage.trailingAnchor.constraint(equalTo: imageContainer.trailingAnchor, constant: -12),
            petImage.bottomAnchor.constraint(equalTo: imageContainer.bottomAnchor, constant: -12),
            petName.topAnchor.constraint(equalTo: petImage.bottomAnchor, constant: 10),
            petName.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            petName.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            petName.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10)
        ])
    }
    
    func configureCell(with pet: PetModel) {
        petImage.image = UIImage(named: pet.happy)
        petName.text = pet.displayName
    }
}
