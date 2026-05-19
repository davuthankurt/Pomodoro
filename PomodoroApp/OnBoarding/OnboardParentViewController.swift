//
//  OnboardParentViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 8.03.2026.
//

import UIKit

final class OnboardParentViewController: UIPageViewController {

    var pages = [UIViewController]()
    
    let pageControl = UIPageControl()
    let initialPage = 0
    let nextButton = UIButton()
    
    var pageControlBottomAnchor: NSLayoutConstraint?
    var buttonRightAnchor: NSLayoutConstraint?
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        configureContents()
        setConstraints()
    }
}

extension OnboardParentViewController {
    
    private func configureContents() {
        configureView()
        configurePageViewController()
        setupVCs()
        configurePageControl()
        configureButton()
    }
    
    private func configureView() {
        
        let gradientLayer = CAGradientLayer()
        
        gradientLayer.frame = view.bounds
        gradientLayer.colors = [
            UIColor.white.cgColor,
            UIColor(red: 0/256, green: 0/256, blue: 64/256, alpha: 1).cgColor
        ]
        gradientLayer.locations = [0.2, 0.9]
        view.layer.insertSublayer(gradientLayer, at: 0)
    }
    
    private func configurePageViewController() {
        dataSource = self
        delegate = self
    }
    
    private func configurePageControl() {
        view.addSubview(pageControl)
        pageControl.backgroundStyle = .minimal
        pageControl.backgroundColor = UIColor(red: 239/256, green: 238/256, blue: 234/256, alpha: 1)
        pageControl.currentPageIndicatorTintColor = UIColor(red: 16/256, green: 55/256, blue: 92/256, alpha: 1)
        pageControl.pageIndicatorTintColor = UIColor(red: 16/256, green: 55/256, blue: 92/256, alpha: 1).withAlphaComponent(0.5)

        pageControl.layer.cornerRadius = 12
        pageControl.numberOfPages = pages.count
        pageControl.currentPage = initialPage
        pageControl.addTarget(self, action: #selector(pageControlTapped(_:)), for: .valueChanged)
    }
    
    private func configureButton() {
        view.addSubview(nextButton)
        
        nextButton.setTitle("Next", for: .normal)
        nextButton.backgroundColor = UIColor(red: 239/256, green: 238/256, blue: 234/256, alpha: 1)
        nextButton.setTitleColor(UIColor(red: 16/256, green: 55/256, blue: 92/256, alpha: 1), for: .normal)
        nextButton.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        nextButton.layer.cornerRadius = 20
        nextButton.addTarget(self, action: #selector(nextTapped), for: .primaryActionTriggered)
    }

    private func setConstraints() {
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            pageControl.widthAnchor.constraint(equalToConstant: 80),
            pageControl.heightAnchor.constraint(equalToConstant: 20),
            pageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            nextButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50),
            nextButton.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.3),
            nextButton.heightAnchor.constraint(equalTo: nextButton.widthAnchor, multiplier: 0.5)
        ])

        pageControlBottomAnchor = view.bottomAnchor.constraint(equalToSystemSpacingBelow: pageControl.bottomAnchor, multiplier: 2)
        buttonRightAnchor = nextButton.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor, constant: -20)
        pageControlBottomAnchor?.isActive = true
        buttonRightAnchor?.isActive = true
    }
    

    func setupVCs() {
        let page1 = OnboardingViewController(imageName: "Logo4.2",
                                             titleText: "Welcome to Pet\nPomodoro",
                                             subtitleText: "A pomodoro timer for you to work with your favorite pet.")
        let page2 = OnboardingViewController(imageName: "Group_photo1.5",
                                             titleText: "Choose Your Pet",
                                             subtitleText: "Keep them happy with your hardwork. Be careful, they might get upset if you don't pay enough attention.")
        let page3 = OnboardingViewController(imageName: "onboarding3.1",
                                             titleText: "Editing Pomodoros",
                                             subtitleText: "You can edit your pomodoros by just simply swiping left.")
        let page4 = LandingViewController()
        
        pages.append(page1)
        pages.append(page2)
        pages.append(page3)
        pages.append(page4)
        
        setViewControllers([pages[initialPage]], direction: .forward, animated: true, completion: nil)
    }
}

extension OnboardParentViewController: UIPageViewControllerDataSource {
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {

        guard let currentIndex = pages.firstIndex(of: viewController) else { return nil }
        
        if currentIndex == 0 {
            return pages.last
        } else {
            return pages[currentIndex - 1]
        }
    }
        
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        guard let currentIndex = pages.firstIndex(of: viewController) else { return nil }

        if currentIndex < pages.count - 1 {
            return pages[currentIndex + 1]
        } else {
            return pages.first
        }
    }
}

extension OnboardParentViewController: UIPageViewControllerDelegate {
    
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        
        guard let viewControllers = pageViewController.viewControllers else { return }
        guard let currentIndex = pages.firstIndex(of: viewControllers[0]) else { return }
        
        pageControl.currentPage = currentIndex
        animateControlsIfNeeded()
    }
    
    private func animateControlsIfNeeded() {
        let lastPage = pageControl.currentPage == pages.count - 1
        
        if lastPage {
            hideControls()
        } else {
            showControls()
        }

        UIViewPropertyAnimator.runningPropertyAnimator(withDuration: 0.5, delay: 0, options: [.curveEaseOut], animations: {
            self.view.layoutIfNeeded()
        }, completion: nil)
    }
    
    private func hideControls() {
        pageControlBottomAnchor?.constant = -80
        buttonRightAnchor?.constant = 150
    }

    private func showControls() {
        pageControlBottomAnchor?.constant = 16
        buttonRightAnchor?.constant = -20
    }
}

extension OnboardParentViewController {

    @objc
    func pageControlTapped(_ sender: UIPageControl) {
        setViewControllers([pages[sender.currentPage]], direction: .forward, animated: true, completion: nil)
        animateControlsIfNeeded()
    }
    
    @objc
    func nextTapped() {
        pageControl.currentPage += 1
        goToNextPage()
        animateControlsIfNeeded()
    }
    
    func goToNextPage(animated: Bool = true, completion: ((Bool) -> Void)? = nil) {
        guard let currentPage = viewControllers?[0] else { return }
        guard let nextPage = dataSource?.pageViewController(self, viewControllerAfter: currentPage) else { return }
        
        setViewControllers([nextPage], direction: .forward, animated: animated, completion: completion)
    }
}
