//
//  PomodoroViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//

import UIKit
import SnapKit

class PomodoroViewController: UIViewController {
    
    var backgroundImage = UIImageView(image: UIImage(named: "image2"))
    var timerLabel = UILabel()
    var remainingRepeatLabel = UILabel()
    var pomodoroBreakContainer = UISegmentedControl()
    var startButton = UIButton(type: .system)
    var restartButton = UIButton()
    var pauseButton = UIButton()
    var buttonContainer = UIView()
    var petImage = UIImageView()
    var circle = CAShapeLayer()
    var backgroundCircle = CAShapeLayer()
    var circleView = UIView()
    private var previousSegmentIndex: Int = 0
    let config = UIImage.SymbolConfiguration(pointSize: 25, weight: .bold)
    private var hasConfiguredCircle = false
    
    var viewModel: PomodoroViewModelProtocol? {
        didSet {
            viewModel?.delegate = self
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureContents()
        setConstraints()
        viewModel?.setupInitialTimer()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        if !hasConfiguredCircle && circleView.bounds.width > 0 {
            configureCircle()
            circleView.layer.cornerRadius = circleView.bounds.width / 2
            hasConfiguredCircle = true
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if isMovingFromParent || isBeingDismissed {
            viewModel?.stop()
        }
    }
}

extension PomodoroViewController {
    private func configureContents() {
        configureView()
        configureBackButton()
        configureBackgroundImage()
        configureLabelStack()
        configureCircleView()
        configureTimer()
        configureRepeatLabel()
        configureButtonContainer()
        configureStartButton()
        configurePauseButton()
        configureRestartButton()
        configureImage()
    }
    
    private func configureView() {
        view.backgroundColor = .myDark2
        title = "Pet Pomodoro"
    }
    
    private func configureBackButton() {
        navigationItem.backAction = UIAction { [weak self] _ in
            guard let self else { return }
                
            guard viewModel?.isPomodoroStarted == true else {
                navigationController?.popViewController(animated: true)
                return
            }
            showAc()
        }
    }
    
    private func configureBackgroundImage(){
        view.addSubview(backgroundImage)
        view.sendSubviewToBack(backgroundImage)
        
        backgroundImage.contentMode = .scaleAspectFill
        backgroundImage.clipsToBounds = true
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = backgroundImage.bounds
        gradientLayer.colors = [
//            UIColor.black.withAlphaComponent(0.2).cgColor,
            UIColor.clear.cgColor,
            UIColor.black.withAlphaComponent(0.8).cgColor
        ]
        gradientLayer.locations = [0.0, 1.0]
        backgroundImage.layer.addSublayer(gradientLayer)
    }
    
    private func configureCircleView() {
        view.addSubview(circleView)
        
        circleView.clipsToBounds = true
    }
    
    private func configureLabelStack() {
        view.addSubview(pomodoroBreakContainer)
        
        let normalAttributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 18),
            .foregroundColor: UIColor.myBlue.withAlphaComponent(0.3),
        ]

        let selectedAttributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.boldSystemFont(ofSize: 18),
            .foregroundColor: UIColor.myBlue
        ]

        pomodoroBreakContainer.setTitleTextAttributes(normalAttributes, for: .normal)
        pomodoroBreakContainer.setTitleTextAttributes(selectedAttributes, for: .selected)
        pomodoroBreakContainer.backgroundColor = .myDark2
        pomodoroBreakContainer.selectedSegmentTintColor = .myDark2
    
        pomodoroBreakContainer.insertSegment(withTitle: "Pomodoro", at: 0, animated: true)
        pomodoroBreakContainer.insertSegment(withTitle: "Break", at: 1, animated: true)
    
        pomodoroBreakContainer.addTarget(self, action: #selector(segmentChanged), for: .valueChanged)
        pomodoroBreakContainer.selectedSegmentIndex = 0
    }
    
    @objc private func segmentChanged(_ sender: UISegmentedControl) {
        let newIndex = sender.selectedSegmentIndex
        let isBreak = newIndex == 1

        if viewModel?.isPomodoroStarted == true {
            sender.selectedSegmentIndex = previousSegmentIndex
            
            showSwitchAlert(isBreak: isBreak)
            return
        }

        previousSegmentIndex = newIndex
        switchMode(isBreak: isBreak)
    }
    
    private func showSwitchAlert(isBreak: Bool) {
        let ac = UIAlertController(
            title: "Progress Will Be Lost",
            message: "If you switch now, your current session will be reset.",
            preferredStyle: .alert
        )
        
        ac.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        ac.addAction(UIAlertAction(title: "Switch", style: .destructive, handler: { [weak self] _ in
            guard let self else { return }

            self.previousSegmentIndex = isBreak ? 1 : 0
            self.pomodoroBreakContainer.selectedSegmentIndex = self.previousSegmentIndex
            
            self.switchMode(isBreak: isBreak)
        }))
        
        present(ac, animated: true)
    }
    
    private func switchMode(isBreak: Bool) {
        viewModel?.breakOrPomodoro = isBreak
        resetCircleAnimation()
        remainingRepeatLabel.isHidden = isBreak
        viewModel?.stop()
        viewModel?.buttonStateReset()
        viewModel?.setupInitialTimer()
    }

    private func configureTimer() {
        view.addSubview(timerLabel)
        
        timerLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 40, weight: .bold)
        timerLabel.textAlignment = .center
        timerLabel.textColor = .white
    }
    
    private func configureRepeatLabel() {
        guard let viewModel else { return }
        view.addSubview(remainingRepeatLabel)
        
        let font = UIFont(name: "MarkerFelt-Thin", size: 40)
        remainingRepeatLabel.font = font
        remainingRepeatLabel.textColor = .myBlue
        remainingRepeatLabel.text = "x\(viewModel.getRepeatLeft())"
    }
    private func configureCircle() {

        let radius = circleView.bounds.width / 2 - 2

        let center = CGPoint(
            x: circleView.bounds.midX,
            y: circleView.bounds.midY
        )
 
        let circlePath = UIBezierPath(
            arcCenter: center,
            radius: radius,
            startAngle: -.pi / 2,
            endAngle: 3 * .pi / 2,
            clockwise: true
        )
        
        backgroundCircle.path = circlePath.cgPath
        backgroundCircle.strokeColor = UIColor.myBlue.withAlphaComponent(0.3).cgColor
        backgroundCircle.lineWidth = 4
        backgroundCircle.fillColor = UIColor.clear.withAlphaComponent(0.2).cgColor
        backgroundCircle.strokeEnd = 1
        
        circle.path = circlePath.cgPath
        circle.strokeColor = UIColor.myBlue.cgColor
        circle.lineWidth = 4
        circle.fillColor = UIColor.clear.cgColor
        circle.strokeStart = 0
        circle.strokeEnd = 1
        
        backgroundCircle.zPosition = 0
        circle.zPosition = 2

        circleView.layer.addSublayer(backgroundCircle)
        circleView.layer.addSublayer(circle)
        circleView.layer.masksToBounds = true
    }

    func animateCircle() {
        guard let viewModel else { return }
        
        circle.removeAnimation(forKey: "strokeAnimation")
        
        let animation = CABasicAnimation(keyPath: "strokeEnd")
        animation.fromValue = 1
        animation.toValue = 0
        animation.duration = viewModel.getDuration()
        animation.fillMode = .forwards
        animation.isRemovedOnCompletion = false
        animation.timingFunction = CAMediaTimingFunction(name: .linear)
        
        circle.add(animation, forKey: "strokeAnimation")
        
        circle.speed = 1.0
        circle.timeOffset = 0.0
        circle.beginTime = 0.0
    }
    
    private func configureImage() {
        guard let viewModel else { return }
        
        circleView.addSubview(petImage)

        
        petImage.layer.zPosition = 2
        petImage.image = UIImage(named: viewModel.getPetImage())
        petImage.contentMode = .scaleAspectFit
        petImage.clipsToBounds = true
    }
    
    private func configureButtonContainer() {
        view.addSubview(buttonContainer)
        
        buttonContainer.backgroundColor = .clear
    }
    
    private func configureStartButton() {
        buttonContainer.addSubview(startButton)
        
        startButton.setImage(UIImage(systemName: "play.fill", withConfiguration: config), for: .normal)
        startButton.customButtonStyleConfiguration()
        startButton.addTarget(self, action: #selector(startTapped), for: .touchUpInside)
    }
    
    private func configurePauseButton() {
        buttonContainer.addSubview(pauseButton)
        
        pauseButton.setImage(UIImage(systemName: "pause.fill", withConfiguration: config), for: .normal)
        pauseButton.customButtonStyleConfiguration()
        pauseButton.isHidden = true
        pauseButton.addTarget(self, action: #selector(pauseAction), for: .touchUpInside)
    }
    
    private func configureRestartButton() {
        buttonContainer.addSubview(restartButton)
        
        restartButton.setImage(UIImage(systemName: "gobackward", withConfiguration: config), for: .normal)
        restartButton.customButtonStyleConfiguration()
        restartButton.isHidden = true
        restartButton.addTarget(self, action: #selector(restartAction), for: .touchUpInside)
    }
    
    private func showAc() {
        let ac = UIAlertController(
            title: "You Still Have Work To Do",
            message: "If you leave now, your progress for current pomodoro will be lost.",
            preferredStyle: .alert
        )
            
        ac.addAction(UIAlertAction(title: "Cancel", style: .cancel))
            
        ac.addAction(UIAlertAction(title: "Quit", style: .destructive, handler: { [weak self] _ in
            guard let self else { return }
            viewModel?.stop()
            navigationController?.popViewController(animated: true)
        }))
            
        present(ac, animated: true)
    }
    
    private func setConstraints() {
        backgroundImage.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        pomodoroBreakContainer.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(8)
            make.centerX.equalToSuperview()
            make.height.equalTo(40)
            make.width.equalToSuperview()
        }
        
        circleView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview()
            make.height.equalToSuperview().multipliedBy(0.3)
            make.width.equalTo(circleView.snp.height)
        }
        
        petImage.snp.makeConstraints { make in
            make.centerX.equalTo(circleView)
            make.centerY.equalTo(circleView).dividedBy(0.8)
            make.width.equalTo(circleView).offset(-20)
            make.height.equalTo(circleView).offset(-20)
        }
        
        timerLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(circleView.snp.bottom)
            make.bottom.equalTo(buttonContainer.snp.top)
            make.width.equalTo(200)
        }
        
        remainingRepeatLabel.snp.makeConstraints { make in
            make.centerY.equalTo(timerLabel)
            make.left.equalTo(timerLabel.snp.right).offset(12)
            make.height.equalTo(30)
        }
        
        buttonContainer.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide)
            make.height.equalTo(80)
            make.width.equalTo(180)
        }
        
        startButton.snp.makeConstraints { make in
            make.center.equalTo(buttonContainer)
            make.width.height.equalTo(60)
        }
        
        pauseButton.snp.makeConstraints { make in
            make.leading.equalTo(buttonContainer)
            make.centerY.equalTo(buttonContainer)
            make.width.height.equalTo(60)
        }
        
        restartButton.snp.makeConstraints { make in
            make.trailing.equalTo(buttonContainer)
            make.centerY.equalTo(buttonContainer)
            make.width.height.equalTo(60)
        }
    }
}

extension PomodoroViewController {
    
    @objc private func startTapped() {
        guard let viewModel else { return }
        
        let shouldResume = circle.speed == 0.0 && circle.animation(forKey: "strokeAnimation") != nil
        
        viewModel.start()
        
        if shouldResume {
            resumeCircleAnimation()
        } else {
            animateCircle() 
        }
    }

    @objc private func pauseAction() {
        guard let viewModel else { return }
        
        viewModel.pause()
        pauseCircleAnimation()
    }

    @objc private func restartAction() {
        guard let viewModel else { return }
        
        viewModel.restart()
        resetCircleAnimation()
    }
    
    func pauseCircleAnimation() {
        let pausedTime = circle.convertTime(CACurrentMediaTime(), from: nil)
        circle.speed = 0.0
        circle.timeOffset = pausedTime
    }
        
    func resumeCircleAnimation() {
        let pausedTime = circle.timeOffset
        circle.speed = 1.0
        circle.timeOffset = 0.0
        circle.beginTime = CACurrentMediaTime() - pausedTime
    }
        
    func resetCircleAnimation() {
        circle.removeAllAnimations()
        circle.speed = 1.0
        circle.timeOffset = 0.0
        circle.beginTime = 0.0
        circle.strokeEnd = 1.0
    }
}

extension PomodoroViewController: PomodoroViewModelDelegate {
    func handleViewModelOutput(_ output: PomodoroViewModelOutput) {
        DispatchQueue.main.async { [weak self] in
            guard let self,
                  let viewModel else { return }
            switch output {
            case .updateTimerDisplay(let timeString):
                timerLabel.text = timeString
                
            case .timerDidFinish(let repeatLeft):
                timerLabel.text = "00:00:00"
                if repeatLeft == 0 {
//                    print("congrats")
                    remainingRepeatLabel.text = "x\(repeatLeft)"
                    viewModel.markTodayAsCompleted()
                } else {
                    remainingRepeatLabel.text = "x\(repeatLeft)"
                }
                
            case .buttonState(let isRestartActive):
                if isRestartActive {
                    startButton.isHidden = true
                    restartButton.isHidden = false
                    pauseButton.isHidden = false
                } else {
                    startButton.isHidden = false
                    restartButton.isHidden = true
                    pauseButton.isHidden = true
                }
            case .petUpdate:
                petImage.image = UIImage(named: viewModel.getPetImage())
            }
        
        }
    }
}


extension UIButton {
    func customButtonStyleConfiguration() {
        tintColor = .myBlue
        backgroundColor = .myLightDark3
        layer.cornerRadius = 12
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.6
        layer.shadowOffset = CGSize(width: 2, height: 2)
        layer.shadowRadius = 4
    }
}


