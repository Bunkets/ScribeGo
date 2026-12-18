//
//  Play_VC.swift
//  WQModel1
//
//  Created by Tony Yang on 11/3/23.
//
import UIKit

var accuracy : Int = 0
class Play2_VC: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(displayP3Red: 22/255, green: 22/255, blue: 22/255, alpha: 1)
        start()
    }
    
   
    
    //variables
    

    //let board_length : CGFloat = view.frame.width
    let board_origin_x : CGFloat = 20
    let board_origin_y : CGFloat = 100
    var total_moves : Int = 0
    lazy var line_spacing : CGFloat = (view.frame.width - 19) / 19
    let board = UIView()
    let outer_board = UIView()
    
    var board_array : [[UIView]] = [[UIView]]()
    
    var stone_array : [[UIButton]] = [[UIButton]]()
    
    var stone_map : [UIButton : (Int, Int)] = [UIButton : (Int, Int)]()
    
    var highlight_history : [UIView] = [UIView]()
    
    var move_map : [UIButton : Int] = [UIButton : Int]()
    
    let xdir : [Int] = [-1, 1, 0, 0]
    
    let ydir : [Int] = [0, 0, -1, 1]
    
    var koCandidate : UIButton = UIButton()
    
 
    var cnt : Int = 0
    
    var wrong_array : [UIButton] = [UIButton()]
    
    
    var wrong_cnt : Int = 0
    
    
    var accuracyView : UIButton = UIButton()

    
    
    func start() {
        outer_board.backgroundColor = UIColor(displayP3Red: 223/255, green: 189/255, blue: 109/255, alpha: 0.9)
        outer_board.frame = CGRect(x: 0, y: board_origin_y, width: view.frame.width , height: view.frame.width)
        view.addSubview(outer_board)
        outer_board.addSubview(board)
        outer_board.layer.cornerRadius = 15
        outer_board.layer.masksToBounds = true
        
        board.frame = CGRect(x: board_origin_x, y: board_origin_x, width: view.frame.width - 2 * board_origin_x, height: view.frame.width - 2 * board_origin_x)
        board.backgroundColor = .clear
        sample_board(n: 18, size: board.frame.width / 18, yb: 0)
        upload_data(n: 18, size: board.frame.width / 18, yb: 0, view : board)
        stone_setup(n: 18, size: board.frame.width / 18)
        wrong_array.removeAll()
        showAccuracy()
        show_ans()
        exit_screen()
        show_moves()

    }
    let dot_size : CGFloat = 5
    func sample_board(n : Int, size : CGFloat, yb : CGFloat) {
        for i in 0..<n{
            var inner : [UIView] = [UIView]()
            for j in 0..<n{
                let px = UIView()
                let x : CGFloat = CGFloat(j) * size
                let y : CGFloat = CGFloat(i) * size + yb
                
                px.frame = CGRect(x: x, y: y, width: size, height: size)
                px.backgroundColor = .clear
                px.layer.borderColor = UIColor.black.cgColor
                px.layer.borderWidth = 0.5
                if (i % 3 == 0 && j % 3 == 0) && (i != 0 && j != 0) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                }
                inner.append(px)
            }
            board_array.append(inner)
        }
    }
    
    func upload_data(n : Int, size : CGFloat, yb : CGFloat, view : UIView) {
        for i in 0..<n {
            for j in 0..<n {
                let x : CGFloat = CGFloat(j) * size
                let y : CGFloat = CGFloat(i) * size + yb
                view.addSubview(board_array[i][j])
                if (i == 3 && j == 3) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                    view.addSubview(dot)
                }
                
                if (i == 3 && j == 9) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                    view.addSubview(dot)
                }
                
                if (i == 3 && j == 15) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                    view.addSubview(dot)
                }
                
                if (i == 9 && j == 3) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                    view.addSubview(dot)
                }
                
                if (i == 9 && j == 9) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                    view.addSubview(dot)
                }
                
                if (i == 9 && j == 15) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                    view.addSubview(dot)
                }
                
                if (i == 15 && j == 3) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                    view.addSubview(dot)
                }
                
                if (i == 15 && j == 9) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                    view.addSubview(dot)
                }
                
                if (i == 15 && j == 15) {
                    let dot = UIView()
                    dot.backgroundColor = .black
                    dot.frame = CGRect(x: x - dot_size / 2, y: y - dot_size / 2, width: dot_size, height: dot_size)
                    dot.layer.cornerRadius = dot_size / 2
                    view.addSubview(dot)
                }
                
            }
        }
    }
    
    
    
    func stone_setup (n : Int, size : CGFloat) {
        for i in 0..<(n+1) {
            var inner : [UIButton] = [UIButton]()
            for j in 0..<(n+1) {
                let bt = UIButton()
                let x : CGFloat = (CGFloat(j) * size + board_origin_x) - size / 2
                let y : CGFloat = (CGFloat(i) * size + board_origin_y + board_origin_x) - size / 2
                
                bt.frame = CGRect(x: x, y: y, width: size, height: size)
                bt.backgroundColor = .clear
                bt.layer.cornerRadius = size / 2
                bt.addTarget(self, action: #selector(place_stone(sender: )), for:UIControl.Event.touchUpInside)
                bt.layer.borderWidth = 2.0
                bt.layer.borderColor = UIColor.clear.cgColor
                inner.append(bt)
                view.addSubview(bt)
                let pair : (Int, Int) = (j, i)
                stone_map[bt] = pair
            
            }
            stone_array.append(inner)
        }
    }
    
    //0 == black; 1 == white
    @objc func place_stone(sender: UIButton) {

        let stonex : Int = stone_map[sender]!.0
        let stoney : Int = stone_map[sender]!.1
        for i in 0..<4 {
            let nx = stonex + xdir[i]
            let ny = stoney + ydir[i]
            if (ny < 0 || nx < 0 || ny >= 19 || nx >= 19) {
                continue
            }
            if (koCandidate == stone_array[ny][nx]) {
                return
            }
        }
        
        koCandidate = UIButton()
        
        if (total_moves % 2 == 0) {
            
            if move_map[sender] != nil {
                //nothing happens, move is not played as it already exists
            }
            else {
                if (replay_array[total_moves + 1][stone_map[sender]!.1][stone_map[sender]!.0] != 1) {
                    if (wrong_array.count == 0) {
                        wrong_cnt += 1
                    }
                    accuracyView.setTitle("Accuracy: " + String(100 * (total_moves + 1 - wrong_cnt) / (total_moves + 1)) + "%", for: .normal)
                    
                    wrong_array.append(sender)
                    sender.backgroundColor = .red.withAlphaComponent(0.5)
                    return
                }
                capture_stones(x: stone_map[sender]!.0, y: stone_map[sender]!.1, color: "black")
                if (check_illegal(color : "black", sender : sender) == false) {
                    sender.backgroundColor = .black
                    sender.damping()
                    if (wrong_array.count == 0) {
                        accuracyView.setTitle("Accuracy: " + String(100 * (total_moves + 1 - wrong_cnt) / (total_moves + 1)) + "%", for: .normal)
                    }
                    
                    move_map[sender] = total_moves
                    total_moves = total_moves + 1
                    stone_array[stoney][stonex].layer.borderColor = UIColor.cyan.cgColor
                    if (highlight_history.count > 0) {
                        highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.clear.cgColor
                    }
                    highlight_history.append(stone_array[stoney][stonex])
                    
                    if (wrong_array.count != 0) {
                        for i in 0..<wrong_array.count {
                            wrong_array[i].backgroundColor = .clear
                        }
                        wrong_array.removeAll()
                    }
                    
                    if (total_moves == goal) {
                        accuracy = (100 * (total_moves - wrong_cnt) / (total_moves))
                        ans_bt.isHidden = true
                        UserDefaults.standard.setValue(accuracy, forKey: "topScore")
                        
                        let popupVC = PlayEnd_VC()
                        popupVC.modalPresentationStyle = .overFullScreen
                        present(popupVC, animated: false, completion: nil)
                    }
                    
                    moveCount.setTitle(String(total_moves) + "/" + String(goal), for: .normal)
              
          
                }
            }
        }
        else if (total_moves % 2 == 1) {
            if move_map[sender] != nil {
                //nothing happens, move is not played as it already exists
            }
            else {
                if (replay_array[total_moves + 1][stone_map[sender]!.1][stone_map[sender]!.0] != 2) {
                    
                    if (wrong_array.count == 0) {
                        wrong_cnt += 1
                    }
                    accuracyView.setTitle("Accuracy: " + String(100 * (total_moves + 1 - wrong_cnt) / (total_moves + 1)) + "%", for: .normal)
                    
                    wrong_array.append(sender)
                    sender.backgroundColor = .red.withAlphaComponent(0.5)
                    return
                }
                capture_stones(x: stone_map[sender]!.0, y: stone_map[sender]!.1, color: "white")
                if (check_illegal(color : "white", sender : sender) == false) {
                    sender.backgroundColor = .white
                    sender.damping()
                    if (wrong_array.count == 0) {
                        accuracyView.setTitle("Accuracy: " + String(100 * (total_moves + 1 - wrong_cnt) / (total_moves + 1)) + "%", for: .normal)
                    }
                    move_map[sender] = total_moves
                    total_moves = total_moves + 1
                    stone_array[stoney][stonex].layer.borderColor = UIColor.cyan.cgColor
                    if (highlight_history.count > 0) {
                        highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.clear.cgColor
                    }
                    highlight_history.append(stone_array[stoney][stonex])
                    if (wrong_array.count != 0) {
                        for i in 0..<wrong_array.count {
                            wrong_array[i].backgroundColor = .clear
                        }
                        wrong_array.removeAll()
                    }
                    
                    
                    if (total_moves == goal) {
                        accuracy = (100 * (total_moves - wrong_cnt) / (total_moves))
                        
                        UserDefaults.standard.setValue(accuracy, forKey: "topScore")
                        ans_bt.isHidden = true
                        
                        let popupVC = PlayEnd_VC()
                        popupVC.modalPresentationStyle = .overFullScreen
                        present(popupVC, animated: false, completion: nil)
                    }
                    
                    moveCount.setTitle(String(total_moves) + "/" + String(goal), for: .normal)
    
                }
            }
        }
        
    }
    
    
    //bool function to return whether move is illegal or not
    func check_illegal(color : String, sender : UIButton) -> Bool {
        var liberties : Int = 0
        var visited: [[Bool]] = Array(repeating: Array(repeating: false, count: 19), count: 19)
        var candidates : [(Int, Int)] = [(Int, Int)]()
        check_liberties(x: stone_map[sender]!.0, y : stone_map[sender]!.1, color : color, &visited, &liberties, &candidates)

        if (liberties != 0) {
            return false
        }
        return true
    }

    //Depth-first search to scan for liberties
    func check_liberties(x : Int, y : Int, color : String,_ visited : inout [[Bool]], _ liberties : inout Int, _ candidates : inout [(Int, Int)]) {
        if (color == "black") {
            if (y < 0 || x < 0 || y >= 19 || x >= 19) {
                return
            }

            if (visited[y][x] == true) {
                return
            }

            if (stone_array[y][x].backgroundColor == .white) {
                return
            }
            
            candidates.append((x, y))

            for i in 0..<4 {
                let nx = x + xdir[i]
                let ny = y + ydir[i]
              
                if (ny < 0 || nx < 0 || ny >= 19 || nx >= 19) {
                    continue
                }
              
                if (stone_array[ny][nx].backgroundColor == .clear && visited[ny][nx] == false) {
                    liberties = liberties + 1
                    visited[ny][nx] = true
                }
    
            }
            visited[y][x] = true
            check_liberties(x: x, y: y+1, color : color, &visited, &liberties, &candidates)
            check_liberties(x: x, y: y-1, color : color, &visited, &liberties, &candidates)
            check_liberties(x: x+1, y: y, color : color, &visited, &liberties, &candidates)
            check_liberties(x: x-1, y: y, color : color, &visited, &liberties, &candidates)
        }


        else if (color == "white") {
            if (y < 0 || x < 0 || y >= 19 || x >= 19) {
                return
            }

            if (visited[y][x] == true) {
                return
            }

            if (stone_array[y][x].backgroundColor == .black) {
                return
            }
            
            candidates.append((x, y))

            for i in 0..<4 {
                let nx = x + xdir[i]
                let ny = y + ydir[i]
              
                if (ny < 0 || nx < 0 || ny >= 19 || nx >= 19) {
                    continue
                }
              
                if (stone_array[ny][nx].backgroundColor == .clear && visited[ny][nx] == false) {
                    liberties = liberties + 1
                    visited[ny][nx] = true
                }

            }
            visited[y][x] = true
            check_liberties(x: x, y: y+1, color : color, &visited, &liberties, &candidates)
            check_liberties(x: x, y: y-1, color : color, &visited, &liberties, &candidates)
            check_liberties(x: x+1, y: y, color : color, &visited, &liberties, &candidates)
            check_liberties(x: x-1, y: y, color : color, &visited, &liberties, &candidates)
        }
    }

    //check liberties of surrounding stones, if = 0, those stone(s) are captured
    func capture_stones (x : Int, y : Int, color : String) {
        if (color == "black") {
            for i in 0..<4 {
                let nx = x + xdir[i]
                let ny = y + ydir[i]
                
                if (ny < 0 || nx < 0 || ny >= 19 || nx >= 19) {
                    continue
                }
                
                if (stone_array[ny][nx].backgroundColor == .white) {
                    var liberties : Int = 0
                    var visited: [[Bool]] = Array(repeating: Array(repeating: false, count: 19), count: 19)
                    var candidates : [(Int, Int)]  = [(Int, Int)]()
                    check_liberties(x: nx, y : ny, color : "white", &visited, &liberties, &candidates)
                    if (liberties == 1) {
                        for j in 0..<candidates.count {
                            if (candidates.count == 1) {
                                var oppositeColors : Int = 0
                                var outOfBounds : Int = 0
                                for m in 0..<4 {
                                    let nnx = x + xdir[m]
                                    let nny = y + ydir[m]
                                    
                                    if (nny < 0 || nnx < 0 || nny >= 19 || nnx >= 19) {
                                        outOfBounds += 1
                                    }
                                    else if (stone_array[nny][nnx].backgroundColor == .white) {
                                        oppositeColors += 1
                                    }
                                }
                                if (oppositeColors + outOfBounds == 4) {
                                    koCandidate = stone_array[y][x]
                                }
                            }
                            move_map[stone_array[candidates[j].1][candidates[j].0]] = nil
                            let bt = UIButton()
                            bt.frame = stone_array[candidates[j].1][candidates[j].0].frame
                            bt.backgroundColor = stone_array[candidates[j].1][candidates[j].0].backgroundColor
                            bt.layer.cornerRadius = board.frame.width / 36
                            view.addSubview(bt)
                            UIView.animate(withDuration: 1) {
                                bt.center.x += self.view.frame.width
                            }
                            
                            stone_array[candidates[j].1][candidates[j].0].backgroundColor = .clear
                            

                            
                        }
                    }
                }
            }
        }
        
        else if (color == "white") {
            for i in 0..<4 {
                let nx = x + xdir[i]
                let ny = y + ydir[i]
                if (ny < 0 || nx < 0 || ny >= 19 || nx >= 19) {
                    continue
                }
                
                if (stone_array[ny][nx].backgroundColor == .black) {
                    var liberties : Int = 0
                    var visited: [[Bool]] = Array(repeating: Array(repeating: false, count: 19), count: 19)
                    var candidates : [(Int, Int)]  = [(Int, Int)]()
                    check_liberties(x: nx, y : ny, color : "black", &visited, &liberties, &candidates)
                    
                    if (liberties == 1) {
                        for j in 0..<candidates.count {
                            if (candidates.count == 1) {
                                var oppositeColors : Int = 0
                                var outOfBounds : Int = 0
                                for m in 0..<4 {
                                    let nnx = x + xdir[m]
                                    let nny = y + ydir[m]
                                    
                                    if (nny < 0 || nnx < 0 || nny >= 19 || nnx >= 19) {
                                        outOfBounds += 1
                                    }
                                    else if (stone_array[nny][nnx].backgroundColor == .black) {
                                        oppositeColors += 1
                                    }
                                }
                                if (oppositeColors + outOfBounds == 4) {
                                    
                                    koCandidate = stone_array[y][x]
                                    
                                }
                            }
                            move_map[stone_array[candidates[j].1][candidates[j].0]] = nil
                            let bt = UIButton()
                            bt.frame = stone_array[candidates[j].1][candidates[j].0].frame
                            bt.backgroundColor = stone_array[candidates[j].1][candidates[j].0].backgroundColor
                            bt.layer.cornerRadius = board.frame.width / 36
                            view.addSubview(bt)
                            UIView.animate(withDuration: 1) {
                                bt.center.x += self.view.frame.width
                            }
                            
                            stone_array[candidates[j].1][candidates[j].0].backgroundColor = .clear
                            
                        }
                    }
                }
            }
        }
    }
    
    
    func showAccuracy() {
        
        accuracyView.frame = CGRect(x: Int(view.frame.width) / 3, y: Int(board_origin_y + view.frame.width) + 60, width: Int(view.frame.width) / 3, height: 50)

        accuracyView.setTitle("Accuracy: NA", for: .normal)
        accuracyView.setTitleColor(.black, for: .normal)
        accuracyView.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16.0)
        accuracyView.backgroundColor = UIColor(displayP3Red: 223/255, green: 189/255, blue: 109/255, alpha: 1)
        accuracyView.layer.cornerRadius = 10
        accuracyView.clipsToBounds = true
        
        


        view.addSubview(accuracyView)
    }
    
    
    let ans_bt = UIButton()

    
    func show_ans() {
        ans_bt.frame = CGRect(x: Int(view.frame.width - 150) / 2, y: Int(board_origin_y + view.frame.width) + 150, width: 150, height: 35)
        ans_bt.setTitle("Show Move", for: .normal)
        ans_bt.backgroundColor = .systemBlue
        ans_bt.setTitleColor(.white, for: .normal)
        ans_bt.layer.cornerRadius = 10
        ans_bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16.0)
        ans_bt.addTarget(self, action: #selector(handle_ans(sender: )), for: .touchUpInside)
        view.addSubview(ans_bt)
    }
    
    @objc func handle_ans(sender : UIButton) {
        if (total_moves == game_moves) {
            return
        }
        if (wrong_array.count == 0) {
            wrong_cnt += 1
        }
        accuracyView.setTitle("Accuracy: " + String(100 * (total_moves + 1 - wrong_cnt) / (total_moves + 1)) + "%", for: .normal)
        sender.damping()
        var stonex : Int = 0
        var stoney : Int = 0
        APICaller().read_moves(s: game_record_data, total_moves: total_moves, &stonex, &stoney)

        place_stone(sender: stone_array[stoney][stonex])
        
    }
    
    
    let exit_bt = UIButton()
    
    func exit_screen() {
        exit_bt.frame = CGRect(x: (view.frame.width - 100), y: view.frame.height - 70, width: 70, height: 35)
        exit_bt.setTitle("Exit", for: .normal)
        exit_bt.backgroundColor = UIColor(displayP3Red: 255/255, green: 82/255, blue: 82/255, alpha: 1)
        exit_bt.setTitleColor(.white, for: .normal)
        exit_bt.layer.cornerRadius = 10
        exit_bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16.0)
        exit_bt.addTarget(self, action: #selector(handle_exit(sender: )), for: .touchUpInside)
        view.addSubview(exit_bt)
    }
    
    @objc func handle_exit(sender : UIButton) {
        let alertController = UIAlertController(title: "Exit Game", message: "Are you sure you want to exit?", preferredStyle: .alert)

        let okAction = UIAlertAction(title: "Confirm", style: .default) { _ in
            let vc = Start_VC()
            let nav = UINavigationController(rootViewController: vc)
            nav.modalPresentationStyle = .fullScreen
            nav.modalTransitionStyle = .crossDissolve
            self.present(nav, animated: false)
            
        }

        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel) { _ in
            // Handle Cancel button tap
            print("Cancel tapped")
        }

        alertController.addAction(okAction)
        alertController.addAction(cancelAction)

        present(alertController, animated: true, completion: nil)
    }
    
    
    let moveCount = UIButton()
    
    func show_moves() {
        moveCount.frame = CGRect(x: 15, y: 50, width: 80, height: 30)
        moveCount.setTitle(String(0) + "/" + String(goal), for: .normal)
        moveCount.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16.0)
        moveCount.setTitleColor(.black, for: .normal)
        moveCount.backgroundColor = UIColor(displayP3Red: 223/255, green: 189/255, blue: 109/255, alpha: 1)
        moveCount.clipsToBounds = true
        moveCount.layer.cornerRadius = 10
        view.addSubview(moveCount)
    }

    
}


// theme --> color scheme --> understand major population
// color scheme no more than 3 colors (golden measurement)
// Logo with simple pattern and simple initials

