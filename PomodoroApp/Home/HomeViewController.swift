//
//  ViewController.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.11.2025.
//


import SnapKit
import UIKit
import RevenueCat

class HomeViewController: UIViewController {
    
    static let layout: UICollectionViewFlowLayout = {
        let l = UICollectionViewFlowLayout()
        l.scrollDirection = .horizontal
        l.minimumLineSpacing = 12
        return l
    }()

    let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .bold)
    
    private var tableView = UITableView()
    var addPomodoro = UIButton()
    private let tasksView = AutoScrollingCollectionView()
    private var taskLabel = UILabel()
    private var pomodoroLabel = UILabel()
    
    var viewModel: HomeViewModelProtocol? {
        didSet {
            viewModel?.delegate = self
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        configureRightBarButton()
        configureLeftBarButton()
        configureContents()
        setConstraints()
        viewModel?.loadData()
        NotificationManager.requestAuthorization()

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(subscriptionStatusChanged),
            name: .subscriptionStatusChanged,
            object: nil
        )
    }
    
    @objc private func subscriptionStatusChanged() {
        DispatchQueue.main.async { [weak self] in
            self?.viewModel?.loadData()    
            self?.tableView.reloadData()
            let todayItems = self?.viewModel?.todaysTasks() ?? []
            self?.tasksView.setItems(todayItems)
        }
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        DispatchQueue.main.async { [weak self] in
            self?.viewModel?.loadData()
        }
    }
}

extension HomeViewController {

    func configureContents() {
        configureView()
        configurePomodoroLabel()
        configureTableView()
        configureAddButton()
        configureTaskLabel()
        configureTodaysTasks()
    }
    
    private func configureTaskLabel() {
        view.addSubview(taskLabel)
        
        taskLabel.text = "Today's Tasks"
        taskLabel.textColor = .white
        taskLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        taskLabel.textAlignment = .left
    }
    private func configureTodaysTasks() {
        view.addSubview(tasksView)
        
        tasksView.delegate = self
    }
    
    static func flowLayout() -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12
        return layout
    }
    
    func configureView() {
        view.backgroundColor = .myDark2
        title = "Pet Pomodoro"
    }
    
    private func configurePomodoroLabel() {
        view.addSubview(pomodoroLabel)
        
        pomodoroLabel.text = "Pomodoros"
        pomodoroLabel.textColor = .white
        pomodoroLabel.textAlignment = .left
        pomodoroLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
    }
    func configureTableView() {
        view.addSubview(tableView)

        tableView.delegate = self
        tableView.dataSource = self
        tableView.showsVerticalScrollIndicator = false
        tableView.separatorColor = .myDark2
        tableView.backgroundColor = .myDark2
        tableView.rowHeight = 72
        tableView.register(HomeCell.self, forCellReuseIdentifier: "HomeCell")
    }
    
    func configureRightBarButton() {

        let button = UIButton(type: .system)
        button.backgroundColor = .myBlue
        button.setTitle("Plus", for: .normal)
        button.setTitleColor(.white, for: .normal)
        
        var config = UIButton.Configuration.filled()
        config.cornerStyle = .capsule
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = UIFont.systemFont(
                ofSize: incoming.font?.pointSize ?? UIFont.labelFontSize,
                weight: .bold
            )
            return outgoing
        }
        
        button.configuration = config
        button.addTarget(self,action: #selector(premiumAction),for: .touchUpInside)
        let barButtonItem = UIBarButtonItem(customView: button)
            
        navigationItem.rightBarButtonItem = barButtonItem
    }
    
    private func configureLeftBarButton() {
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "info.circle"),
            style: .plain,
            target: self,
            action: #selector(infoAction))
    }
    
    func configureAddButton() {
        view.addSubview(addPomodoro)
        
        addPomodoro.setImage(UIImage(systemName: "plus", withConfiguration: config), for: .normal)
//        addPomodoro.tintColor = .myBlue
//        addPomodoro.backgroundColor = .myLightDark3
//        addPomodoro.layer.cornerRadius = 25
//        addPomodoro.layer.shadowColor = UIColor.black.cgColor
//        addPomodoro.layer.shadowOpacity = 0.6
//        addPomodoro.layer.shadowOffset = CGSize(width: 2, height: 2)
//        addPomodoro.layer.shadowRadius = 4
//        addPomodoro.contentMode = .center
        addPomodoro.addTarget(self, action: #selector(moveToCreatePmd), for: .touchUpInside)
        addPomodoro.layer.zPosition = 10
        
        var config = UIButton.Configuration.prominentGlass()
        
        config.baseBackgroundColor = .myLightDark3.withAlphaComponent(0.7)
        config.baseForegroundColor = .myBlue

        addPomodoro.configuration = config
    }

    func setConstraints() {
        
        taskLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(8)
            make.left.equalTo(view).offset(16)
            make.height.equalTo(20)
        }
        
        tasksView.snp.makeConstraints { make in
            make.top.equalTo(taskLabel.snp.bottom).offset(8)
            make.left.right.equalToSuperview()
            make.height.equalTo(view.safeAreaLayoutGuide.snp.height).multipliedBy(0.25)
        }
        
        pomodoroLabel.snp.makeConstraints { make in
            make.top.equalTo(tasksView.snp.bottom).offset(8)
            make.left.height.equalTo(taskLabel)
        }
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(pomodoroLabel.snp.bottom).offset(8)
            make.left.right.equalTo(view)
            make.bottom.equalTo(addPomodoro.snp.top).offset(-2)
        }
        
        addPomodoro.snp.makeConstraints { make in
            make.right.equalTo(view.safeAreaLayoutGuide).offset(-12)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-12)
            make.width.height.equalTo(50)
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

        if let pomodoroCell = viewModel?.cellForItemAt(indexPath: indexPath),
            let viewModel {
            cell.configureCell(with: pomodoroCell, index: indexPath.item, isPremium: SubscriptionManager.shared.isPremium)
//            cell.configureCell(with: pomodoroCell, index: indexPath.item, isPremium: true)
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
    private func premiumAction() {
        viewModel?.premiumAction()
    }
    
    @objc
    private func infoAction() {
        let popup = PopupViewController()
        popup.modalPresentationStyle = .overFullScreen
        popup.modalTransitionStyle = .crossDissolve
            
        present(popup, animated: true)
    }
}

extension HomeViewController: HomeViewModelDelegate {
    func handleViewModelOutput(_ output: HomeViewModelOutput) {
        DispatchQueue.main.async { [weak self] in
            switch output {
            case .fetchRecordClasses:
                self?.tableView.reloadData()
                let todayItems = self?.viewModel?.todaysTasks() ?? []
                self?.tasksView.setItems(todayItems)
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
        case .paywall:
            let vc = PaywallBuilder.make()
            present(vc, animated: true)
        }
    }
}

extension HomeViewController: AutoScrollingCollectionViewDelegate {
    func didSelectItem(at index: Int, presentation: TaskCardPresentation) {
        if let pomodoro = viewModel?.pomodoroList.first(where: { $0.objectID == presentation.id }) {
            viewModel?.didSelectItemAt(indexPath: IndexPath(item: viewModel?.pomodoroList.firstIndex(of: pomodoro) ?? 0, section: 0))
        }
    }
}
