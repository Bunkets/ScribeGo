//
//  Help_VC.swift
//  ScribeGo
//
//  Created by Tony Yang on 2/24/24.
//

import UIKit
import SwiftUI

class Help_VC: UIViewController {
    var help_text = UITextView()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set the frame for the text view
        help_text.frame = CGRect(x: 0, y: 0, width: view.frame.width, height: view.frame.height)
        help_text.font = UIFont.systemFont(ofSize: 15)
        // Set the text to display
        help_text.text = "Welcome to ScribeGo!\n\nIn a simplified version, this app allows users to view professional Go matches (or have users upload their desired matches). Once users finish viewing the match, they are prompted to play the match out from memory, testing how much they can remember. Users are then provided a score of accuracy once finished. \n\nHow to Use: \n\nOn the home screen, the “Library” button allows users to see a list of professional games, including the games users have uploaded (if any). \n\nOnce a game is clicked and selected, users will be prompted whether they want to play out 50 moves, 100 moves, or all moves. After users select “Start”, they can view the match from beginning to end using the arrow buttons. \n\nOnce the users select “Ready”, they are then prompted a blank Go board, testing how much they can remember. Playing the correct move will increase their accuracy while playing the wrong move will decrease their accuracy. If users are stuck, they can click “Show Move” for help."
        
        // Add the text view to the view hierarchy
        self.view.addSubview(help_text)
        let backButtonImage = UIImage(systemName: "chevron.left")
        let backButton = UIBarButtonItem(image: backButtonImage, style: .plain, target: self, action: #selector(backButtonTapped))
        navigationItem.leftBarButtonItem = backButton
        UINavigationBar.appearance().barTintColor = UIColor(red: 240.0, green: 240, blue: 240, alpha: 1.0) // Replace with your desired color
        UINavigationBar.appearance().titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.black]
    }
    
    @IBAction func backButtonTapped(_ sender: UIButton) {
       
        dismiss(animated: false, completion: nil)
    }
    
}
