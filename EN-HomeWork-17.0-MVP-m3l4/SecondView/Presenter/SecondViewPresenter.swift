//
//  ProfileViewPresenter.swift
//  EN-HomeWork-17.0-MVP-m3l4
//
//  Created by Dmitrii Dorogov on 03.11.2024.
//

import Foundation

protocol SecondViewPresenterProtocol: AnyObject {
    var albumDetails: [AlbumDetails] { get }
    func loadAlbumDetails(for album: Result)
}

class SecondViewPresenter: SecondViewPresenterProtocol {
    
    weak var view: SecondViewProtocol?
    
    var albumDetails: [AlbumDetails] = []
    
    init(view: SecondViewProtocol?) {
        self.view = view
    }
    
    func loadAlbumDetails(for album: Result) {
        let details = [
            ("Year", album.year),
            ("Genre", album.genre?.joined(separator: ", ")),
            ("Style", album.style?.joined(separator: ", ")),
            ("Label", album.label?.joined(separator:", ")),
            ("Country", album.country)
        ]
        albumDetails = details.compactMap({ title, value in
            guard let value = value, !value.isEmpty else { return nil }
            return AlbumDetails(title: title, value: value)
        })
    }
}
