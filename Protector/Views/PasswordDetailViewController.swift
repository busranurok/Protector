//
//  PasswordDetailViewController.swift
//  Protector
//
//  Created by BusranurOK on 14.10.2022.
//

import UIKit
import Toast

class PasswordDetailViewController: UIViewController {
    
    @IBOutlet weak var labelCategoryName: UILabel!
    @IBOutlet weak var labelSiteName: UILabel!
    @IBOutlet weak var labelMail: UILabel!
    @IBOutlet weak var labelPassword: UILabel!
    @IBOutlet weak var copyMail: UIButton!
    @IBOutlet weak var copyPassword: UIButton!
    var style = ToastStyle()
    
    // Diğer sayfadan veri almak için
    var information: Information?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationController?.navigationBar.tintColor = .gray
        
        if let information = information {
            
            labelCategoryName.text = information.categoryName
            labelSiteName.text = information.siteName
            labelMail.text = information.username
            labelPassword.text = information.password
            copyMail.setTitle("", for: .normal)
            copyPassword.setTitle("", for: .normal)
            
        }
        
    }
    
    
    @IBAction func copyMailButton(_ sender: Any) {
        
        UIPasteboard.general.string = labelMail.text
        
        ToastManager.shared.style = style
        self.view.makeToast("EMAIL_COPIED".localized())
        ToastManager.shared.isTapToDismissEnabled = true
        ToastManager.shared.isQueueEnabled = true
        
    }
    
    @IBAction func copyPasswordButton(_ sender: Any) {
        
        UIPasteboard.general.string = labelPassword.text
        
        ToastManager.shared.style = style
        self.view.makeToast("PASSWORD_COPIED".localized())
        ToastManager.shared.isTapToDismissEnabled = true
        ToastManager.shared.isQueueEnabled = true
        
    }
    
}
