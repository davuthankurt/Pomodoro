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
    var collectionView = UICollectionView(frame: .zero, collectionViewLayout: configureCVLayout())
    var petContainer = UIView()
    var petLabel = UILabel()
    
    var scheduleContainer = UIView()
    var scheduleStack = UIStackView()
    var scheduleLabel = UILabel()
    
    let scrollView = UIScrollView()
    let contentView = UIView()
    let mainStack = UIStackView()
    
    let config = UIImage.SymbolConfiguration(pointSize: 12)
    private var isSmallScreen: Bool {
        return UIScreen.main.bounds.height < 700
    }
    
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
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(subscriptionStatusDidChange),
            name: .subscriptionStatusChanged,
            object: nil
        )
    }
    
    @objc private func subscriptionStatusDidChange() {
        DispatchQueue.main.async { [weak self] in
            self?.collectionView.reloadData()
        }
    }
        
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        viewModel?.deleteItem()
//        print(collectionView.indexPathsForSelectedItems)
    }
}

extension CreatePmdViewController {
    func configureContents() {
        configureView()
        configureStackAndScroll()
        configureNameText()
        configurePomodoro()
        configurePomodoroLabel()
        configureBreakTime()
        configureBreakLabel()
        configureRepeatSection()
        configureRepeatLabel()
        configureRepeatPicker()
        configurePetContainer()
        configurePetLabel()
        configureCollectionView()
        configureScheduleContainer()
        configureScheduleLabel()
        configureScheduleStack()
        configureDoneButton()
    }
    
    func configureView() {
        view.backgroundColor = .myDark2
        title = "Pet Pomodoro"
    }
    
    private func configureStackAndScroll() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(mainStack)
        
        scrollView.keyboardDismissMode = .interactive
        mainStack.axis = .vertical
        mainStack.spacing = 4
        mainStack.alignment = .fill
        mainStack.distribution = .fill
    }

    func configureNameText() {
//        view.addSubview(nameText)
        mainStack.addArrangedSubview(nameText)
        
        nameText.borderStyle = .none
        nameText.backgroundColor = .myLightDark3
        nameText.tintColor = .myBlue
        nameText.layer.cornerRadius = 8
        nameText.clipsToBounds = true
        nameText.delegate = self
        nameText.textColor = .white
        nameText.font = UIFont.systemFont(ofSize: 18)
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
//        view.addSubview(pomodoroButton)
        mainStack.addArrangedSubview(pomodoroButton)
        
        pomodoroButton.setTitle("Pomodoro", for: .normal)
        pomodoroButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        pomodoroButton.backgroundColor = .myLightDark3
        pomodoroButton.titleLabel?.textAlignment = .left
        pomodoroButton.contentHorizontalAlignment = .left
        pomodoroButton.contentEdgeInsets = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 0)
        pomodoroButton.layer.cornerRadius = 8
        pomodoroButton.tag = 1
        pomodoroButton.addTarget(self, action: #selector(timerAction), for: .touchUpInside)
    }
    private func configurePomodoroLabel() {
        pomodoroButton.addSubview(pomodoroLabel)
        
        pomodoroLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        pomodoroLabel.textColor = .white
    }
    private func configureBreakTime() {
//        view.addSubview(breakTimeButton)
        mainStack.addArrangedSubview(breakTimeButton)
        
        breakTimeButton.setTitle("Break Period", for: .normal)
        breakTimeButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        breakTimeButton.backgroundColor = .myLightDark3
        breakTimeButton.contentHorizontalAlignment = .left
        breakTimeButton.contentEdgeInsets = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 0)
        breakTimeButton.layer.cornerRadius = 8
        breakTimeButton.tag = 0
        breakTimeButton.addTarget(self, action: #selector(timerAction), for: .touchUpInside)
    }
    private func configureBreakLabel() {
        breakTimeButton.addSubview(breakLabel)
        
        breakLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        breakLabel.textColor = .white
        
    }
    private func configureRepeatSection() {
//        view.addSubview(repeatContainer)
        mainStack.addArrangedSubview(repeatContainer)
        
        repeatContainer.backgroundColor = .myLightDark3
        repeatContainer.layer.cornerRadius = 8
    }
    private func configureRepeatLabel() {
        repeatContainer.addSubview(repeatLabel)
        
        repeatLabel.text = "Target"
        repeatLabel.textColor = .white
        repeatLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        repeatLabel.backgroundColor = .myLightDark3
        repeatLabel.layer.cornerRadius = 8
    }
    private func configureRepeatPicker() {
        repeatContainer.addSubview(repeatCountPicker)
        
        repeatCountPicker.delegate = self
        repeatCountPicker.dataSource = self
    }
    
    private func configurePetContainer() {
//        view.addSubview(petContainer)
        mainStack.addArrangedSubview(petContainer)
        
        petContainer.backgroundColor = .myLightDark3
        petContainer.layer.cornerRadius = 8
    }
    private func configurePetLabel() {
        petContainer.addSubview(petLabel)
        
        petLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        petLabel.text = "Pet"
        petLabel.textColor = .white
        petLabel.backgroundColor = .clear
        petLabel.layer.cornerRadius = 8
    }
    private func configureCollectionView() {
        petContainer.addSubview(collectionView)
        
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.backgroundColor = .myLightDark3
        collectionView.register(SelectPetCell.self, forCellWithReuseIdentifier: "Cell")
        collectionView.showsHorizontalScrollIndicator = false
    }
    
    private func configureScheduleContainer() {
//        view.addSubview(scheduleContainer)
        mainStack.addArrangedSubview(scheduleContainer)
        
        scheduleContainer.backgroundColor = .myLightDark3
        scheduleContainer.layer.cornerRadius = 8
    }
    
    private func configureScheduleLabel() {
        scheduleContainer.addSubview(scheduleLabel)
        
        scheduleLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        scheduleLabel.textColor = .white
        scheduleLabel.text = "Schedule Your Pomodoro"
        scheduleLabel.backgroundColor = .clear
    }
    
    private func updateScheduleUI(schedule: [Bool]) {
        for (index, view) in scheduleStack.arrangedSubviews.enumerated() {
            guard let button = view as? UIButton else { continue }
            
            let isSelected = schedule[index]
            
            button.isSelected = isSelected
            button.layer.borderColor = isSelected ? UIColor.myBlue.cgColor : UIColor.white.cgColor
        }
    }
    
    private func configureScheduleStack() {
        scheduleContainer.addSubview(scheduleStack)
        
        scheduleStack.axis = .horizontal
        scheduleStack.distribution = .fillEqually
        scheduleStack.spacing = 4
        scheduleStack.alignment = .center
        
        scheduleStack.layoutMargins = UIEdgeInsets(top: 0, left: 8, bottom: 0, right: 8)
        scheduleStack.isLayoutMarginsRelativeArrangement = true
        
        for (index, day) in Day.allCases.enumerated() {
            let dayButton = UIButton()
            
            dayButton.setTitle(day.displayName, for: .normal)
            dayButton.setTitleColor(.white, for: .normal)
            dayButton.titleLabel?.font = UIFont.systemFont(ofSize: 18)
            
            dayButton.layer.borderWidth = 2
            dayButton.layer.borderColor = UIColor.white.cgColor
            dayButton.layer.cornerRadius = 8
            
            dayButton.tag = index
            dayButton.addTarget(self, action: #selector(scheduleAction), for: .touchUpInside)
            
            scheduleStack.addArrangedSubview(dayButton)
        }

    }
    
    func configureDoneButton() {
        view.addSubview(doneButton)
        
        doneButton.setTitle("Done", for: .normal)
        doneButton.setTitleColor(.white, for: .normal)
        doneButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        doneButton.layer.cornerRadius = 8
        doneButton.backgroundColor = .myBlue
        doneButton.isEnabled = false
        doneButton.alpha = 0.5
        doneButton.addTarget(self, action: #selector(done), for: .touchUpInside)
    }

    func setConstraints() {
 
        scrollView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide)
                    make.left.right.equalToSuperview()
                    make.bottom.equalTo(doneButton.snp.top).offset(-12)
        }
        
        contentView.snp.makeConstraints { make in
            make.edges.equalTo(scrollView)
            make.width.equalTo(scrollView)
        }

        mainStack.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(10)
        }

        nameText.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
        
        pomodoroButton.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
        
        breakTimeButton.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
        
        repeatContainer.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
        
        petContainer.snp.makeConstraints { make in
            make.height.equalTo(170)
        }
        
        scheduleContainer.snp.makeConstraints { make in
            make.height.equalTo(90)
        }
        
        doneButton.snp.makeConstraints { make in
            make.height.equalTo(50)
            make.width.equalTo(mainStack)
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-8)
            make.centerX.equalToSuperview()
        }

        
        pomodoroLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(12)
            make.centerY.equalToSuperview()
        }
        
        breakLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(12)
            make.centerY.equalToSuperview()
        }

        repeatLabel.snp.makeConstraints { make in
            make.left.equalToSuperview().inset(12)
            make.centerY.equalToSuperview()
        }
        
        repeatCountPicker.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(8)
            make.centerY.equalToSuperview()
            make.width.equalTo(120)
            make.height.equalTo(50)
        }
        
        petLabel.snp.makeConstraints { make in
            make.left.equalToSuperview().inset(12)
            make.top.equalToSuperview().offset(4)
            make.height.equalTo(30)
        }
        
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(petLabel.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalToSuperview().inset(8)
        }
        
        scheduleLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(4)
            make.left.equalToSuperview().inset(12)
            make.height.equalTo(30)
        }
        
        scheduleStack.snp.makeConstraints { make in
            make.top.equalTo(scheduleLabel.snp.bottom).offset(4)
            make.left.right.equalToSuperview()
            make.bottom.equalToSuperview().inset(8)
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
        guard let viewModel else { return }
        
        let isPomodoro = (sender.tag == 1)
        let currentMinutes = isPomodoro ? Int(viewModel.tempPomodoroTime) : Int(viewModel.tempBreakTime)
        
        let vc = TimerPickerBuilder.make(timerMode: isPomodoro, initialMinutes: currentMinutes)
        
        vc.configure { [weak self] selectedMinutes in
            DispatchQueue.main.async {
                if isPomodoro {
                    self?.pomodoroLabel.text = "\(selectedMinutes) min"
                    self?.viewModel?.tempPomodoroTime = Int64(selectedMinutes)
                } else {
                    self?.breakLabel.text = "\(selectedMinutes) min"
                    self?.viewModel?.tempBreakTime = Int64(selectedMinutes)
                }
            }
        }
        
        if let sheet = vc.sheetPresentationController {
            sheet.detents = [.medium()]
            sheet.prefersGrabberVisible = true
        }
        present(vc, animated: true)
    }
    
    @objc
    private func scheduleAction(_ sender: UIButton) {
        sender.isSelected.toggle()
        sender.layer.borderColor = sender.isSelected ? UIColor.myBlue.cgColor : UIColor.white.cgColor
        viewModel?.scheduleButtonAction(index: sender.tag, isSelected: sender.isSelected)
    }
    
    @objc
    private func textFieldDidChange(_ textField: UITextField) {
        updateDoneButtonState()
    }
        
    private func updateDoneButtonState() {
        guard let viewModel else { return }
        
        let isEnabled = viewModel.isDoneEnabled(name: nameText.text)
            
        doneButton.isEnabled = isEnabled
        doneButton.alpha = isEnabled ? 1.0 : 0.5
    }
    
    static func configureCVLayout() -> UICollectionViewLayout {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        return layout
    }
}

extension CreatePmdViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentText = textField.text ?? ""
        let maxLength = isSmallScreen ? 19 : 23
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

extension CreatePmdViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 5
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath) as? SelectPetCell else { return UICollectionViewCell()}
        
        if let petCell = viewModel?.cellForItemAt(index: indexPath) {
            cell.configureCell(with: petCell, at: indexPath.item)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, shouldSelectItemAt indexPath: IndexPath) -> Bool {
        guard let viewModel else { return false }
        return viewModel.shouldSelectItemAt(indexPath: indexPath)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        viewModel?.didSelectItemAt(index: indexPath)
    }
}

extension CreatePmdViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let padding: CGFloat = 24
//        let cellWidth = (petContainer.frame.width - padding) / 5
        let cellWidth = max(50, (petContainer.frame.width - padding) / 5)

        return CGSize(width: cellWidth, height: cellWidth * 1.5)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 16
    }
    
}

extension CreatePmdViewController: CreatePmdViewModelDelegate {
    func handleViewModelOutputs(_ output: CreatePmdViewModelOutput) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            switch output {
            case .updateLabels(let pomodoro, let breakTime, let name, let repeatCount, let petIndex, let schedule):
                pomodoroLabel.text = "\(pomodoro) min"
                breakLabel.text = "\(breakTime) min"
                nameText.text = name
                repeatCountPicker.selectRow(Int(repeatCount - 1), inComponent: 0, animated: false)
                collectionView.selectItem(at: petIndex, animated: false, scrollPosition: .left)
                updateScheduleUI(schedule: schedule)
                updateDoneButtonState()
                
            case .updateSchedule(let schedule):
                updateScheduleUI(schedule: schedule)
                updateDoneButtonState()
            }
        }
    }
    
    func navigate(to route: CreatePmdRoute) {
        switch route {
        case .paywall:
            let vc = PaywallBuilder.make()
            present(vc, animated: true)
        }
    }
}

