//
//  HomeCell.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//
import UIKit

final class HomeCell: UITableViewCell {
    
    private let lockIcon = UIImageView()
    
    var name = UILabel()
    var cellImage = UIImageView()
    let config = UIImage.SymbolConfiguration(pointSize: 30, weight: .bold)
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureContents()
        setConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureContents() {
        configureContentView()
        configureImageView()
        configureName()
    }
    private func configureContentView() {
        contentView.backgroundColor = .myDark2
    }
    
    private func configureName() {
        contentView.addSubview(name)
        
        name.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        name.textColor = .white
        name.textAlignment = .left
        
    }
    
    private func setConstraints() {
        cellImage.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(contentView).offset(8)
            make.width.height.equalTo(60)
        }
        name.snp.makeConstraints { make in
            make.centerY.equalTo(contentView)
            make.left.equalTo(cellImage.snp.right).offset(8)
        }
    }
    
    func configureCell(with cell: PomodoroTimers) {
        name.text = cell.name
    }
    
    
    private func configureImageView() {
        contentView.addSubview(cellImage)
        // Mevcut cellImage ayarların...
        cellImage.image = UIImage(systemName: "timer", withConfiguration: config)
        
        cellImage.tintColor = .myBlue
        cellImage.backgroundColor = .myLightDark3
        cellImage.layer.cornerRadius = 8
        cellImage.layer.shadowColor = UIColor.black.cgColor
        cellImage.layer.shadowOpacity = 0.6
        cellImage.layer.shadowOffset = CGSize(width: 2, height: 2)
        cellImage.layer.shadowRadius = 4
        cellImage.contentMode = .center

        contentView.addSubview(lockIcon)
        lockIcon.image = UIImage(systemName: "lock.fill")
        lockIcon.tintColor = .white
        lockIcon.isHidden = true
        lockIcon.snp.makeConstraints { make in
            make.center.equalTo(cellImage)
            make.size.equalTo(20)
        }
    }

    func configureCell(with cell: PomodoroTimers, index: Int, isPremium: Bool) {
        name.text = cell.name
            
        let isLocked = index > 0 && !isPremium
            
        lockIcon.isHidden = !isLocked
//        lockIcon.alpha = isLocked ? 0.8 : 1.0
        cellImage.alpha = isLocked ? 0.5 : 1.0
        name.alpha = isLocked ? 0.5 : 1.0
    }
}
