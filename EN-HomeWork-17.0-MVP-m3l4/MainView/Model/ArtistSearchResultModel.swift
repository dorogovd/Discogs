//
//  MainModel.swift
//  EN-HomeWork-17.0-MVP-m3l4
//
//  Created by Dmitrii Dorogov on 18.11.2024.
//

import UIKit

struct Response: Codable {
    let results: [Result]
}

struct Result: Codable {
    let id: Int
    let title: String?
    let coverImage: String?
    let year: String?
    let genre: [String]?
    let style: [String]?
    let label: [String]?
    let country: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case coverImage = "cover_image"
        case genre, style, label, country, year
    }
}
