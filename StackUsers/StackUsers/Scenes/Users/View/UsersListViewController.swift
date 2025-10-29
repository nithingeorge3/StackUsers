//
//  UsersListViewController.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit
import Combine

final class UsersListViewController: UIViewController {

    private let viewModel: UsersListViewModelType
    private var cancellables = Set<AnyCancellable>()

    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private let activityView = UIActivityIndicatorView(style: .large)
    private let messageView = MessageView()
    private lazy var refresh = UIRefreshControl()

    init(viewModel: UsersListViewModelType) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Stack Users" //ToDo: later read it from localisation through viewmodel
        view.backgroundColor = .white
        setupTable()
        setupMessageView()
        bind()
        Task { await viewModel.loadUsers() }
    }

    private func setupTable() {
        tableView.register(UserCell.self, forCellReuseIdentifier: UserCell.reuseID)
        tableView.dataSource = self
        tableView.delegate   = self
        tableView.backgroundColor = .clear
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.refreshControl = refresh
        tableView.accessibilityIdentifier = "usersList tableview"
        refresh.addTarget(self, action: #selector(refreshPulled), for: .valueChanged)

        activityView.translatesAutoresizingMaskIntoConstraints = false
        activityView.hidesWhenStopped = true

        view.addSubview(tableView)
        view.addSubview(activityView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            activityView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func setupMessageView() {
        messageView.translatesAutoresizingMaskIntoConstraints = false
        messageView.isHidden = false
        view.addSubview(messageView)
        NSLayoutConstraint.activate([
            messageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            messageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            messageView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        messageView.onButtonTap = { [weak self] in
            Task { await self?.viewModel.retry() }
        }
    }

    private func bind() {
        viewModel.statePublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] state in
                guard let self else { return }
                switch state {
                case .loading:
                    self.messageView.isHidden = true
                    self.activityView.startAnimating()
                case .loaded:
                    self.activityView.stopAnimating()
                    self.messageView.isHidden = true
                    self.tableView.reloadData()
                    if self.refresh.isRefreshing { self.refresh.endRefreshing() }
                case .empty(let message), .error(let message):
                    self.activityView.stopAnimating()
                    self.tableView.reloadData()
                    self.messageView.show(message: message, buttonTitle: "Try Again") // remove string ghard code. read it from localisationand viewmodel
                    self.messageView.isHidden = false
                    if self.refresh.isRefreshing { self.refresh.endRefreshing() }
                }
            }
            .store(in: &cancellables)
    }

    @objc private func refreshPulled() {
        Task { await viewModel.retry() }
    }
}

//tableview delegates
extension UsersListViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: UserCell.reuseID, for: indexPath) as! UserCell
        if let row = viewModel.row(at: indexPath.row) {
            cell.configure(with: row)
            cell.onFollowTapped = { [weak self] in
                guard let self,
                      let indexPath = self.tableView.indexPath(for: cell),
                      let row = self.viewModel.row(at: indexPath.row) else {
                    return
                }

                self.viewModel.didTapFollow(userID: row.id)

                DispatchQueue.main.async {
                    UIView.performWithoutAnimation {
                        self.tableView.reloadRows(at: [indexPath], with: .none)
                        self.tableView.layoutIfNeeded()
                    }
                }
            }
        }
        return cell
    }
}
