//
//  TimerPickerViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 5.12.2025.
//
import UIKit
import SnapKit

final class TimerPickerViewController: UIViewController {
    
    private let picker = UIPickerView()
    var doneButton = UIButton()
    var cancelButton = UIButton()
    var buttonStack = UIStackView()
    var timerTitle = UILabel()
    var minuteLabel = UILabel()

    var viewModel: TimerPickerViewModelProtocol? {
        didSet {
            viewModel?.delegate = self
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        configureContents()
        setConstraints()
        viewModel?.setUIComponentValues()
    }
    
    private func configureContents() {
        configureView()
        configurePicker()
        addPickerLabels()
        configureTitle()
        configureStack()
        configureCancelButton()
        configureDoneButton()
    }
    
    private func configureView() {
        view.backgroundColor = .myLightDark3
        title = "Pet Pomodoro"
    }
    private func configureTitle() {
        view.addSubview(timerTitle)
        
        timerTitle.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        timerTitle.textColor = .white
        
    }
    private func configurePicker() {
        view.addSubview(picker)
        
        picker.delegate = self
        picker.dataSource = self
        picker.backgroundColor = .clear
    }
    private func configureStack() {
        view.addSubview(buttonStack)
        
        buttonStack.axis = .horizontal
        buttonStack.spacing = 16
        buttonStack.distribution = .fillEqually
        buttonStack.alignment = .center
    }
    
    private func configureDoneButton() {
        buttonStack.addArrangedSubview(doneButton)
        
        doneButton.backgroundColor = .myBlue
        doneButton.setTitle("Done", for: .normal)
        doneButton.titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        doneButton.setTitleColor(.white, for: .normal)
        doneButton.layer.cornerRadius = 11
        doneButton.addTarget(self, action: #selector(doneAction), for: .touchUpInside)
    }
    
    private func configureCancelButton() {
        buttonStack.addArrangedSubview(cancelButton)
        
        cancelButton.backgroundColor = .myDark2
        cancelButton.setTitle("Cancel", for: .normal)
        cancelButton.setTitleColor(.white, for: .normal)
        cancelButton.titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        cancelButton.layer.cornerRadius = 11
        cancelButton.addTarget(self, action: #selector(cancelAction), for: .touchUpInside)
    }
    private func addPickerLabels() {
        configureMinuteLabel()
    }

    private func configureMinuteLabel() {
        view.addSubview(minuteLabel)
        
        minuteLabel.text = "Minutes"
        minuteLabel.textColor = .white
        minuteLabel.font = UIFont.systemFont(ofSize: 22,weight: .bold)
    }
    
    private func setConstraints() {
        timerTitle.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(12)
            make.centerX.equalToSuperview()
            make.height.equalTo(40)
        }
        picker.snp.makeConstraints { make in
            make.top.equalTo(timerTitle.snp.bottom).offset(8)
            make.centerX.equalTo(view)
            make.width.equalTo(view).multipliedBy(0.8)
            make.height.equalTo(180)
        }
        buttonStack.snp.makeConstraints { make in
            make.centerX.bottom.equalTo(view.safeAreaLayoutGuide)
            make.width.equalTo(view).multipliedBy(0.8)
            make.height.equalTo(44)
        }
        minuteLabel.snp.makeConstraints { make in
            make.top.equalTo(picker.snp.bottom)
            make.centerX.equalTo(picker.snp.centerX)
        }
    }
}

extension TimerPickerViewController {
    @objc
    private func doneAction() {
        viewModel?.doneAction()
        dismiss(animated: true)
    }
    
    @objc
    private func cancelAction() {
        dismiss(animated: true)
    }
}

extension TimerPickerViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        guard let viewModel else { return 0 }
        return viewModel.minutes.count
    }

    func pickerView(_ pickerView: UIPickerView, attributedTitleForRow row: Int, forComponent component: Int) -> NSAttributedString? {
        guard let viewModel else { return nil }
        
        return NSAttributedString(
            string: "\(viewModel.minutes[row])",
            attributes: [
                .foregroundColor: UIColor.white,
                .font: UIFont.systemFont(ofSize: 22)
            ]
        )
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        viewModel?.selectedRow = row
    }

    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        return 120
    }
    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
        return 40
    }
}

extension TimerPickerViewController: TimerPickerViewModelDelegate {
    func handleViewModelOutput(_ output: TimerPickerViewModelOutput) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            switch output {
            case .setUIComponentValues(let vcTitle, let pickerValue):
                timerTitle.text = vcTitle
                picker.selectRow(Int(pickerValue - 1), inComponent: 0, animated: false)
            }
        }
    }
}

extension TimerPickerViewController {
    func configure(onTimerSelected: @escaping (Int) -> Void) {
        viewModel?.onTimerSelected = onTimerSelected
    }
}
