//
//  Library_VC.swift
//  WQModel1
//
//  Created by Tony Yang on 12/25/23.
//
import UIKit
// UITableView --> 90% mobile usage....
// protocols
// confirm protocols
var saved_game : [String] = [String]()

var selected_game : Int = -1


extension UIImage {
    func resized(to size: CGSize) -> UIImage {
        UIGraphicsBeginImageContextWithOptions(size, false, scale)
        defer { UIGraphicsEndImageContext() }
        draw(in: CGRect(origin: .zero, size: size))
        return UIGraphicsGetImageFromCurrentImageContext() ?? self
    }
}
extension UIImage {
    func rounded(withCornerRadius cornerRadius: CGFloat) -> UIImage? {
        let renderer = UIGraphicsImageRenderer(size: size)
        let roundedImage = renderer.image { context in
            let rect = CGRect(origin: .zero, size: size)
            UIBezierPath(roundedRect: rect, cornerRadius: cornerRadius).addClip()
            self.draw(in: rect)
        }
        return roundedImage
    }
}


class Library_VC : UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup_data()
        view.addSubview(table1)
        //view.backgroundColor = UIColor(displayP3Red: 240/255, green: 240/255, blue: 240/255, alpha: 1)
        view.backgroundColor = UIColor(displayP3Red: 22/255, green: 22/255, blue: 22/255, alpha: 1)
        table1.backgroundColor = .clear
        title = "Library"
        
        
        let backButtonImage = UIImage(systemName: "chevron.left")
        let backButton = UIBarButtonItem(image: backButtonImage, style: .plain, target: self, action: #selector(backButtonTapped))
        navigationItem.leftBarButtonItem = backButton
        UINavigationBar.appearance().barTintColor = UIColor(red: 240.0, green: 240, blue: 240, alpha: 1.0) // Replace with your desired color
        UINavigationBar.appearance().titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.black]


    
    }
    
    
    @IBAction func backButtonTapped(_ sender: UIButton) {
        
        let transition = CATransition()
        transition.duration = 0.2
        transition.type = CATransitionType.push
        transition.subtype = CATransitionSubtype.fromLeft
        view.window?.layer.add(transition, forKey: kCATransition)
        
        dismiss(animated: false, completion: nil)
    }
    
    func setup_data() {
        saved_game.removeAll()
        if let myArray = UserDefaults.standard.array(forKey: "Names") as? [String] {
            if myArray.count != 0 {
                for i in stride(from: myArray.count - 1, through: 0, by: -1) {
                    saved_game.append(myArray[i])
                }
            }
        } else {
            
        }
        
    
        saved_game.append("(B+)Shin Jinseo (9P) vs. (W)Ke Jie (9P)")
        saved_game.append("(B+)Gu Zihao (9P) vs. (W)Ding Hao (9P)")
        saved_game.append("(B+)Chen Yaoye (9P) vs. (W)Mi Yuting (9P)")
        saved_game.append("(B)Lian Xiao (9P) vs. (W+)Mi Yuting (9P)")
        saved_game.append("(B)Yang Dingxin (9P) vs. (W+)Chen Yaoye (9P)")
        saved_game.append("(B+)Shin Jinseo (9P) vs. (W) Tuo Jiaxi (9P)")
        saved_game.append("(B)Park Junghwan (9P) vs. (W+)Liao Yuanhe (9P)")
        saved_game.append("(B)Han Woojin (9P) vs. (W+)Kim MyungHoon (9P)")
        saved_game.append("(B+)Yang Kaiwen (9P) vs. (W)Ding Hao (9P)")
        saved_game.append("(B)Huang Yunsong (9P) vs. (W+)Li Weiqing (9P)")
        saved_game.append("(B+)Wang Chuxuan (5P) vs. (W)Zhou Ziyi (4P)")
        saved_game.append("(B+)Fujisawa Rina (7P) vs. (W)Ueno Asami (5P)")
        saved_game.append("(B)Koyama Ryugo (7P) vs. (W+)Kobayashi Izumi (7P)")
        saved_game.append("(B)Baba Shigeru (9P) vs. (W+)Kato Chie (2P)")
        saved_game.append("(B+)Ueno Risa (2P) vs. (W)Rin Kaiho (9P)")
        saved_game.append("(B+)Mannami Nao (4P) vs. (W)Kurotaki Masaki (7P)")
        saved_game.append("(B+)Antti Tormanen (1P) vs. (W)Ishida Yoshio (9P)")
        saved_game.append("(B)Iwamaru Taira (7P) vs. (W+)Konishi Yoshiakira (1P)")
        saved_game.append("(B)Komatsu Hideki (9P) vs. (W+)Ishikura Noboru (9P)")
        saved_game.append("(B+)Ueo Risa (2P) vs. (W)Izawa Akino (5P)")
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return saved_game.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // an invisible for loop implemented......
        let cell = table1.dequeueReusableCell(withIdentifier: "cell1", for: indexPath)
        cell.textLabel?.text = saved_game[indexPath.section]
        cell.textLabel?.textColor = .white
        cell.textLabel?.font = UIFont.boldSystemFont(ofSize: 13)
        cell.layer.cornerRadius = 15
        cell.clipsToBounds = true
        //cell.backgroundColor = .white
        cell.backgroundColor = UIColor(displayP3Red: 49/255, green: 49/255, blue: 49/255, alpha: 1)
  
        if let customImage = UIImage(named: "record_icon") {
              
            let resizedImage = customImage.resized(to: CGSize(width: 45, height: 45))
            let cornerRadius: CGFloat = 11.0 // Adjust this value as needed
            let roundedImage = resizedImage.rounded(withCornerRadius: cornerRadius)
                
            cell.imageView?.image = roundedImage
        }
  
        
        return cell
    }
    
    
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = UIView()
        headerView.backgroundColor = .clear
        

        
        return headerView
    }
    
    
     
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 20
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80.0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // Handle cell selection and show pop-up
        selected_game = indexPath.section
        showGame()
    }

    // declaration of UITableView
    lazy var table1 : UITableView = {
        let tb = UITableView()
        let inset: CGFloat = 16
        tb.delegate = self
        tb.dataSource = self
        tb.register(UITableViewCell.self, forCellReuseIdentifier: "cell1")
        tb.frame = CGRect(x: Int(inset), y: 0, width: Int(view.frame.width - 2 * inset), height: Int(view.frame.height)) // match the current view's dimension
        tb.separatorStyle = .none
  
      
       
        return tb
    }()
    
    func showGame() {
        let vc = LibraryGame_VC()
        let nav = UINavigationController(rootViewController: vc)
        nav.modalPresentationStyle = .fullScreen
        nav.modalTransitionStyle = .crossDissolve
        self.present(nav, animated: false)
    }


    
}

