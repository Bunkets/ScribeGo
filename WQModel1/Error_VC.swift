//
//  Error_VC.swift
//  ScribeGo
//
//  Created by Tony Yang on 1/13/24.
//

import UIKit

class Error_VC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)

        let popupView = UIView()
        popupView.backgroundColor = .systemGray3
        popupView.layer.cornerRadius = 15
        popupView.clipsToBounds = true

        let changedLabel = UILabel()
        changedLabel.text = "Default game cannot be modified"
        changedLabel.font = UIFont.boldSystemFont(ofSize: 15)
        changedLabel.textAlignment = .center


        let popupButton = UIButton(type: .system)
        popupButton.setTitle("Done", for: .normal)
        popupButton.addTarget(self, action: #selector(closePopup), for: .touchUpInside)

        popupView.addSubview(changedLabel)

        popupView.addSubview(popupButton)

        view.addSubview(popupView)

        popupView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            popupView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            popupView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            popupView.widthAnchor.constraint(equalToConstant: 250),
            popupView.heightAnchor.constraint(equalToConstant: 100),
        ])

        changedLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            changedLabel.topAnchor.constraint(equalTo: popupView.topAnchor, constant: 20),
            changedLabel.centerXAnchor.constraint(equalTo: popupView.centerXAnchor),
        ])

        popupButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            popupButton.bottomAnchor.constraint(equalTo: popupView.bottomAnchor, constant: -20),
            popupButton.centerXAnchor.constraint(equalTo: popupView.centerXAnchor),
        ])
    }
   

    @IBAction func closePopup(_ sender: UIButton) {
        
        self.dismiss(animated: false, completion: nil)
    }
}


