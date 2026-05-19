//
//  AutoScrollableCardsComponent.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.04.2026.
//

import UIKit
import SnapKit

final class AutoScrollingCollectionView: UIView {
    
    weak var delegate: AutoScrollingCollectionViewDelegate?
    
    private let collectionView: UICollectionView
    private let pageControl = UIPageControl()
    private let emptyStateLabel = UILabel()
    
    private var items: [TaskCardPresentation] = []
    private var timer: Timer?
    
    private let cellWidthRatio: CGFloat = 0.9
    private let autoScrollInterval: TimeInterval = 7.0
    private var isSmallScreen: Bool {
        return UIScreen.main.bounds.height < 700
    }
    override init(frame: CGRect) {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 16
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        super.init(frame: frame)
        
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    deinit {
        timer?.invalidate()
    }
    
    private func setupUI() {
        addSubview(collectionView)
        addSubview(pageControl)
        addSubview(emptyStateLabel)

        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.decelerationRate = .fast // 🔥 snap hissi
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(TaskCardCell.self, forCellWithReuseIdentifier: TaskCardCell.identifier)
        
        pageControl.pageIndicatorTintColor = .white
        pageControl.currentPageIndicatorTintColor = .myBlue
        pageControl.addTarget(self, action: #selector(pageChanged), for: .valueChanged)
        
        emptyStateLabel.text = "There are no tasks for today"
        emptyStateLabel.font = .systemFont(ofSize: isSmallScreen ? 10 : 12, weight: .semibold)
        emptyStateLabel.textColor = .systemGray2
        emptyStateLabel.textAlignment = .center
        emptyStateLabel.numberOfLines = 0
        emptyStateLabel.isHidden = true
        
        collectionView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalToSuperview().multipliedBy(0.9)
        }
        
        pageControl.snp.makeConstraints { make in
            make.top.equalTo(collectionView.snp.bottom).offset(4)
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
        }
        
        emptyStateLabel.snp.makeConstraints { make in
            make.top.equalTo(collectionView.snp.bottom).offset(isSmallScreen ? 0 : 4)
            make.centerX.equalToSuperview()
            make.left.right.equalToSuperview().inset(16)
            make.bottom.equalToSuperview()
        }
    }
    
    func setItems(_ items: [TaskCardPresentation]) {
        timer?.invalidate()
        timer = nil
        
        self.items = items
        
        let isEmpty = items.isEmpty
        pageControl.isHidden = isEmpty
        emptyStateLabel.isHidden = !isEmpty
        
        pageControl.numberOfPages = items.count
        pageControl.currentPage = 0
        
        collectionView.reloadData()
        collectionView.layoutIfNeeded()
        
        DispatchQueue.main.async { [weak self] in
            self?.centerInitial()
            self?.configureTimer()
        }
    }
    
    private func centerInitial() {
        let inset = (collectionView.frame.width * (1 - cellWidthRatio)) / 2
        collectionView.contentInset = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
        collectionView.setContentOffset(CGPoint(x: -inset, y: 0), animated: false)
    }
    
    private func scrollTo(index: Int, animated: Bool) {
        guard index >= 0 && index < items.count else { return }
        let indexPath = IndexPath(item: index, section: 0)
        collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: animated)
    }
    
    private func scrollNext() {
        guard !items.isEmpty else { return }
        let next = (pageControl.currentPage + 1) % items.count
        scrollTo(index: next, animated: true)
    }
    
    private func configureTimer() {
        timer?.invalidate()
        
        guard items.count > 1 else { return }
        
        timer = Timer.scheduledTimer(withTimeInterval: autoScrollInterval, repeats: true) { [weak self] _ in
            self?.scrollNext()
        }
    }
    
    private func restartTimer() {
        configureTimer()
    }
    
    private func updateCurrentPage() {
        let visibleRect = CGRect(origin: collectionView.contentOffset, size: collectionView.bounds.size)
        let centerPoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)
        
        if let indexPath = collectionView.indexPathForItem(at: centerPoint) {
            pageControl.currentPage = indexPath.item
        }
    }
    
    @objc private func pageChanged() {
        let index = pageControl.currentPage
        scrollTo(index: index, animated: true)
        restartTimer()
    }
}

extension AutoScrollingCollectionView: UICollectionViewDelegate {
        
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        timer?.invalidate()
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        updateCurrentPage()
        restartTimer()
    }
    
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        updateCurrentPage()
        restartTimer()
    }
    
    func scrollViewWillEndDragging(_ scrollView: UIScrollView,
                                   withVelocity velocity: CGPoint,
                                   targetContentOffset: UnsafeMutablePointer<CGPoint>) {
        
        let layout = collectionView.collectionViewLayout as! UICollectionViewFlowLayout
        let cellWidth = collectionView.frame.width * cellWidthRatio + layout.minimumLineSpacing
        let offset = targetContentOffset.pointee.x + scrollView.contentInset.left
        
        let index = round(offset / cellWidth)
        let newOffset = index * cellWidth - scrollView.contentInset.left
        targetContentOffset.pointee.x = newOffset
        
        pageControl.currentPage = Int(index)
    }
}

extension AutoScrollingCollectionView: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return items.isEmpty ? 1 : items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TaskCardCell.identifier, for: indexPath) as! TaskCardCell
        
        if items.isEmpty {
            cell.configureAsPlaceholder()
        } else {
            cell.configure(with: items[indexPath.item])
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if !items.isEmpty {
            let item = items[indexPath.item]
            delegate?.didSelectItem(at: indexPath.item, presentation: item)
        }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let height = collectionView.frame.height
        let width = collectionView.frame.width * cellWidthRatio
        
        return CGSize(width: width, height: height)
    }
}


protocol AutoScrollingCollectionViewDelegate: AnyObject {
    func didSelectItem(at index: Int, presentation: TaskCardPresentation)
}
