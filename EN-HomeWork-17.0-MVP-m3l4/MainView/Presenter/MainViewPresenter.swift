//
//  MainViewPresenter.swift
//  EN-HomeWork-17.0-MVP-m3l4
//
//  Created by Dmitrii Dorogov on 27.10.2024.
//

import UIKit

protocol MainViewPresenterProtocol: AnyObject {
    var albums: [Result] { get }
    func sendReq(with artistName: String)
}

class MainViewPresenter: MainViewPresenterProtocol {
    
    var albums: [Result] = []
    
    weak var view: MainViewProtocol?
    
    private let manager = NetworkManager()
    
    init(view: MainViewProtocol?) {
        self.view = view
    }
    
    func sendReq(with artistName: String) { // поиск релизов по артисту с api discogs.com
        manager.getMasterReleases(artistName: artistName) { result in
            self.albums = result
            self.view?.collectionView.reloadData()
        }
        //view?.updateCollectionView()
    }
}
