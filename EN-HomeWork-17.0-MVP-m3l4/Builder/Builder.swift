//
//  Builder.swift
//  EN-HomeWork-17.0-MVP-m3l4
//
//  Created by Dmitrii Dorogov on 27.10.2024.
//

import Foundation
import UIKit

class Builder {
    
    static func createMainView() -> UIViewController {
        let view = MainView()
        let presenter = MainViewPresenter(view: view)
        view.presenter = presenter
        
        return view
    }
    
    static func createSecondView() -> UIViewController {
        let view = SecondView()
        let presenter = SecondViewPresenter(view: view)
        view.presenter = presenter
        
        return view
    }
}
