//
//  PremiumViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 3.04.2026.
//

import UIKit
import RevenueCat
import SafariServices

final class PaywallViewController: UIViewController {
 
    var viewModel: PaywallViewModelProtocol? {
        didSet {
            viewModel?.delegate = self
        }
    }
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.distribution = .equalSpacing
        stack.alignment = .fill
        return stack
    }()
    
    private var closeButton = UIButton()
    private var paywallImage = UIImageView()
    
    private var titleView = UIView()
    private var paywallTitle = UILabel()
    private var plusTitle = UILabel()

    private var premiumLabel: UILabel = {
       let lbl = UILabel()
        lbl.text = "Become a Plus member to gain"
        lbl.textColor = .gray
        lbl.textAlignment = .center
        lbl.font = UIFont.systemFont(ofSize: 17)
        
        return lbl
    }()
    private var premiumCheckmark = UILabel()
    private var separator: UIView = {
        let sp = UIView()
        sp.backgroundColor = .black.withAlphaComponent(0.3)
        return sp
    }()
    private var premiumCheckmark2 = UILabel()
    
    let middleContainer = UIView()
    private var continueButton = UIButton()
    
    var privacyPolicy = UIButton(type: .system)
    var termsConditions = UIButton(type: .system)
    private var restoreButton = UIButton(type: .system)
    var buttonContainer = UIStackView()
    
    let config = UIImage.SymbolConfiguration(pointSize: 30, weight: .bold)
    let config2 = UIImage.SymbolConfiguration(pointSize: 20, weight: .bold)
    let attrbts: [NSAttributedString.Key: Any] = [
//        .underlineStyle: NSUnderlineStyle.single.rawValue,
        .font: UIFont.systemFont(ofSize: 13),
//        .underlineColor: UIColor.myBlue.withAlphaComponent(0.5),
        .foregroundColor: UIColor.white
    ]

    private let loadingOverlay: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        view.alpha = 0
        return view
    }()

    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = .white
        return indicator
    }()
    
    let scrollView = UIScrollView()
    let contentView = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewModel?.getOfferings()
        configureContents()
        setConstraints()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        setImageVisual()
        plusTitle.layer.cornerRadius = plusTitle.frame.height / 2
        setContinueButtonVisual()
    }
    private func configureContents() {
        configureView()
        configureCloseButton()
        configurePaywallImage()
        configTitleView()
        configureTitle()
        configPlusLabel()
        configurePremiumCheckmark1()
        configurePremiumCheckmark2()
        addStackView()
        configureContinueButton()
        configureContainer()
        configureTerms()
        configurePrivacy()
        configureRestore()
        configureOverlay()
    }
    
    private func configureView() {
        view.backgroundColor = .myDark2
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        scrollView.showsVerticalScrollIndicator = false
        scrollView.alwaysBounceVertical = false // 🔥 önemli
        
    }
    
    private func addStackView() {
        contentView.addSubview(middleContainer)
        middleContainer.addSubview(stackView)
    }
    
    private func configureCloseButton() {
        view.addSubview(closeButton)
        
        closeButton.setImage(UIImage(systemName: "xmark.circle", withConfiguration: config), for: .normal)
        closeButton.tintColor = .white.withAlphaComponent(0.7)
        closeButton.backgroundColor = .clear
        closeButton.addTarget(self, action: #selector(closeButtonAction), for: .touchUpInside)
    }
    private func configurePaywallImage() {
        view.addSubview(paywallImage)
        view.sendSubviewToBack(paywallImage)
        
        paywallImage.image = UIImage(named: "paywall-square")
        paywallImage.contentMode = .scaleAspectFill
        paywallImage.clipsToBounds = true
    }
    
    private func setImageVisual() {
        let gradient = CAGradientLayer()
        
        gradient.frame = paywallImage.bounds
        gradient.locations = [0.8, 1]
        gradient.colors = [
            UIColor.clear.cgColor,
            UIColor.myDark2.cgColor
        ]
        
        paywallImage.layer.addSublayer(gradient)
    }
    
    private func setContinueButtonVisual() {
        continueButton.layer.sublayers?.forEach { layer in
            if layer is CAGradientLayer {
                layer.removeFromSuperlayer()
            }
        }
        
        let gradient = CAGradientLayer()
        
        gradient.frame = continueButton.bounds
        gradient.cornerRadius = continueButton.layer.cornerRadius
        gradient.locations = [0, 1]
        gradient.startPoint = CGPoint(x: 0, y: 0.5)
        gradient.endPoint = CGPoint(x: 1, y: 0.5)
        gradient.colors = [
   
            UIColor(red: 20/255, green: 55/255, blue: 255/255, alpha: 1).cgColor,
            UIColor.myBlue.cgColor,
            
//            UIColor(red: 48/255, green: 28/255, blue: 160/255, alpha: 1).cgColor,
//            UIColor.myBlue.cgColor,
            
//            UIColor(red: 171/255, green: 167/255, blue: 243/255, alpha: 1).cgColor,
//            UIColor(red: 0/255, green: 0/255, blue: 64/255, alpha: 1).cgColor,
//            UIColor(red: 20/255, green: 55/255, blue: 255/255, alpha: 1).cgColor,
            
        ]
       
        continueButton.layer.insertSublayer(gradient, at: 0)
    }
    
    private func configTitleView() {
        view.addSubview(titleView)
        contentView.addSubview(premiumLabel)
    }
    private func configureTitle() {
        titleView.addSubview(paywallTitle)
        
        paywallTitle.text = "Pet Pomodoro"
        paywallTitle.font = UIFont.systemFont(ofSize: 26, weight: .bold)
        paywallTitle.textColor = .white
        paywallTitle.textAlignment = .center
    }
    private func configPlusLabel() {
        titleView.addSubview(plusTitle)
        
        plusTitle.text = "Plus"
        plusTitle.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        plusTitle.textColor = .white
        plusTitle.backgroundColor = .myBlue
        plusTitle.layer.cornerRadius = 15
        plusTitle.layer.masksToBounds = true
        plusTitle.textAlignment = .center
    }

    private func configurePremiumCheckmark1() {
//        view.addSubview(premiumCheckmark)
        contentView.addSubview(premiumCheckmark)
        
        premiumCheckmark.text = "Access to all pets. ✓"
        premiumCheckmark.textColor = .white
        premiumCheckmark.textAlignment = .center
        premiumCheckmark.font = UIFont.systemFont(ofSize: 20)
        
//        view.addSubview(separator)
        contentView.addSubview(separator)
    }
    private func configurePremiumCheckmark2() {
//        view.addSubview(premiumCheckmark2)
        contentView.addSubview(premiumCheckmark2)
        
        premiumCheckmark2.text = "Unlimited pomodoros. ✓"
        premiumCheckmark2.textColor = .white
        premiumCheckmark2.textAlignment = .center
        premiumCheckmark2.font = UIFont.systemFont(ofSize: 20)
    }
    
    private func configureContinueButton() {
        view.addSubview(continueButton)
        
        continueButton.setTitle("Continue", for: .normal)
        continueButton.setTitleColor(.white, for: .normal)
        continueButton.titleLabel?.font = UIFont.systemFont(ofSize: 26, weight: .bold)
        continueButton.layer.cornerRadius = 20
        continueButton.addTarget(self, action: #selector(continueAction), for: .touchUpInside)
    }
    
    private func configureContainer() {
        view.addSubview(buttonContainer)
        
        buttonContainer.axis = .horizontal
        buttonContainer.alignment = .center
        buttonContainer.distribution = .fillProportionally
        buttonContainer.spacing = 50
    }
    
    private func configureTerms(){
        buttonContainer.addArrangedSubview(termsConditions)

        termsConditions.setAttributedTitle(NSAttributedString(string: "Terms", attributes: attrbts), for: .normal)
        termsConditions.addTarget(self, action: #selector(showTerms), for: .touchUpInside)
    }
    
    private func configurePrivacy(){
        buttonContainer.addArrangedSubview(privacyPolicy)
        
        privacyPolicy.setAttributedTitle(NSAttributedString(string: "Privacy", attributes: attrbts), for: .normal)
        privacyPolicy.addTarget(self, action: #selector(showPrivacy), for: .touchUpInside)
    }
    
    private func configureRestore() {
        buttonContainer.addArrangedSubview(restoreButton)

        restoreButton.setAttributedTitle(NSAttributedString(string: "Restore", attributes: attrbts), for: .normal)
        restoreButton.addTarget(self, action: #selector(restoreAction), for: .touchUpInside)
    }
 
    private func createSubscriptionButtons(for packages: [Package]) {
        
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        let monthlyPackage = packages.first { $0.packageType == .monthly }
        let monthlyPrice = (monthlyPackage?.storeProduct.price as? NSDecimalNumber)?.doubleValue
        
        
        for (index, package) in packages.enumerated() {
            
            let button = SubscriptionButton()
            button.tag = index
            
            button.configure(
                package: package,
                monthlyPrice: monthlyPrice
            )
            
            button.addTarget(self, action: #selector(subscriptionButtonTapped), for: .touchUpInside)
            
            stackView.addArrangedSubview(button)
        }
    }
    
    private func configureOverlay() {
        view.addSubview(loadingOverlay)
        loadingOverlay.addSubview(activityIndicator)
    }
    private func showLoading() {
        
        view.isUserInteractionEnabled = false
        closeButton.isEnabled = false
        
        UIView.animate(withDuration: 0.25) {
            self.loadingOverlay.alpha = 1
        }
        activityIndicator.startAnimating()
    }

    private func hideLoading() {
        DispatchQueue.main.async {
            self.view.isUserInteractionEnabled = true
            self.closeButton.isEnabled = true
            
            UIView.animate(withDuration: 0.25) {
                self.loadingOverlay.alpha = 0
            }
            self.activityIndicator.stopAnimating()
        }
    }
    
    private func setConstraints() {

        paywallImage.snp.makeConstraints { make in
            make.top.left.right.equalTo(view.safeAreaLayoutGuide)
//            make.height.equalToSuperview().dividedBy(2.5)
            make.height.lessThanOrEqualToSuperview().multipliedBy(0.4)
        }
        
        scrollView.snp.makeConstraints { make in
            make.top.equalTo(paywallImage.snp.bottom)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalTo(continueButton.snp.top)
        }
        
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalToSuperview()
            make.height.greaterThanOrEqualToSuperview()
        }
        
        titleView.snp.makeConstraints { make in
            make.centerY.equalTo(paywallImage.snp.bottom).multipliedBy(0.9)
            make.centerX.equalTo(view)
            make.width.equalTo(view).multipliedBy(0.7)
            make.height.equalTo(50)
        }

        paywallTitle.snp.makeConstraints { make in
            make.centerX.equalTo(view).offset(-30)
            make.centerY.equalToSuperview()
        }

        plusTitle.snp.makeConstraints { make in
            make.left.equalTo(paywallTitle.snp.right).offset(12)
            make.centerY.equalToSuperview()
            make.width.equalTo(60)
            make.height.equalTo(30)
        }
        
        premiumLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(contentView.snp.top)
        }
        
        premiumCheckmark.snp.makeConstraints { make in
            make.top.equalTo(premiumLabel.snp.bottom).offset(12)
            make.width.equalToSuperview().multipliedBy(0.9)
            make.centerX.equalToSuperview()
        }
        
        separator.snp.makeConstraints { make in
            make.top.equalTo(premiumCheckmark.snp.bottom).offset(8)
            make.height.equalTo(1)
            make.width.equalToSuperview().multipliedBy(0.9)
            make.centerX.equalToSuperview()
        }
        
        premiumCheckmark2.snp.makeConstraints { make in
            make.top.equalTo(separator.snp.bottom).offset(8)
            make.width.equalToSuperview().multipliedBy(0.9)
            make.centerX.equalToSuperview()
        }
        
        closeButton.snp.makeConstraints { make in
            make.top.left.equalTo(paywallImage).offset(20)
        }
        
        middleContainer.snp.makeConstraints { make in
            make.top.equalTo(premiumCheckmark2.snp.bottom).offset(12)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalToSuperview().offset(-12)
        }
        
        stackView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            
            make.top.greaterThanOrEqualToSuperview()
            make.bottom.lessThanOrEqualToSuperview()
            
            make.width.equalToSuperview().multipliedBy(0.9)
        }
        
        buttonContainer.snp.makeConstraints { make in
            make.bottom.centerX.equalTo(view.safeAreaLayoutGuide)
            make.width.lessThanOrEqualTo(view.safeAreaLayoutGuide)
            
        }
        
        continueButton.snp.makeConstraints { make in
            make.bottom.equalTo(buttonContainer.snp.top).offset(-12)
            make.height.equalTo(50)
            make.width.equalToSuperview().multipliedBy(0.9)
            make.centerX.equalToSuperview()
        }
        
        loadingOverlay.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
            
        activityIndicator.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }
}

extension PaywallViewController {

    @objc
    private func subscriptionButtonTapped(_ sender: UIButton) {
        
        if sender.isSelected { return }
        
        stackView.arrangedSubviews.forEach { view in
            guard let button = view as? SubscriptionButton else { return }
            button.isSelected = false
        }
        
        sender.isSelected = true
        viewModel?.subscriptionButtonAction(sender.tag)
    }
    
    @objc
    private func closeButtonAction() {
        dismiss(animated: true)
    }
    
    @objc
    private func continueAction() {
        viewModel?.purchase()
    }
    
    @objc
    private func showPrivacy() {
        guard let url = URL(string: "https://sites.google.com/view/petpomodoro-privacypolicy/ana-sayfa") else { return }
        showSafari(url: url)
    }
    
    @objc
    private func showTerms() {
        guard let url = URL(string: "https://sites.google.com/view/petpomodoro-termsconditions/ana-sayfa") else { return }
        showSafari(url: url)
    }
    
    @objc
    private func restoreAction() {
        viewModel?.restore { [weak self] success in
            guard let self else { return }
            
            if success {
                dismiss(animated: true)
            } else {
                let alert = UIAlertController(
                    title: "Restore Failed",
                    message: "We were unable to restore your purchases. Please make sure you're signed in with the correct Apple ID.",
                    preferredStyle: .alert
                )
                alert.addAction(UIAlertAction(title: "Ok", style: .default))
                present(alert, animated: true)
            }
        }
    }
    
    func showSafari(url: URL) {
        let safariVC = SFSafariViewController(url: url)
        safariVC.modalPresentationStyle = .overCurrentContext
        present(safariVC, animated: true)
    }
}

extension PaywallViewController: PaywallViewModelDelegate {
    func handleViewModelOutputs(_ output: PaywallViewModelOutput) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            switch output {
            case .fetchedPackages(let pkgs):
                createSubscriptionButtons(for: pkgs)
            case .purchaseStarted:
                showLoading()
            case .purchaseCompleted:
                hideLoading()
                dismiss(animated: true)
            case .purchaseFailed:
                hideLoading()
            }
        }
        
    }
}
