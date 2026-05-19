//
//  SubscriptionButtonComponent.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 12.04.2026.
//

import UIKit
import RevenueCat

final class SubscriptionButton: UIButton {
    
    let durationLabel = UILabel()
    let priceLabel = UILabel()
    let trialLabel = UILabel()
    let subInfoLabel = UILabel()
    
    private let borderView = UIView()
    
    private var isTagAnimating = false
    let tagImage = UIImageView()
    let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .bold)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    private func setupUI() {
        backgroundColor = .myDark2
        layer.cornerRadius = 16
       
        
        layer.masksToBounds = false
        layer.shadowColor = UIColor.black.withAlphaComponent(0.08).cgColor
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowOpacity = 0.9
        layer.shadowRadius = 8
        
        borderView.translatesAutoresizingMaskIntoConstraints = false
        borderView.layer.cornerRadius = 16
        borderView.layer.borderWidth = 2
        borderView.layer.borderColor = UIColor.white.cgColor
        borderView.isUserInteractionEnabled = false
        
        addSubview(borderView)
        sendSubviewToBack(borderView) // 🔥 kritik
        
        durationLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        durationLabel.textColor = .white
        
        priceLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        priceLabel.textColor = .white
        
        trialLabel.numberOfLines = 0
        trialLabel.textAlignment = .center
        trialLabel.font = UIFont.systemFont(ofSize: 15, weight: .bold)
        trialLabel.backgroundColor = .myLightDark3
        trialLabel.layer.cornerRadius = 15
        trialLabel.clipsToBounds = true
        trialLabel.layer.masksToBounds = true
        trialLabel.textColor = .myBlue
        
        subInfoLabel.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        subInfoLabel.textColor = .myBlue.withAlphaComponent(0.8)
        subInfoLabel.numberOfLines = 1
        
        tagImage.image = UIImage(systemName: "tag", withConfiguration: config)
        tagImage.tintColor = .white
        tagImage.isHidden = true
        tagImage.layer.zPosition = 1
        
        [durationLabel, priceLabel, trialLabel, subInfoLabel, tagImage].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            borderView.topAnchor.constraint(equalTo: topAnchor),
            borderView.bottomAnchor.constraint(equalTo: bottomAnchor),
            borderView.leadingAnchor.constraint(equalTo: leadingAnchor),
            borderView.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            durationLabel.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            durationLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 18),
            
            priceLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),
            priceLabel.leadingAnchor.constraint(equalTo: durationLabel.leadingAnchor),
            
            subInfoLabel.centerYAnchor.constraint(equalTo: priceLabel.centerYAnchor),
            subInfoLabel.leadingAnchor.constraint(equalTo: priceLabel.trailingAnchor, constant: 8),
            
            trialLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -18),
            trialLabel.centerYAnchor.constraint(equalTo: durationLabel.centerYAnchor),
            trialLabel.heightAnchor.constraint(equalToConstant: 30),
            trialLabel.widthAnchor.constraint(equalToConstant: 100),
            
            tagImage.centerXAnchor.constraint(equalTo: leadingAnchor, constant: -2),
            tagImage.topAnchor.constraint(equalTo: topAnchor),
            
            heightAnchor.constraint(greaterThanOrEqualToConstant: 90)
        ])
    }
    
    override var isSelected: Bool {
        didSet {
            borderView.layer.borderColor = isSelected ? UIColor.myBlue.cgColor : UIColor.white.cgColor
            subInfoLabel.textColor = isSelected ? UIColor.myBlue : UIColor.myBlue.withAlphaComponent(0.8)
            durationLabel.textColor = isSelected ? UIColor.myBlue : .white
            priceLabel.textColor = isSelected ? UIColor.myBlue : .white
            backgroundColor = isSelected ? .myBlue.withAlphaComponent(0.02) : .myDark2
            tagImage.isHidden = !isSelected
            
            if isSelected {
                animateTag()
            } else {
                tagImage.layer.removeAllAnimations()
                tagImage.transform = .identity
                isTagAnimating = false
            }
        }
    }
        
    func animateTag() {
        guard !isTagAnimating else { return }
        isTagAnimating = true
        tagImage.layer.removeAllAnimations()
        let animation = CAKeyframeAnimation(keyPath: "transform.rotation.z")
                  
        animation.values = [
            0.0,
            10.0 * .pi / 180,
            -10.0 * .pi / 180,
            6.0 * .pi / 180,
            -6.0 * .pi / 180,
            0.0
        ]
            
        animation.keyTimes = [0.0, 0.18, 0.4, 0.62, 0.82, 1.0]
        animation.duration = 0.6
        animation.timingFunction = CAMediaTimingFunction(name: .easeOut)
        animation.isAdditive = true
            
        tagImage.layer.add(animation, forKey: "zShake")
    }
    
    func configure(package: Package, monthlyPrice: Double? = nil) {
        durationLabel.text = package.storeProduct.subscriptionPeriod?.durationTitle ?? ""
        priceLabel.text = package.localizedPriceString
        
        subInfoLabel.text = nil
        trialLabel.text = ""
        
        guard let price = package.storeProduct.price as? NSDecimalNumber else { return }
        let currentPrice = price.doubleValue
        
        if package.packageType == .monthly {
            
            if let intro = package.storeProduct.introductoryDiscount,
               intro.paymentMode == .freeTrial {
                
                let units = intro.subscriptionPeriod.value
                let period = intro.subscriptionPeriod.durationTitle
                
                subInfoLabel.text = "· First \(units) \(period)s free"
            }
            
            trialLabel.text = "Free Trial"
        }
        
        if package.packageType == .annual {
            let monthlyEquivalent = currentPrice / 12.0
            let formatter = NumberFormatter()
            formatter.numberStyle = .currency
            formatter.locale = package.storeProduct.priceFormatter?.locale

            let formattedPrice = formatter.string(from: NSNumber(value: monthlyEquivalent)) ?? "\(monthlyEquivalent)"

            subInfoLabel.text = "· \(formattedPrice) / month"
            

            if let monthly = monthlyPrice {
                let yearlyMonthlyTotal = monthly * 12
                let discount = 1 - (currentPrice / yearlyMonthlyTotal)
                let percent = Int(discount * 100)
                
                trialLabel.text = "Save %\(percent)"
            }
        }
    }
}
