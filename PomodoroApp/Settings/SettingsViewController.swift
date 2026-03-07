//
//  SettingsViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 21.01.2026.
//

import UIKit
import SnapKit

final class SettingsViewController: UIViewController {
    
    var viewModel: SettingsViewModelProtocol? {
        didSet {
            viewModel?.delegate = self
        }
    }
    
    var termsButton = UIButton()
    var policyButton = UIButton()
    var reviewButton = UIButton()
    var paywallButton = UIButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureContents()
        setConstraints()
    }
    
    private func configureContents() {
        configureView()
        configureTerms()
        configurePolicy()
        configureReview()
        configurePaywallButton()
    }
    
    private func configureView() {
        view.backgroundColor = .myDark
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
        
        reviewButton.setTitle("Review", for: .normal)
        reviewButton.customSettingsButton()
        reviewButton.addTarget(self, action: #selector(reviewAction), for: .touchUpInside)
    }
    private func configurePaywallButton() {
        view.addSubview(paywallButton)
        
        paywallButton.setTitle("Get Premium", for: .normal)
        paywallButton.customSettingsButton()
        paywallButton.addTarget(self, action: #selector(paywallAction), for: .touchUpInside)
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
        paywallButton.snp.makeConstraints { make in
            make.left.right.equalTo(termsButton)
            make.top.equalTo(reviewButton.snp.bottom).offset(8)
            make.height.equalTo(termsButton)
        }
    }
}

extension SettingsViewController {
    @objc
    private func termsAction() {
        
    }
    @objc
    private func policyAction() {
        
    }
    @objc
    private func reviewAction() {
        
    }
    @objc
    private func paywallAction() {
        
    }
}
extension SettingsViewController: SettingsViewModelDelegate {
    func handleViewModelOutput(_ output: SettingsViewModelOutput) {
        switch output {
            
        }
    }
}

extension UIButton {
    func customSettingsButton() {
        backgroundColor = .myLightDark
        titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        setTitleColor(.white, for: .normal)
        layer.cornerRadius = 8
        titleLabel?.textAlignment = .left
        contentHorizontalAlignment = .left
        contentEdgeInsets = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 0)
    }
}
