//
//  HomeCell.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//
import UIKit

final class HomeCell: UITableViewCell {
    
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
        contentView.backgroundColor = .myDark
    }
    
    private func configureName() {
        contentView.addSubview(name)
        
        name.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        name.textColor = .white
        name.textAlignment = .left
        
    }
    private func configureImageView() {
        contentView.addSubview(cellImage)
        
        cellImage.image = UIImage(systemName: "timer", withConfiguration: config)
        
        cellImage.tintColor = .myBlue
        cellImage.backgroundColor = .myLightDark
        cellImage.layer.cornerRadius = 8
        cellImage.layer.shadowColor = UIColor.black.cgColor
        cellImage.layer.shadowOpacity = 0.6
        cellImage.layer.shadowOffset = CGSize(width: 2, height: 2)
        cellImage.layer.shadowRadius = 4
        cellImage.contentMode = .center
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
}
