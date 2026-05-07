//
//  NetworkManager.swift
//  EN-HomeWork-17.0-MVP-m3l4
//
//  Created by Dmitrii Dorogov on 03.11.2024.
//

import Foundation

class NetworkManager {
    
    func getMasterReleases(artistName: String, completion: @escaping ([Result]) -> Void) {
        
        var urlComponent = URLComponents()
        urlComponent.scheme = "https"
        urlComponent.host = "api.discogs.com"
        urlComponent.path = "/database/search"
        
        urlComponent.queryItems = [
            URLQueryItem(name: "q", value: artistName),
            URLQueryItem(name: "type", value: "master"),
            URLQueryItem(name: "token", value: "IZKLqAJAfvzBAJzuepXBtowlUQYXzvWosZflTsEN")
        ]
        
        guard let url = urlComponent.url else { return }
        
        let urlRequest = URLRequest(url: url)

        URLSession.shared.dataTask(with: urlRequest) { data, response, error in
            guard error == nil else {
                print(error!.localizedDescription)
                return
            }
            guard let data else { return }
            
            do {
                let result = try JSONDecoder().decode(Response.self, from: data)
                DispatchQueue.main.async {
                    completion(result.results)
                }
            } catch {
                print(error.localizedDescription)
            }
        }.resume()
    }
}

