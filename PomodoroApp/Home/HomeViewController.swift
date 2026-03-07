//
//  ViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.11.2025.
//


import SnapKit
import UIKit

class HomeViewController: UIViewController {

    let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .bold)
    
    private var tableView = UITableView()
//    var homeLabel = UILabel()
    var addPomdoro = UIButton()
    
    
    var viewModel: HomeViewModelProtocol? {
        didSet {
            viewModel?.delegate = self
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        configureRightBarButton()
        configureContents()
        setConstraints()
        viewModel?.loadData()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel?.loadData()
    }
}

extension HomeViewController {

    func configureContents() {
        configureView()
//        configureHomeLabel()
        configureTableView()
        configureAddButton()
    }
    
    func configureView() {
        view.backgroundColor = .myDark
        title = "Pet Pomodoro"
    }
    
    func configureTableView() {
        view.addSubview(tableView)

        tableView.delegate = self
        tableView.dataSource = self
        tableView.showsVerticalScrollIndicator = false
        tableView.separatorColor = .myDark
        tableView.backgroundColor = .myDark
        tableView.rowHeight = 72
        tableView.register(HomeCell.self, forCellReuseIdentifier: "HomeCell")
    }
    
    func configureRightBarButton() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "gearshape"),
            style: .plain,
            target: self,
            action: #selector(settingsAction))
    }
    
//    func configureHomeLabel() {
//        view.addSubview(homeLabel)
//        
//        homeLabel.text = "Transcribe It - Best Speech to Text Transcriber"
//        homeLabel.textColor = .gray
//        homeLabel.font = UIFont.systemFont(ofSize: 12)
//    }
    
    func configureAddButton() {
        view.addSubview(addPomdoro)
        
        addPomdoro.setImage(UIImage(systemName: "plus", withConfiguration: config), for: .normal)
        addPomdoro.tintColor = .myBlue
        addPomdoro.backgroundColor = .myLightDark
        addPomdoro.layer.cornerRadius = 25
        addPomdoro.layer.shadowColor = UIColor.black.cgColor
        addPomdoro.layer.shadowOpacity = 0.6
        addPomdoro.layer.shadowOffset = CGSize(width: 2, height: 2)
        addPomdoro.layer.shadowRadius = 4
        addPomdoro.contentMode = .center
        addPomdoro.addTarget(self, action: #selector(moveToCreatePmd), for: .touchUpInside)
    }

    func setConstraints() {

//        homeLabel.snp.makeConstraints { make in
//            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-2)
//            make.centerX.equalTo(view)
//        }
//        
//        addPomdoro.snp.makeConstraints { make in
//            make.right.equalTo(view.safeAreaLayoutGuide).offset(-12)
//            make.bottom.equalTo(homeLabel.snp.top).offset(-12)
//            make.width.height.equalTo(50)
//        }
        
        addPomdoro.snp.makeConstraints { make in
            make.right.equalTo(view.safeAreaLayoutGuide).offset(-12)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
            make.width.height.equalTo(50)
        }
        
        tableView.snp.makeConstraints { make in
            make.top.left.right.equalTo(view)
            make.bottom.equalTo(addPomdoro.snp.top).offset(-2)
        }
    }
}

extension HomeViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        guard let cellCount = viewModel?.numberOfItemsInSection(section: section) else { return 0 }
        return cellCount
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "HomeCell") as? HomeCell else { return UITableViewCell() }
        if let pomodoroCell = viewModel?.cellForItemAt(indexPath: indexPath) {
            cell.configureCell(with: pomodoroCell)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let viewModel = viewModel else { return }
        viewModel.didSelectItemAt(indexPath: indexPath)
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
    
        let configuration = UISwipeActionsConfiguration(
            actions: [
                deleteAction(indexPath: indexPath),
                editAction(indexPath: indexPath)
            ]
        )
        configuration.performsFirstActionWithFullSwipe = false
            
        return configuration
    }
    
    func editAction(indexPath: IndexPath) -> UIContextualAction {
        let editAction = UIContextualAction(style: .normal, title: "Edit") { [weak self] action, view, completionHandler in
            guard let self else { return }
            viewModel?.editItemAt(indexPath: indexPath)
            completionHandler(true)
        }
        editAction.backgroundColor = .myBlue
        editAction.image = UIImage(systemName: "pencil")
        
        return editAction
    }
    
    func deleteAction(indexPath: IndexPath) -> UIContextualAction {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] action, view, completionHandler in
            guard let self = self else { return }
            self.viewModel?.deleteItem(index: indexPath)
            completionHandler(true)
        }
        deleteAction.backgroundColor = .systemRed
        deleteAction.image = UIImage(systemName: "trash")
        
        return deleteAction
    }
}

extension HomeViewController {
    
    @objc
    private func contextDidSave(_ notification: Notification) {
        viewModel?.loadData()
    }
    
    @objc
    private func moveToCreatePmd() {
        viewModel?.moveToCreatePmd()
    }
    
    @objc
    private func settingsAction() {
        viewModel?.settingsAction()
    }
}

extension HomeViewController: HomeViewModelDelegate {
    func handleViewModelOutput(_ output: HomeViewModelOutput) {
        DispatchQueue.main.async { [weak self] in
            switch output {
            case .fetchRecordClasses:
                self?.tableView.reloadData()
            }
        }
    }
    
    func navigate(to route: HomeViewRoute) {
        guard let viewModel else { return }
        switch route {
        case .pomodoro(let pomodoro):
            let vc = PomodoroBuilder.make(pomodoro: pomodoro, context: viewModel.context)
            show(vc, sender: nil)
        case .createPmd(let pomodoro, let isEditing):
            let vc = CreatePmdBuilder.make(pomodoro: pomodoro, editMode: isEditing, context: viewModel.context)
            show(vc, sender: nil)
        case .settings:
            let vc = SettingsBuilder.make()
            show(vc, sender: nil)
        }
    }
}
