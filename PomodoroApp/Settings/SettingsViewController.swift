//
//  SettingsViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 21.01.2026.
//

import UIKit
import SnapKit
import SafariServices

final class SettingsViewController: UIViewController {
    
    var viewModel: SettingsViewModelProtocol? {
        didSet {
            viewModel?.delegate = self
        }
    }
    
    var termsButton = UIButton()
    var policyButton = UIButton()
    var reviewButton = UIButton()
//    var paywallButton = UIButton()
    private let membershipContainer = UIView()
    var membershipLabel = UILabel()


    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureContents()
        setConstraints()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel?.fetchSubscriptionStatus()
    }
    
    private func configureContents() {
        configureView()
        configureTerms()
        configurePolicy()
        configureReview()
//        configurePaywallButton()
        configureMembershipLabel()
    }
    
    private func configureView() {
        view.backgroundColor = .myDark2
        title = "Settings"
    }
    
    private func configureTerms() {
        view.addSubview(termsButton)
        
        termsButton.setTitle("Terms", for: .normal)
        termsButton.customSettingsButton()
        termsButton.addTarget(self, action: #selector(termsAction), for: .touchUpInside)
    }
    private func configurePolicy() {
        view.addSubview(policyButton)
        
        policyButton.setTitle("Privacy Policy", for: .normal)
        policyButton.customSettingsButton()
        policyButton.addTarget(self, action: #selector(policyAction), for: .touchUpInside)
    }
    private func configureReview() {
        view.addSubview(reviewButton)
        
        reviewButton.setTitle("Restore Membership", for: .normal)
        reviewButton.customSettingsButton()
        reviewButton.addTarget(self, action: #selector(restoreAction), for: .touchUpInside)
    }
//    private func configurePaywallButton() {
//        view.addSubview(paywallButton)
//        
//        paywallButton.setTitle("Get Premium", for: .normal)
//        paywallButton.customSettingsButton()
//        paywallButton.addTarget(self, action: #selector(paywallAction), for: .touchUpInside)
//    }
    
    private func configureMembershipLabel() {
        view.addSubview(membershipContainer)
        membershipContainer.addSubview(membershipLabel)
        
        membershipContainer.backgroundColor = .myLightDark3
        membershipContainer.layer.cornerRadius = 8

        membershipLabel.textColor = .white
        membershipLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        membershipLabel.clipsToBounds = true
        membershipLabel.textAlignment = .left
        membershipLabel.text = "Membership: Standard"
    }
    
    private func setConstraints() {
        termsButton.snp.makeConstraints { make in
            make.left.right.equalTo(view.safeAreaLayoutGuide).inset(10)
            make.top.equalTo(view.safeAreaLayoutGuide)
            make.height.equalTo(50)
        }
        policyButton.snp.makeConstraints { make in
            make.left.right.equalTo(termsButton)
            make.top.equalTo(termsButton.snp.bottom).offset(8)
            make.height.equalTo(termsButton)
        }
        reviewButton.snp.makeConstraints { make in
            make.left.right.equalTo(termsButton)
            make.top.equalTo(policyButton.snp.bottom).offset(8)
            make.height.equalTo(termsButton)
        }
//        paywallButton.snp.makeConstraints { make in
//            make.left.right.equalTo(termsButton)
//            make.top.equalTo(reviewButton.snp.bottom).offset(8)
//            make.height.equalTo(termsButton)
//        }
        membershipContainer.snp.makeConstraints { make in
            make.left.right.equalTo(termsButton)
            make.top.equalTo(reviewButton.snp.bottom).offset(8)
            make.height.equalTo(50)
        }
        
        membershipLabel.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(12)
            make.centerY.equalToSuperview()
        }
    }
}

extension SettingsViewController {
    func showSafari(url: URL) {
        let safariVC = SFSafariViewController(url: url)
        safariVC.modalPresentationStyle = .fullScreen
        present(safariVC, animated: true)
    }
    
    @objc
    private func termsAction() {
        guard let url = URL(string: "https://sites.google.com/view/petpomodoro-termsconditions/ana-sayfa") else { return }
        showSafari(url: url)
    }
    @objc
    private func policyAction() {
        guard let url = URL(string: "https://sites.google.com/view/petpomodoro-privacypolicy/ana-sayfa") else { return }
        showSafari(url: url)
    }
    
    @objc
    private func restoreAction() {
        viewModel?.restore { [weak self] success in
            guard let self else { return }
            
            if success {
                let alert = UIAlertController(
                    title: "Your Membership Restored",
                    message: nil,
                    preferredStyle: .alert
                )
                alert.addAction(UIAlertAction(title: "Ok", style: .default))
                present(alert, animated: true)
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
//    @objc
//    private func paywallAction() {
//        viewModel?.paywallAction()
//    }
}
extension SettingsViewController: SettingsViewModelDelegate {
    func navigate(to route: SettingsViewRoute) {
        switch route {
        case .paywall:
            let vc = PaywallBuilder.make()
//            vc.modalPresentationStyle = .overFullScreen
//            vc.modalTransitionStyle = .coverVertical
            present(vc, animated: true)
        }
    }
    
    func handleViewModelOutput(_ output: SettingsViewModelOutput) {
        switch output {
            case .subscriptionStatus(let isPremium):
                DispatchQueue.main.async {
                    self.membershipLabel.text = isPremium ? "Membership: Premium" : "Membership: Standard"
                    self.membershipLabel.textColor = isPremium ? .myBlue : .white
                }
        }
    }
}

extension UIButton {
    func customSettingsButton() {
        backgroundColor = .myLightDark3
        titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        setTitleColor(.white, for: .normal)
        layer.cornerRadius = 8
        titleLabel?.textAlignment = .left
        contentHorizontalAlignment = .left
        contentEdgeInsets = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 0)
    }
}
