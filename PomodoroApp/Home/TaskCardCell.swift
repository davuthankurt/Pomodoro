//
//  TaskCardCell.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 21.04.2026.
//

import UIKit
import SnapKit

final class TaskCardCell: UICollectionViewCell {
    
    static let identifier = "TaskCardCell"
    
    let petImage = UIImageView()
    let pomodoroLabel = UILabel()
    let breakLabel = UILabel()
    let historyContainer = UIView()
    let dailyGoal = UILabel()
    let dateLabel = UILabel()
    let taskName = UILabel()
    let statue = UILabel()
    
    private let lockIcon: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "lock.fill")
        iv.tintColor = .white
        iv.contentMode = .scaleAspectFit
        iv.isHidden = true
        return iv
    }()
    
    private var petImageCenterYConstraint: Constraint?
    private var isSmallScreen: Bool {
        return UIScreen.main.bounds.height < 700
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        contentView.backgroundColor = .myLightDark3
        contentView.layer.cornerRadius = 16
        contentView.layer.borderWidth = 2
        contentView.layer.borderColor = UIColor.black.cgColor
        contentView.clipsToBounds = true
        contentView.layer.masksToBounds = true
        
        taskName.textColor = .white
        taskName.textAlignment = .left
        taskName.allowsDefaultTighteningForTruncation = true
        
        petImage.contentMode = .scaleAspectFit
        petImage.clipsToBounds = true
        petImage.layer.masksToBounds = true
        
        pomodoroLabel.textColor = .white
        breakLabel.textColor = .white
        
        dateLabel.textAlignment = .right
        dateLabel.textColor = .white
        
        dailyGoal.text = "Streak:"
        dailyGoal.textColor = .white
        
        statue.textColor = .white
        
        dailyGoal.font = UIFont.systemFont(
            ofSize: isSmallScreen ? 10 : 12,
            weight: .semibold
        )
        
        taskName.font = UIFont.systemFont(
            ofSize: isSmallScreen ? 14 : 18,
            weight: .bold
        )

        pomodoroLabel.font = .boldSystemFont(
            ofSize: isSmallScreen ? 16 : 22
        )

        breakLabel.font = .systemFont(
            ofSize: isSmallScreen ? 12 : 15,
            weight: .bold
        )

        statue.font = .systemFont(
            ofSize: isSmallScreen ? 12 : 15,
            weight: .bold
        )

        dateLabel.font = .systemFont(
            ofSize: isSmallScreen ? 10 : 12,
            weight: .semibold
        )
        
        contentView.addSubview(statue)
        contentView.addSubview(taskName)
        contentView.addSubview(petImage)
        contentView.addSubview(pomodoroLabel)
        contentView.addSubview(breakLabel)
        contentView.addSubview(dateLabel)
        contentView.addSubview(historyContainer)
        contentView.addSubview(dailyGoal)
        contentView.addSubview(lockIcon)
        
        lockIcon.snp.makeConstraints { make in
            make.centerY.equalTo(contentView)
            make.centerX.equalTo(petImage)
            make.size.equalTo(30)
        }
        
        petImage.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(8)
            self.petImageCenterYConstraint = make.centerY.equalToSuperview().offset(30).constraint
            make.height.equalTo(contentView).multipliedBy(1.3)
            make.width.equalTo(petImage.snp.height).multipliedBy(0.5)
        }
        
        taskName.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(8)
            make.left.equalTo(petImage.snp.right).offset(8)
            make.right.lessThanOrEqualTo(dateLabel.snp.left).offset(-8)
        }
        
        pomodoroLabel.snp.makeConstraints { make in
            make.centerY.equalTo(contentView.snp.centerY)
            make.left.equalTo(petImage.snp.right).offset(8)
        }
        
        breakLabel.snp.makeConstraints { make in
            make.centerY.equalTo(pomodoroLabel)
            make.left.equalTo(pomodoroLabel.snp.right).offset(32)
        }
        
        dateLabel.snp.makeConstraints { make in
            make.top.right.equalToSuperview().inset(8)
            make.width.greaterThanOrEqualTo(50)
        }
        
        dailyGoal.snp.makeConstraints { make in
            make.top.equalTo(statue.snp.top)
            make.left.equalTo(breakLabel)
        }
        
        historyContainer.snp.makeConstraints { make in
            make.bottom.equalTo(statue).offset(-8)
            make.left.equalTo(dailyGoal)
            make.height.equalTo(8)
            make.width.equalTo(60)
        }
        
        statue.snp.makeConstraints { make in
            make.bottom.equalTo(contentView).offset(-8)
            make.left.equalTo(pomodoroLabel)
        }
    }
    
    func configureAsPlaceholder() {
        resetStyles()

        taskName.text = "███████"
        pomodoroLabel.text = "█████"
        breakLabel.text = "█████"
        statue.text = "█████"
        dateLabel.text = "████"
        let labels = [taskName, pomodoroLabel, breakLabel, statue, dateLabel]

        labels.forEach { label in
            label.textColor = .clear
            label.backgroundColor = .myDark2
            label.layer.cornerRadius = 4
            label.clipsToBounds = true
        }
        
        historyContainer.subviews.forEach { $0.removeFromSuperview() }
        for i in 0..<5 {
            let view = UIView()
            view.backgroundColor = .myDark2
            view.layer.cornerRadius = 2

            historyContainer.addSubview(view)
            view.snp.makeConstraints { make in
                make.size.equalTo(8)
                make.right.equalToSuperview().inset(CGFloat(i) * (8 + 4))
                make.centerY.equalToSuperview()
            }
        }

        petImage.image = UIImage(systemName: "person.fill")
        petImage.backgroundColor = .clear
        petImage.tintColor = .myDark2
        petImageCenterYConstraint?.update(offset: 0)
        
        dailyGoal.isHidden = true
    }

    private func resetStyles() {
        dailyGoal.isHidden = false
        [taskName, pomodoroLabel, breakLabel, statue, dateLabel].forEach { label in
            label.backgroundColor = .clear
            label.textColor = .white
        }
        
        petImageCenterYConstraint?.update(offset: 30)
    }
    
    func configure(with presentation: TaskCardPresentation) {
        resetStyles()
        
        taskName.numberOfLines = 2
        taskName.attributedText = configTexts(title: "Name:\n", value: presentation.title)
        
        
        petImage.image = UIImage(named: presentation.petImageName)
        
        pomodoroLabel.numberOfLines = 2
        pomodoroLabel.attributedText = configTexts(title: "Pomodoro:\n", value: presentation.pomodoroText)
        breakLabel.numberOfLines = 2
        breakLabel.attributedText = configTexts(title: "Break:\n", value: presentation.breakText)
        
        statue.numberOfLines = 2
        statue.attributedText = configTexts(title: "Statue:\n", value: presentation.happinessText)
        
        historyContainer.subviews.forEach { $0.removeFromSuperview() }
        
        let size: CGFloat = 8
        let spacing: CGFloat = 4
        
        for (index, item) in presentation.streak.enumerated() {
            let view = UIView()
            view.backgroundColor = item.completed ? .myBlue : .systemRed
            view.layer.cornerRadius = 2
            
            historyContainer.addSubview(view)
            view.snp.makeConstraints { make in
                make.size.equalTo(size)
                make.right.equalToSuperview().inset(CGFloat(index) * (size + spacing))
                make.centerY.equalToSuperview()
            }
        }
        
        dateLabel.text = presentation.dateText
        let locked = presentation.isLocked
        lockIcon.isHidden = !locked
        petImage.alpha = locked ? 0.3 : 1.0
        contentView.alpha = locked ? 0.8 : 1.0
    }
    

    private func configTexts(title: String, value: String) -> NSMutableAttributedString {
    
        let titleSize: CGFloat = isSmallScreen ? 10 : 12
        let valueSize: CGFloat = isSmallScreen ? 14 : 18
        
        let attributed = NSMutableAttributedString(
            string: title,
            attributes: [
                .font: UIFont.systemFont(ofSize: titleSize, weight: .semibold),
                .foregroundColor: UIColor.white
            ]
        )

        attributed.append(NSAttributedString(
            string: value,
            attributes: [
                .font: UIFont.systemFont(ofSize: valueSize, weight: .bold),
                .foregroundColor: UIColor.white
            ]
        ))
        
        return attributed
    }
}
