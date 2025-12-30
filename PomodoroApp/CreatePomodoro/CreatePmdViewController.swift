//
//  CreatePmdViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 2.12.2025.
//
import UIKit

final class CreatePmdViewController: UIViewController {
    
    var nameText = UITextField()
    var doneButton = UIButton()
    var pomodoroButton = UIButton()
    var pomodoroLabel = UILabel()
    var breakTimeButton = UIButton()
    var breakLabel = UILabel()
    var repeatContainer = UIView()
    var repeatCountPicker = UIPickerView()
    var repeatLabel = UILabel()

    let config = UIImage.SymbolConfiguration(pointSize: 12)
    
    var viewModel: CreatePmdViewModelProtocol? {
        didSet {
            viewModel?.delegate = self
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        configureContents()
        setConstraints()
        viewModel?.updateTimeLabels()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        viewModel?.deleteItem()
    }
    
    func configureContents() {
        configureView()
        configureNameText()
        configurePomodoro()
        configurePomodoroLabel()
        configureBreakTime()
        configureBreakLabel()
        configureDoneButton()
        configureRepeatSection()
        configureRepeatLabel()
        configureRepeatPicker()
    }
    
    func configureView() {
        view.backgroundColor = .myDark
    }
    
    func configureNameText() {
        view.addSubview(nameText)
        
        nameText.borderStyle = .none
        nameText.backgroundColor = .myLightDark
        nameText.tintColor = .myBlue
        nameText.layer.cornerRadius = 8
        nameText.clipsToBounds = true
        nameText.delegate = self
        nameText.textColor = .white
        nameText.adjustsFontSizeToFitWidth = false
        nameText.autocorrectionType = .no
        nameText.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 50))
        nameText.leftViewMode = .always
        nameText.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        nameText.attributedPlaceholder = NSAttributedString(
            string: "Name",
            attributes: [
                .foregroundColor: UIColor.white.withAlphaComponent(0.5)
            ]
        )
    }
    
    private func configurePomodoro() {
        view.addSubview(pomodoroButton)
        
        pomodoroButton.setTitle("Pomodoro", for: .normal)
        pomodoroButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        pomodoroButton.backgroundColor = .myLightDark
        pomodoroButton.titleLabel?.textAlignment = .left
        pomodoroButton.contentHorizontalAlignment = .left
        pomodoroButton.contentEdgeInsets = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 0)
        pomodoroButton.layer.cornerRadius = 8
        pomodoroButton.tag = 1
        pomodoroButton.addTarget(self, action: #selector(timerAction), for: .touchUpInside)
    }
    private func configurePomodoroLabel() {
        pomodoroButton.addSubview(pomodoroLabel)
        
        pomodoroLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        pomodoroLabel.textColor = .white
    }
    private func configureBreakTime() {
        view.addSubview(breakTimeButton)
        
        breakTimeButton.setTitle("Break Time", for: .normal)
        breakTimeButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        breakTimeButton.backgroundColor = .myLightDark
        breakTimeButton.contentHorizontalAlignment = .left
        breakTimeButton.contentEdgeInsets = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 0)
        breakTimeButton.layer.cornerRadius = 8
        breakTimeButton.tag = 0
        breakTimeButton.addTarget(self, action: #selector(timerAction), for: .touchUpInside)
    }
    private func configureBreakLabel() {
        breakTimeButton.addSubview(breakLabel)
        
        breakLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        breakLabel.textColor = .white
        
    }
    private func configureRepeatSection() {
        view.addSubview(repeatContainer)
        repeatContainer.backgroundColor = .myLightDark
        repeatContainer.layer.cornerRadius = 8
    }
    private func configureRepeatLabel() {
        repeatContainer.addSubview(repeatLabel)
        
        repeatLabel.text = "Repeat"
        repeatLabel.textColor = .white
        repeatLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        repeatLabel.backgroundColor = .myLightDark
        repeatLabel.layer.cornerRadius = 8
    }
    private func configureRepeatPicker() {
        repeatContainer.addSubview(repeatCountPicker)
        
        repeatCountPicker.delegate = self
        repeatCountPicker.dataSource = self
    }
    
    func configureDoneButton() {
        view.addSubview(doneButton)
        
        doneButton.setTitle("Done", for: .normal)
        doneButton.setTitleColor(.white, for: .normal)
        doneButton.layer.cornerRadius = 8
        doneButton.backgroundColor = .myBlue
        doneButton.isEnabled = false
        doneButton.alpha = 0.5
        doneButton.addTarget(self, action: #selector(done), for: .touchUpInside)
    }

    func setConstraints() {
        nameText.snp.makeConstraints { make in
            make.left.top.equalTo(view.safeAreaLayoutGuide).inset(10)
            make.width.equalTo(view.safeAreaLayoutGuide).inset(10)
            make.height.equalTo(50)
        }
        pomodoroButton.snp.makeConstraints { make in
            make.top.equalTo(nameText.snp.bottom).offset(12)
            make.width.equalTo(view.safeAreaLayoutGuide).inset(10)
            make.height.equalTo(50)
            make.centerX.equalTo(view)
        }
        pomodoroLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().offset(-8)
            make.centerY.equalToSuperview()
        }
        breakTimeButton.snp.makeConstraints { make in
            make.top.equalTo(pomodoroButton.snp.bottom).offset(2)
            make.width.equalTo(pomodoroButton)
            make.height.equalTo(50)
            make.centerX.equalTo(view)
        }
        breakLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().offset(-8)
            make.centerY.equalToSuperview()
        }
        repeatContainer.snp.makeConstraints { make in
            make.top.equalTo(breakTimeButton.snp.bottom).offset(2)
            make.width.equalTo(breakTimeButton)
            make.height.equalTo(50)
            make.centerX.equalTo(view)
        }

        repeatLabel.snp.makeConstraints { make in
            make.left.equalTo(repeatContainer).inset(12)
            make.centerY.equalTo(repeatContainer)
        }

        repeatCountPicker.snp.makeConstraints { make in
            make.right.equalTo(repeatContainer).inset(8)
            make.centerY.equalTo(repeatContainer)
            make.width.equalTo(120)
            make.height.equalTo(50)
        }
        
        doneButton.snp.makeConstraints { make in
            make.right.equalTo(view).inset(20)
            make.bottom.equalTo(view.safeAreaLayoutGuide)
            make.height.equalTo(40)
            make.width.equalTo(80)
        }
    }
}

extension CreatePmdViewController {
    @objc
    func done() {
        guard let name = nameText.text else { return }
        viewModel?.doneAction(name: name)
        navigationController?.popViewController(animated: true)
    }
    @objc
    func timerAction(_ sender: UIButton) {
        guard let viewModel = viewModel,
              let pomodoro = viewModel.pomodoro else { return }
        
        let isPomodoro = (sender.tag == 1)
        
        let vc = TimerPickerBuilder.make(pomodoro: pomodoro,timerMode: isPomodoro, context: viewModel.context)
        
        vc.configure { [weak self] selectedMinutes in
            DispatchQueue.main.async {
                if isPomodoro {
                    self?.pomodoroLabel.text = "\(selectedMinutes) min"
                } else {
                    self?.breakLabel.text = "\(selectedMinutes) min"
                }
            }
        }
        if let sheet = vc.sheetPresentationController {
            sheet.detents = [.medium()]
            sheet.prefersGrabberVisible = true
        }
        present(vc, animated: true)
    }
    
    @objc private func textFieldDidChange(_ textField: UITextField) {
            updateDoneButtonState()
        }
        
    private func updateDoneButtonState() {
        let isNameEmpty = (nameText.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            
        doneButton.isEnabled = !isNameEmpty
        doneButton.alpha = isNameEmpty ? 0.5 : 1.0
    }
}

extension CreatePmdViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentText = textField.text ?? ""
        let maxLength = 25
        guard let stringRange = Range(range, in: currentText) else {
            return false
        }
        let updatedText = currentText.replacingCharacters(
            in: stringRange,
            with: string
        )
        
        return updatedText.count <= maxLength
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}

extension CreatePmdViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        guard let viewModel else { return 0 }
        return viewModel.getValuesCount()
    }
    func pickerView(_ pickerView: UIPickerView,
                    attributedTitleForRow row: Int,
                    forComponent component: Int) -> NSAttributedString? {
        guard let viewModel else { return nil }

        let value = viewModel.selectedRepeat(row)

        return NSAttributedString(
            string: "\(value)",
            attributes: [
                .foregroundColor: UIColor.myBlue,
                .font: UIFont.systemFont(ofSize: 16)
            ]
        )
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        viewModel?.setSelectedRepeatCount(for: row)
    }
}

extension CreatePmdViewController: CreatePmdViewModelDelegate {
    func handleViewModelOutputs(_ output: CreatePmdViewModelOutput) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            switch output {
            case .updateLabels(let pomodoro, let breakTime, let name, let repeatCount):
                pomodoroLabel.text = "\(pomodoro) min"
                breakLabel.text = "\(breakTime) min"
                nameText.text = name
                repeatCountPicker.selectRow(Int(repeatCount - 1), inComponent: 0, animated: false)
                updateDoneButtonState()
            }
        }
    }
}

