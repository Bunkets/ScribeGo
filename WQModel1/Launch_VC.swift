//
//  Launch_VC.swift
//  WQModel1
//
//  Created by Tony Yang on 12/27/23.
//

import Foundation
import UIKit

class Launch_VC : UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setup()
    }
    
  
    
    func setup() {
        let bt = UIButton()
        let name = UIButton()
        bt.frame = CGRect(x: view.frame.width / 3, y: view.frame.height - (view.frame.width / 6) - view.frame.width / 12, width: view.frame.width / 6, height: view.frame.width / 6)
        let backgroundImage = UIImage(named: "appLogo")
        bt.setBackgroundImage(backgroundImage, for: .normal)
        bt.layer.cornerRadius = 10
        bt.clipsToBounds = true
        
        name.setTitle("ScribeGo", for: .normal)
        //name.titleLabel?.font = UIFont.systemFont(ofSize: 18)
        
        name.frame = CGRect(x: (view.frame.width / 2) + 10, y: view.frame.height - (view.frame.width / 6) - view.frame.width / 12, width: view.frame.width / 5, height: view.frame.width / 6)
        
        if (view.frame.width <= 450) {
            name.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        }
        else {
            bt.layer.cornerRadius = 14
            name.titleLabel?.font = UIFont.boldSystemFont(ofSize: 30)
        }
        
        view.addSubview(bt)
        view.addSubview(name)
      
        
    }
}
