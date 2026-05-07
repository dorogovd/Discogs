//
//  ProfileView.swift
//  EN-HomeWork-17.0-MVP-m3l4
//
//  Created by Dmitrii Dorogov on 03.11.2024.
//

import UIKit

protocol SecondViewProtocol: AnyObject {
}

class SecondView: UIViewController, SecondViewProtocol {
    
    var presenter: SecondViewPresenterProtocol!
    var albumImage: UIImage?
    var album: Result?
    
    lazy var tableView = UITableView(frame: .zero, style: .plain)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        loadData()
        
        tableView.reloadData()
    }
    
    func setupTableView() {
        
        // Настройка TableView
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        //tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        
        // Header с изображением альбома
        let headerImageView = UIImageView(image: albumImage)
        headerImageView.contentMode = .scaleAspectFill
        headerImageView.clipsToBounds = true
        headerImageView.frame = CGRect(x: 0, y: 0, width: view.frame.width, height: 400)
        
        tableView.tableHeaderView = headerImageView
        
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
    
    func loadData() {
        guard let album = album else { return }
        presenter.loadAlbumDetails(for: album) // загружаем данные из презентера
    }
}

extension SecondView: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        presenter?.albumDetails.count ?? 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let detail = presenter.albumDetails[indexPath.row]
        cell.textLabel?.text = "\(detail.title): \(detail.value)"
        cell.textLabel?.numberOfLines = 0
        return cell
    }
}

//extension SecondView: UITableViewDelegate { }
