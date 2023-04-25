//
//  String+Extension.swift
//  Protector
//
//  Created by BusranurOK on 25.04.2023.
//

import UIKit

extension String {
    
    func localized() -> String {
        
        return NSLocalizedString(
            self,
            tableName: "Localizable",
            bundle: .main,
            value: self,
            comment: self)
        
    }
    
}

