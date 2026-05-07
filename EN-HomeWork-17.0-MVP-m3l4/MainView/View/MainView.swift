//
//  ViewController.swift
//  EN-HomeWork-17.0-MVP-m3l4
//
//  Created by Dmitrii Dorogov on 27.10.2024.
//

import UIKit

protocol MainViewProtocol: AnyObject {
    var collectionView: UICollectionView { get set }
    // func updateCollectionView()
}

class MainView: UIViewController, MainViewProtocol, UICollectionViewDelegateFlowLayout {
    
    var presenter: MainViewPresenterProtocol!
    
    private lazy var searchTextField: UITextField = {
        $0.placeholder = "Type artist name"
        $0.borderStyle = .roundedRect
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.delegate = self
        return $0
    }(UITextField())
    
    lazy var searchAction = UIAction { [weak self] _ in
        guard let artistName = self?.searchTextField.text, !artistName.isEmpty else { return }
        self?.presenter.sendReq(with: artistName)
    }
    
    lazy var layout: UICollectionViewFlowLayout = {
        $0.scrollDirection = .vertical
        $0.itemSize = CGSize(width: view.frame.width / 2 - 33, height: 276)
        return $0
    }(UICollectionViewFlowLayout())
    
    lazy var collectionView: UICollectionView = {
        $0.dataSource = self
        $0.contentInset = UIEdgeInsets(top: 70, left: 20, bottom: 0, right: 20)
        $0.register(ArtistSearchResultItemCell.self, forCellWithReuseIdentifier: ArtistSearchResultItemCell.reuseId)
        $0.alwaysBounceVertical = true
        $0.backgroundColor = .white
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UICollectionView(frame: view.frame, collectionViewLayout: layout))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.presenter.sendReq(with: "Unknown Artist")
        setView()
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false // Позволяет передавать касания другим элементам, например, UICollectionView
        view.addGestureRecognizer(tapGesture)
    }
    
    //    func updateCollectionView() {
    //        collectionView.reloadData()
    //    }
    
    func setView() {
        view.addSubview(searchTextField)
        view.addSubview(collectionView)
        view.backgroundColor = .white
        
        NSLayoutConstraint.activate([
            // Констрейнты для поля поиска
            searchTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            searchTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            searchTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            searchTextField.heightAnchor.constraint(equalToConstant: 40),
            
            // Констрейнты для collectionView
            collectionView.topAnchor.constraint(equalTo: searchTextField.bottomAnchor, constant: 10),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
        ])
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true) // Скрывает клавиатуру
    }
}

extension MainView: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        presenter.albums.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ArtistSearchResultItemCell.reuseId, for: indexPath) as! ArtistSearchResultItemCell
        cell.delegate = self
        let item = presenter.albums[indexPath.item]
        cell.setCell(item: item)
        return cell
    }
}

extension MainView: ArtistSearchResultItemCellDelegate {
    func didTapImageButton(in cell: ArtistSearchResultItemCell, with image: UIImage?) {
        guard let indexPath = collectionView.indexPath(for: cell) else { return }
        
        // передаём данные об альбоме и обложку
        let selectedAlbum = presenter.albums[indexPath.item]
        
        if let secondView = Builder.createSecondView() as? SecondView {
            secondView.albumImage = image
            secondView.album = selectedAlbum
            
            // Выполняем переход на другой экран
            navigationController?.pushViewController(secondView, animated: true)
        }
    }
}

extension MainView: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        guard let artistName = searchTextField.text, !artistName.isEmpty else { return false }
        presenter.sendReq(with: artistName)
        textField.resignFirstResponder()
        return true
    }
}
