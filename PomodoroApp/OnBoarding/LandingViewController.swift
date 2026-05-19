//
//  LandingViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 8.03.2026.
//

import  UIKit
import SafariServices

final class LandingViewController: UIViewController {
    
    let userDefaults = UserDefaults.standard
    var startButton = UIButton()
    var landingImage = UIImageView()
    var privacyPolicy = UIButton(type: .system)
    var termsConditions = UIButton(type: .system)
    var buttonContainer = UIStackView()
    var agreement = UILabel()
    var landingLabel = UILabel()
    var bottomLayer: CALayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureContents()
        setConstraints()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        setButtonVisual()
        setImageVisual()
    }
}

extension LandingViewController {
    
    private func configureContents() {
        configureView()
        configureImage()
        configureLabel()
        configureStartButton()
        configureAgreement()
        configureContainer()
        configurePrivacy()
        configureTerms()
    }
    
    private func configureView() {
        
        view.backgroundColor = UIColor(red: 0/256, green: 0/256, blue: 64/256, alpha: 1)
        //        view.backgroundColor = .black
    }
    
    private func configureImage() {
        view.addSubview(landingImage)
        view.sendSubviewToBack(landingImage)
        
        landingImage.contentMode = .scaleAspectFill
        landingImage.clipsToBounds = true
        landingImage.image = UIImage(named: "landing")
    }
    
    private func setImageVisual() {
        let gradient = CAGradientLayer()
        
        gradient.frame = landingImage.bounds
        gradient.locations = [0.8, 1]
        gradient.colors = [
            UIColor.clear.cgColor,
            UIColor(red: 0/256, green: 0/256, blue: 64/256, alpha: 1).cgColor
            //            UIColor.black.cgColor
        ]
        
        landingImage.layer.addSublayer(gradient)
    }
    
    private func configureLabel() {
        view.addSubview(landingLabel)
        
        landingLabel.text = "Stay focused. Keep your pets happy."
        landingLabel.textColor = .white
        landingLabel.font = UIFont.systemFont(ofSize: 26, weight: .bold)
        landingLabel.numberOfLines = 0
        landingLabel.textAlignment = .left
    }
    
    private func configureStartButton() {
        view.addSubview(startButton)
        
        startButton.setTitle("Get Started", for: .normal)
        startButton.setTitleColor(UIColor(red: 16/256, green: 55/256, blue: 92/256, alpha: 1), for: .normal)
        startButton.backgroundColor = UIColor(red: 239/256, green: 238/256, blue: 234/256, alpha: 1)
        startButton.layer.cornerRadius = 8
        startButton.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        startButton.addTarget(self, action: #selector(landingAction), for: .touchUpInside)
    }
    
    private func setButtonVisual() {
        bottomLayer?.removeFromSuperlayer()
        
        let layer = CALayer()
        layer.cornerRadius = 8
        layer.backgroundColor = UIColor.lightGray.cgColor
        
        layer.frame = CGRect(
            x: startButton.frame.minX - 1,
            y: startButton.frame.minY,
            width: startButton.bounds.width + 2,
            height: startButton.bounds.height + 4
        )
        view.layer.insertSublayer(layer, below: startButton.layer)
        bottomLayer = layer
    }
    
    private func configureAgreement() {
        view.addSubview(agreement)
        
        agreement.text = "By using the app you agree to"
        agreement.font = UIFont.systemFont(ofSize: 12)
        agreement.textColor = .white
        agreement.textAlignment = .center
    }
    private func configureContainer() {
        view.addSubview(buttonContainer)
        
        buttonContainer.axis = .horizontal
        buttonContainer.alignment = .center
        buttonContainer.distribution = .equalCentering
        buttonContainer.spacing = 20
    }
    private func configurePrivacy(){
        buttonContainer.addArrangedSubview(privacyPolicy)
        
        let attributedString = NSAttributedString(
            string: "Privacy Policy",
            attributes: [
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .font: UIFont.systemFont(ofSize: 12),
                .underlineColor: UIColor.white,
                .foregroundColor: UIColor.white
            ])
        
        privacyPolicy.setAttributedTitle(attributedString, for: .normal)
        privacyPolicy.addTarget(self, action: #selector(showPrivacy), for: .touchUpInside)
    }
    
    private func configureTerms(){
        buttonContainer.addArrangedSubview(termsConditions)
        let attributedString = NSAttributedString(
            string: "Terms & Conditions",
            attributes: [
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .font: UIFont.systemFont(ofSize: 12),
                .underlineColor: UIColor.white,
                .foregroundColor: UIColor.white
            ])
        termsConditions.setAttributedTitle(attributedString, for: .normal)
        termsConditions.addTarget(self, action: #selector(showTerms), for: .touchUpInside)
    }
    
    private func setConstraints() {
        startButton.translatesAutoresizingMaskIntoConstraints = false
        landingImage.translatesAutoresizingMaskIntoConstraints = false
        buttonContainer.translatesAutoresizingMaskIntoConstraints = false
        agreement.translatesAutoresizingMaskIntoConstraints = false
        landingLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            landingImage.topAnchor.constraint(equalTo: view.topAnchor),
            landingImage.widthAnchor.constraint(equalTo: view.widthAnchor),
            landingImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            landingImage.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.8),
            
            startButton.topAnchor.constraint(equalToSystemSpacingBelow: landingLabel.bottomAnchor, multiplier: 2),
            landingLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            landingLabel.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            
            agreement.topAnchor.constraint(equalToSystemSpacingBelow: startButton.bottomAnchor, multiplier: 3),
            
            startButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            startButton.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            startButton.heightAnchor.constraint(equalTo: view.widthAnchor,  multiplier: 0.15),
            
            view.safeAreaLayoutGuide.bottomAnchor.constraint(equalToSystemSpacingBelow: buttonContainer.bottomAnchor, multiplier: 1),
            buttonContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            buttonContainer.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.6),
            
            buttonContainer.topAnchor.constraint(equalToSystemSpacingBelow: agreement.bottomAnchor, multiplier: 1),
            agreement.widthAnchor.constraint(equalTo: buttonContainer.widthAnchor),
            agreement.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            agreement.heightAnchor.constraint(equalToConstant: 30)
        ])
    }
}

extension LandingViewController {
    
    func showSafari(url: URL) {
        let safariVC = SFSafariViewController(url: url)
        safariVC.modalPresentationStyle = .overCurrentContext
        present(safariVC, animated: true)
    }
    
    func navigateToMainScreen() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first else { return }
        
        app.router.start(window: window)
    }
    
    @objc
    func landingAction() {
        userDefaults.set(true, forKey: "HasOnboardCompleted")
        navigateToMainScreen()
    }
    
    @objc
    func showPrivacy(){
        guard let url = URL(string: "https://sites.google.com/view/petpomodoro-privacypolicy/ana-sayfa") else { return }
        showSafari(url: url)
    }
    
    @objc
    func showTerms(){
        guard let url = URL(string: "https://sites.google.com/view/petpomodoro-termsconditions/ana-sayfa") else { return }
        showSafari(url: url)
    }
}
