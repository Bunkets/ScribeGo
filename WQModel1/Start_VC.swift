//
//  ViewController.swift
//  WQModel1
//
//  Created by Tony Yang on 10/21/23.
//

import UIKit
import SwiftUI

var game_record_data : String = ""

var uploaded_data : [String] = [String]()

var uploaded_names : [String] = [String]()

var frameWidth : Int = 0


class CircularProgressView: UIView {
    var progress: Double = 0.0 {
        didSet {
            setNeedsDisplay()
        }
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        backgroundColor = .clear
    }
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        
        guard let context = UIGraphicsGetCurrentContext() else { return }
        
        var lineWidth: CGFloat = 17.0
        if (frameWidth >= 450) {
            lineWidth = 27.0
        }
        let radius = min(rect.width, rect.height) / 2 - lineWidth / 2
        let center = CGPoint(x: rect.midX, y: rect.midY)
        
        
        let backgroundPath = UIBezierPath(arcCenter: center, radius: radius, startAngle: 0, endAngle: 2 * .pi, clockwise: true)
        context.addPath(backgroundPath.cgPath)
        context.setStrokeColor(UIColor(displayP3Red: 17/255, green: 123/255, blue: 202/255, alpha: 0.5).cgColor)
        context.setLineWidth(lineWidth)
        context.setLineCap(.round)
        context.strokePath()
        
       
        let progressPath = UIBezierPath(arcCenter: center, radius: radius, startAngle: CGFloat(-Double.pi / 2), endAngle: CGFloat(2 * Double.pi * progress - Double.pi / 2), clockwise: true)
        context.addPath(progressPath.cgPath)
        context.setStrokeColor(UIColor(displayP3Red: 17/255, green: 123/255, blue: 202/255, alpha: 1).cgColor)
        context.setLineWidth(lineWidth)
        context.setLineCap(.round)
        context.strokePath()
        if (frameWidth <= 450) {
            let text = NSString(format: "%.0f%%", progress * 100)
                let attributes: [NSAttributedString.Key: Any] = [
                    .font: UIFont.boldSystemFont(ofSize: 16),
                    .foregroundColor: UIColor.white
                ]
                let textSize = text.size(withAttributes: attributes)
                let textRect = CGRect(x: center.x - textSize.width / 2, y: center.y - textSize.height / 2, width: textSize.width, height: textSize.height)
                text.draw(in: textRect, withAttributes: attributes)
        }
        else {
            let text = NSString(format: "%.0f%%", progress * 100)
                let attributes: [NSAttributedString.Key: Any] = [
                    .font: UIFont.boldSystemFont(ofSize: 24),
                    .foregroundColor: UIColor.white
                ]
                let textSize = text.size(withAttributes: attributes)
                let textRect = CGRect(x: center.x - textSize.width / 2, y: center.y - textSize.height / 2, width: textSize.width, height: textSize.height)
                text.draw(in: textRect, withAttributes: attributes)
        }
        
    }
}

class Start_VC: UIViewController, UIDocumentPickerDelegate {
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = UIColor(displayP3Red: 22/255, green: 22/255, blue: 22/255, alpha: 1)
        //view.backgroundColor = .black
        frameWidth = Int(view.frame.width)
        setup_UI()
        
    }
    
    

    
    let display_box : UITextView = {
        let tx = UITextView()
        tx.isUserInteractionEnabled = true
        return tx
    }()
    
    func setup_UI() {
        
        let libraryButton = UIButton()
        //let backgroundImage = UIImage(named: "library_img")
        //libraryButton.setBackgroundImage(backgroundImage, for: .normal)
        libraryButton.backgroundColor = UIColor(displayP3Red: 30/255, green: 50/255, blue: 89/255, alpha: 0.8)
        if (view.frame.width <= 450) {
            libraryButton.frame = CGRect(x: 25, y: view.frame.height / 6, width: view.frame.width - 50, height: view.frame.height / 5)
            libraryButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 25)
        }
        else {
            libraryButton.frame = CGRect(x: 100, y: view.frame.height / 6, width: view.frame.width - 200, height: view.frame.height / 5)
            libraryButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 35)
        }
        
        libraryButton.setTitle("Library", for: .normal)
        libraryButton.addTarget(self, action: #selector(handle_library(sender: )), for: .touchUpInside)
        //libraryButton.titleLabel?.font = .setCustom(fontStyle: .title2, fontWeight: .bold)
 
        libraryButton.layer.cornerRadius = 15
        libraryButton.layer.masksToBounds = true
        view.addSubview(libraryButton)
        
        let importButton = UIButton()
        let backgroundImage2 = UIImage(named: "import_img")
        importButton.setBackgroundImage(backgroundImage2, for: .normal)
        
        //importButton.backgroundColor = UIColor(displayP3Red: 38/255, green: 38/255, blue: 38/255, alpha: 0.8)
        if (view.frame.width <= 450) {
            importButton.frame = CGRect(x: view.frame.width / 2, y: (4 * view.frame.height) / 9, width: (view.frame.width - 50) / 2, height: view.frame.height / 3)
            importButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 25)
        }
        else {
            importButton.frame = CGRect(x: view.frame.width / 2, y: (4 * view.frame.height) / 9 - 50, width: (view.frame.width - 50) / 2, height: view.frame.height / 3 + 200)
            importButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 35)
        }
        
        importButton.titleLabel?.numberOfLines = 0 // Allow multiple lines
        importButton.titleLabel?.lineBreakMode = .byWordWrapping
        importButton.titleLabel?.textAlignment = .center
        importButton.setTitle("\nUpload", for: .normal)
        importButton.addTarget(self, action: #selector(handle_import(sender: )), for: .touchUpInside)
        //importButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        
        importButton.layer.cornerRadius = 15
        importButton.layer.masksToBounds = true

        view.addSubview(importButton)
        
        
        let topScore = UIButton()
        topScore.backgroundColor = UIColor(displayP3Red: 38/255, green: 38/255, blue: 38/255, alpha: 0.8)
        if (view.frame.width <= 450) {
            topScore.frame = CGRect(x: 25, y: view.frame.height / 2, width: (view.frame.width / 2) - 50, height: 180)
        }
        else {
            topScore.frame = CGRect(x: 25, y: view.frame.height / 2, width: (view.frame.width / 2) - 50, height: 400)
        }
        
        topScore.layer.cornerRadius = 10

        topScore.titleLabel?.numberOfLines = 0 // Allow multiple lines
        topScore.titleLabel?.textAlignment = .center // Align text in the center
        topScore.contentVerticalAlignment = .top // Align content to the top
        view.addSubview(topScore)
        var circularProgressView = CircularProgressView(frame: CGRect(x: 25 + ((view.frame.width / 2) - 150) / 2, y: (view.frame.height / 2) + 60, width: 100, height: 100))
        if (view.frame.width >= 450) {
            circularProgressView = CircularProgressView(frame: CGRect(x: 25 + ((view.frame.width / 2) - 250) / 2, y: (view.frame.height / 2) + 150, width: 200, height: 200))
        }
       
        circularProgressView.progress = 0.5
        //print(String((UserDefaults.standard.integer(forKey: "topScore"))))
        //circularProgressView.progress = 0.5 // Set progress to 50%
        view.addSubview(circularProgressView)
        if (UserDefaults.standard.integer(forKey: "topScore") == 0) {
            topScore.titleLabel?.numberOfLines = 0 // Allow multiple lines
            topScore.titleLabel?.lineBreakMode = .byWordWrapping
            topScore.setTitle("\nRecent Score", for: .normal)
            //topScore.titleLabel!.font = UIFont.boldSystemFont(ofSize: 17)
            if (view.frame.width <= 450) {
                topScore.titleLabel!.font = UIFont.boldSystemFont(ofSize: 20)
            }
            else {
                topScore.titleLabel!.font = UIFont.boldSystemFont(ofSize: 30)
            }
            topScore.titleLabel?.textAlignment = .center
        }
        else {
            topScore.titleLabel?.numberOfLines = 0 // Allow multiple lines
            topScore.titleLabel?.lineBreakMode = .byWordWrapping // Wrap words to next line
            topScore.setTitle("\nRecent Score", for: .normal)
            var per : Double = Double((UserDefaults.standard.integer(forKey: "topScore"))) / 100
            circularProgressView.progress = per

            topScore.titleLabel?.textAlignment = .center
            if (view.frame.width <= 450) {
                topScore.titleLabel!.font = UIFont.boldSystemFont(ofSize: 17)
            }
            else {
                topScore.titleLabel!.font = UIFont.boldSystemFont(ofSize: 30)
            }
            
            //topScore.titleLabel!.font = UIFont.boldSystemFont(ofSize: 20)
        }
        
        let helpButton = UIButton()
        //let backgroundImage = UIImage(named: "library_img")
        //libraryButton.setBackgroundImage(backgroundImage, for: .normal)
        helpButton.backgroundColor = UIColor(displayP3Red: 30/255, green: 50/255, blue: 89/255, alpha: 0.8)
        if (view.frame.width <= 450) {
            helpButton.frame = CGRect(x: view.frame.width / 3, y: view.frame.height - 70, width: view.frame.width / 3, height: 30)
            helpButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 17)
            
        }
        else {
            helpButton.frame = CGRect(x: view.frame.width / 3, y: view.frame.height - 70, width: view.frame.width / 3, height: 60)
            helpButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        }
        
        helpButton.setTitle("Help", for: .normal)
        helpButton.addTarget(self, action: #selector(handle_help(sender: )), for: .touchUpInside)
        //libraryButton.titleLabel?.font = .setCustom(fontStyle: .title2, fontWeight: .bold)
        
        helpButton.layer.cornerRadius = 10
        helpButton.layer.masksToBounds = true
        view.addSubview(helpButton)
        
        
      
    }
    
    @objc func handle_library(sender : UIButton) {
        sender.damping()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            let vc = Library_VC()
            let nav = UINavigationController(rootViewController: vc)
            nav.modalPresentationStyle = .fullScreen
            
            let transition = CATransition()
            transition.duration = 0.2
            transition.type = .push
            transition.subtype = .fromRight
            transition.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
            
            self.view.window?.layer.add(transition, forKey: nil)
            
            self.present(nav, animated: false, completion: nil)
        }
        
    }

    
    @objc func handle_help(sender : UIButton) {
        sender.damping()
        let vc = Help_VC()
        let nav = UINavigationController(rootViewController: vc)
        nav.modalPresentationStyle = .fullScreen
        nav.modalTransitionStyle = .crossDissolve
        self.present(nav, animated: false)
    }
    
    @objc func handle_import(sender : UIButton) {
        sender.damping()
        let bt = UIButton()
        self.handle_file_open(sender: bt)
    }
    

    
    
    @objc func handle_file_open(sender : UIButton) {
        sender.damping()
        let documentPicker = UIDocumentPickerViewController(documentTypes: ["com.apple.iwork.pages.pages", "com.apple.iwork.numbers.numbers", "com.apple.iwork.keynote.key","public.image", "com.apple.application", "public.item", "public.content", "public.audiovisual-content", "public.audiovisual-content", "public.video", "public.audio", "public.text", "public.data", "public.zip-archive", "com.pkware.zip-archive", "public.composite-content"], in: .open)
        documentPicker.delegate = self
        present(documentPicker, animated: true, completion: nil)
    }
    
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let selectedFileURL = urls.first else {return}
        
        guard selectedFileURL.startAccessingSecurityScopedResource() else { // Notice this line right here
            return
        }
        
        do {
            let temp_game = try String(contentsOf: selectedFileURL, encoding: .utf8)
            print(temp_game)
            uploaded_data.append(temp_game)
            if var existingArray = UserDefaults.standard.array(forKey: "Names") as? [String] {
                // Step 2: Modify the array (append a new element)
                existingArray.append("Untitled")

                // Step 3: Save the updated array back to UserDefaults
                UserDefaults.standard.set(existingArray, forKey: "Names")
            }
            else {
                // If the array doesn't exist, create a new one
                let newArray = ["Untitled"]
                UserDefaults.standard.set(newArray, forKey: "Names")
            }
            if var existingArray2 = UserDefaults.standard.array(forKey: "Data") as? [String] {
                // Step 2: Modify the array (append a new element)
                existingArray2.append(temp_game)

                // Step 3: Save the updated array back to UserDefaults
                UserDefaults.standard.set(existingArray2, forKey: "Data")
            }
            else {
                // If the array doesn't exist, create a new one
                let newArray2 = [temp_game]
                UserDefaults.standard.set(newArray2, forKey: "Data")
            }
            var myCount = UserDefaults.standard.integer(forKey: "Count")
            myCount += 1
            UserDefaults.standard.set(myCount, forKey: "Count")
            // Synchronize UserDefaults to make sure changes are saved
            UserDefaults.standard.synchronize()
            selected_game = -1
            let vc = Library_VC()
            let nav = UINavigationController(rootViewController: vc)
            nav.modalPresentationStyle = .fullScreen
            nav.modalTransitionStyle = .crossDissolve
            self.present(nav, animated: true)
            
            
        }catch {
            print(error.localizedDescription)
            return
        }
        
    }
}


