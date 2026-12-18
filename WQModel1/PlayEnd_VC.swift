//
//  PlayEnd_VC.swift
//  WQModel1
//
//  Created by Tony Yang on 12/31/23.
//

import UIKit

class PlayEnd_VC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)

        let popupView = UIView()
        popupView.backgroundColor = .systemGray3
        popupView.layer.cornerRadius = 15
        popupView.clipsToBounds = true

        let congratulationsLabel = UILabel()
        congratulationsLabel.text = "Congratulations!"
        congratulationsLabel.font = UIFont.boldSystemFont(ofSize: 20)
        congratulationsLabel.textAlignment = .center

        let movesLabel = UILabel()
        movesLabel.text = "Moves: " + String(goal)
        movesLabel.font = UIFont.boldSystemFont(ofSize: 15)
        movesLabel.textAlignment = .center

        let accuracyLabel = UILabel()
        accuracyLabel.text = "Accuracy: " + String(accuracy) + "%"
        accuracyLabel.font = UIFont.boldSystemFont(ofSize: 15)
        accuracyLabel.textAlignment = .center

        let popupButton = UIButton(type: .system)
        popupButton.setTitle("Home", for: .normal)
        popupButton.addTarget(self, action: #selector(closePopup), for: .touchUpInside)

        let dismissButton = UIButton(type: .system)
        dismissButton.setTitle("Dismiss", for: .normal)
        dismissButton.addTarget(self, action: #selector(dismissPopup), for: .touchUpInside)

        popupView.addSubview(congratulationsLabel)
        popupView.addSubview(movesLabel)
        popupView.addSubview(accuracyLabel)
        popupView.addSubview(popupButton)
        popupView.addSubview(dismissButton)

        view.addSubview(popupView)

        popupView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            popupView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            popupView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            popupView.widthAnchor.constraint(equalToConstant: 200),
            popupView.heightAnchor.constraint(equalToConstant: 220),
        ])

        congratulationsLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            congratulationsLabel.topAnchor.constraint(equalTo: popupView.topAnchor, constant: 20),
            congratulationsLabel.centerXAnchor.constraint(equalTo: popupView.centerXAnchor),
        ])

        movesLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            movesLabel.topAnchor.constraint(equalTo: congratulationsLabel.bottomAnchor, constant: 10),
            movesLabel.centerXAnchor.constraint(equalTo: popupView.centerXAnchor),
        ])

        accuracyLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            accuracyLabel.topAnchor.constraint(equalTo: movesLabel.bottomAnchor, constant: 10),
            accuracyLabel.centerXAnchor.constraint(equalTo: popupView.centerXAnchor),
        ])

        popupButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            popupButton.bottomAnchor.constraint(equalTo: popupView.bottomAnchor, constant: -50),
            popupButton.centerXAnchor.constraint(equalTo: popupView.centerXAnchor),
        ])

        dismissButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            dismissButton.bottomAnchor.constraint(equalTo: popupView.bottomAnchor, constant: -20),
            dismissButton.centerXAnchor.constraint(equalTo: popupView.centerXAnchor),
        ])
    }

    @objc func closePopup() {
        let vc = Start_VC()
        let nav = UINavigationController(rootViewController: vc)
        nav.modalPresentationStyle = .fullScreen
        nav.modalTransitionStyle = .crossDissolve

        self.present(nav, animated: false)
    }

    @objc func dismissPopup() {
        self.dismiss(animated: true, completion: nil)
    }
}
