//
//  SearchResultCell.swift
//  EN-HomeWork-17.0-MVP-m3l4
//
//  Created by Dmitrii Dorogov on 19.11.2024.
//

import UIKit

protocol ArtistSearchResultItemCellDelegate: AnyObject {
    func didTapImageButton(in cell: ArtistSearchResultItemCell, with image: UIImage?)
}

class ArtistSearchResultItemCell: UICollectionViewCell {
    
    static let reuseId = "ArtistSearchResultItemCell"
    
    weak var delegate: ArtistSearchResultItemCellDelegate?
    
    private lazy var imageButton: UIButton = {
        
        $0.configuration = UIButton.Configuration.plain()
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.clipsToBounds = true
        $0.layer.cornerRadius = 10
        $0.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        $0.backgroundColor = .clear
        
       // $0.imageView?.contentMode = .bottom
      //  $0.contentMode = .bottom
        
        return $0
    }(UIButton(primaryAction: action))
    
    lazy var action = UIAction { [weak self] _ in
        guard let self = self else { return }
        self.delegate?.didTapImageButton(in: self, with: self.imageButton.image(for: .normal))
    }
    
    private lazy var cellHeader = createLabel(font: .boldSystemFont(ofSize: 16), color: .black)
    private lazy var cellDescription = createLabel(font: .systemFont(ofSize: 14), color: .systemGray2)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.backgroundColor = .systemGray6
        contentView.layer.cornerRadius = 10
    
        contentView.addSubview(cellHeader)
        contentView.addSubview(cellDescription)
        contentView.addSubview(imageButton)
        
        setConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setConstraints(){
        NSLayoutConstraint.activate([
            imageButton.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageButton.heightAnchor.constraint(equalToConstant: 182),
            
            cellHeader.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            cellHeader.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            cellHeader.topAnchor.constraint(equalTo: imageButton.bottomAnchor, constant: 10),
            
            cellDescription.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            cellDescription.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            cellDescription.topAnchor.constraint(equalTo: cellHeader.bottomAnchor, constant: 5),
        ])
    }
    
    func setCell(item: Result) {
        let components = item.title?.split(separator: "-").map { String($0).trimmingCharacters(in: .whitespaces) }
        // Название артиста (первое слово до тире)
        cellHeader.text = components?.first ?? "Unknown Artist"
        // Название альбома (второе слово после тире)
        if components?.count ?? 0 > 1 {
            cellDescription.text = components?.dropFirst().joined(separator: " - ")
        } else {
            cellDescription.text = "Unknown Album"
        }
        // Если есть изображение, загружаем его
        if let url = URL(string: item.coverImage ?? "placeholder") {
            imageButton.loadImage(from: url)
        }
    }
    
    private func createLabel(font: UIFont, color: UIColor, frame: CGRect = .zero) -> UILabel {
        {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.numberOfLines = 0
            $0.font = font
            $0.textColor = color
            return $0
        }(UILabel())
    }
}

extension UIButton {
    func loadImage(from url: URL) {
        // Используем URLSession для загрузки изображения асинхронно
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            guard let self = self, error == nil, let data = data, let image = UIImage(data: data) else { return }
            DispatchQueue.main.async {
                self.setImage(image, for: .normal)
                self.imageView?.contentMode = .scaleAspectFill
            }
        }
        task.resume()
    }
}
