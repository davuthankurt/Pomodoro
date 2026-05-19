//
//  CatalogViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 21.04.2026.
//

import UIKit

final class CatalogViewController: UIViewController {
    
    var pet: PetModel?
    
    private let contentView: UIView = {
        let view = UIView()
        view.backgroundColor = .myDark2
        view.layer.cornerRadius = 20
//        view.layer.borderWidth = 4
//        view.layer.borderColor = UIColor.white.cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .myBlue
        label.font = .boldSystemFont(ofSize: 22)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var closeButton: UIButton = {
        let btn = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .bold)
        let image = UIImage(systemName: "xmark", withConfiguration: config)
        
        btn.setImage(image, for: .normal)
        btn.tintColor = .white
        btn.addTarget(self, action: #selector(dismissPopup), for: .touchUpInside)
        btn.translatesAutoresizingMaskIntoConstraints = false
        
        return btn
    }()
    
    private let containerStack = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        configureContent()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        view.addSubview(contentView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(containerStack)
        contentView.addSubview(closeButton)
        
        containerStack.axis = .vertical
        containerStack.spacing = 4
        containerStack.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            contentView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            contentView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            contentView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.85),
            
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            containerStack.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            containerStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            closeButton.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            closeButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            closeButton.widthAnchor.constraint(equalToConstant: 32),
            closeButton.heightAnchor.constraint(equalToConstant: 32),
            containerStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16)
        ])
    }
    
    private func configureContent() {
        guard let pet else { return }
        
        titleLabel.text = "\(pet.displayName)"
        
        let big = makeImage(pet.normal)
        let small1 = makeImage(pet.sleeping)
        let small2 = makeImage(pet.sad)
        let bottom = makeImage(pet.happy)
        
        let rightStack = UIStackView(arrangedSubviews: [small1, small2])
        rightStack.axis = .vertical
        rightStack.spacing = 4
        rightStack.distribution = .fillEqually
        
        let topStack = UIStackView(arrangedSubviews: [big, rightStack])
        topStack.axis = .horizontal
        topStack.spacing = 4
        topStack.distribution = .fill
        
        big.widthAnchor.constraint(equalTo: topStack.widthAnchor, multiplier: 0.6).isActive = true
        big.heightAnchor.constraint(equalTo: big.widthAnchor, multiplier: 1.2).isActive = true
        
        small1.heightAnchor.constraint(equalTo: small1.widthAnchor).isActive = true
        small2.heightAnchor.constraint(equalTo: small2.widthAnchor).isActive = true
        bottom.heightAnchor.constraint(equalTo: bottom.widthAnchor, multiplier: 0.6).isActive = true
        
        containerStack.addArrangedSubview(topStack)
        containerStack.addArrangedSubview(bottom)
    }
    
    private func makeImage(_ name: String) -> UIView {
        let container = UIView()
//        container.backgroundColor = .clear
        let iv = UIImageView()
        
        iv.image = UIImage(named: name)
        iv.contentMode = .scaleAspectFit
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false

        container.layer.cornerRadius = 12
//        container.layer.borderWidth = 2
//        container.layer.borderColor = UIColor.black.cgColor
        container.backgroundColor = .myLightDark3
        container.clipsToBounds = true
        container.addSubview(iv)

        NSLayoutConstraint.activate([
            iv.topAnchor.constraint(equalTo: container.topAnchor, constant: 6),
            iv.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -6),
            iv.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 6),
            iv.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -6)
        ])
        return container
    }
    
    @objc private func dismissPopup() {
        dismiss(animated: true)
    }
}
