//
//  PetStoreViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.01.2026.
//
import UIKit
import SnapKit

final class PetStoreViewController: UIViewController {
    
    var viewModel: PetStoreViewModelProtocol? {
        didSet {
            viewModel?.delegate = self
        }
    }
    
    var collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureContents()
        setConstraints()
    }
    
    private func configureContents() {
        configureView()
        configureCollectionView()
    }
    
    private func configureView() {
        view.backgroundColor = .myDark2
        navigationItem.title = "Pet Catalog"
    }
    
    private func configureCollectionView() {
        view.addSubview(collectionView)
        
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(PetCell.self, forCellWithReuseIdentifier: "Cell")
        collectionView.backgroundColor = .myDark2
    }
    
    private func setConstraints() {
        collectionView.snp.makeConstraints { make in
            make.top.bottom.left.right.equalTo(view.safeAreaLayoutGuide)
        }
    }
}

extension PetStoreViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 5
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath) as? PetCell else { return UICollectionViewCell()}
        
        if let petCell = viewModel?.cellForItemAt(index: indexPath) {
            cell.configureCell(with: petCell)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let vc = CatalogViewController()

        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        vc.pet = viewModel?.didSelectItemAt(indexPath)  

        present(vc, animated: true)
    }
}

extension PetStoreViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let padding: CGFloat = 32
        let cellWidth = (collectionView.frame.width - padding) / 2

        return CGSize(width: cellWidth, height: cellWidth * 1.5)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        
        return 16
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 16
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 16, left: 8, bottom: 16, right: 8)
    }
}

extension PetStoreViewController: PetStoreViewModelDelegate {
    func handleViewModelOutputs(_ output: PetStoreViewModelOutput) {
        switch output {

        }
    }
}
