//
//  PomodoroViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//

import UIKit

class PomodoroViewController: UIViewController {

    let timerLabel = UILabel()
    let startButton = UIButton(type: .system)
    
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

    private func configureContents() {
        configureView()
        configureTimer()
        configureStartButton()
    }
    
    private func configureView() {
        view.backgroundColor = .myDark
    }
    
    private func configureTimer() {
        view.addSubview(timerLabel)
        
        timerLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 40, weight: .bold)
        timerLabel.textAlignment = .center
        timerLabel.textColor = .white
    }
    
    private func configureStartButton() {
        view.addSubview(startButton)
        
        startButton.setTitle("Start Pomodoro", for: .normal)
        startButton.addTarget(self, action: #selector(startTapped), for: .touchUpInside)
    }
    
    private func setConstraints() {
        timerLabel.translatesAutoresizingMaskIntoConstraints = false
        startButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            timerLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            timerLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            timerLabel.widthAnchor.constraint(equalToConstant: 200),
            startButton.topAnchor.constraint(equalTo: timerLabel.bottomAnchor, constant: 20),
            startButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
}

extension PomodoroViewController {
    @objc private func startTapped() {
        viewModel?.start()
    }
}

extension PomodoroViewController: PomodoroViewModelDelegate {
    func handleViewModelOutput(_ output: PomodoroViewModelOutput) {
        DispatchQueue.main.async { [weak self] in
            switch output {
            case .updateTimerDisplay(let timeString):
                self?.timerLabel.text = timeString
                
            case .timerDidFinish:
                self?.timerLabel.text = "00:00:00"
                print("Pomodoro tamamlandı!")
            }
        }
    }
}
