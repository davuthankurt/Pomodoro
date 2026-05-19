//
//  Untitled.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 21.01.2026.
//

import UIKit

final class OnboardingViewController: UIViewController {
    
    let stackView = UIStackView()
    
    let imageView = UIImageView()
    let titleLabel = UILabel()
    let subtitleLabel = UILabel()
    
    private let imageName: String
    
    init(imageName: String, titleText: String, subtitleText: String) {
        self.imageName = imageName
        super.init(nibName: nil, bundle: nil)
        imageView.image = UIImage(named: imageName)
        titleLabel.text = titleText
        subtitleLabel.text = subtitleText
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureContents()
        setConstraints()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if imageName == "Logo4.2" && imageView.layer.animation(forKey: "pulse") == nil {
            animateLogo()
        }
    }
}

extension OnboardingViewController {
    
    func configureContents(){
        configStack()
        configImageView()
        configTitle()
        configSubtitle()
    }
    
    func configStack() {
        view.addSubview(stackView)
        
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 20
    }
    func configImageView() {
        stackView.addArrangedSubview(imageView)
        
        imageView.contentMode = .scaleAspectFit
        imageView.layer.cornerRadius = 12
        imageView.clipsToBounds = true
        imageView.layer.masksToBounds = true
        if let image = imageView.image {
            let ratio = image.size.height / image.size.width
            
            imageView.heightAnchor.constraint(equalTo: imageView.widthAnchor, multiplier: ratio).isActive = true
        }
    }
    
    func animateLogo() {
        let animation = CABasicAnimation(keyPath: "transform.scale")
        animation.fromValue = 1.0
        animation.toValue = 1.1
        animation.duration = 1.5
        animation.autoreverses = true
        animation.repeatCount = .infinity
        animation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)

        imageView.layer.add(animation, forKey: "pulse")
    }
    
    func configTitle() {
        stackView.addArrangedSubview(titleLabel)
        
        titleLabel.font = UIFont(name: "MarkerFelt-Thin", size: 40)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 2
    }
    
    func configSubtitle() {
        stackView.addArrangedSubview(subtitleLabel)
        
        subtitleLabel.font = UIFont.preferredFont(forTextStyle: .body)
        subtitleLabel.numberOfLines = 0
        subtitleLabel.textColor = .white
        subtitleLabel.textAlignment = .center
    }
    
    
    
    func setConstraints() {
        stackView.translatesAutoresizingMaskIntoConstraints = false
        imageView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -20),
            subtitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            subtitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
        ])
        
        if imageName == "Logo4.2" {
            imageView.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, multiplier: 0.8).isActive = true
        } else {
            imageView.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, multiplier: 0.9).isActive = true
        }
    }
}
