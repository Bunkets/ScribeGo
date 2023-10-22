//
//  Play_VC.swift
//  WQModel1
//
//  Created by Tony Yang on 11/3/23.
//
import UIKit

var replay_array = Array(repeating: Array(repeating: Array(repeating: 0, count: 19), count: 19), count: Int(1000))
 // clear = 0; black = 1; white = 2
var auto_status = false


class Play_VC: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //let backgroundImageView = UIImageView(frame: view.bounds)
        //        backgroundImageView.image = UIImage(named: "Play_VC_background")
        //        backgroundImageView.contentMode = .scaleAspectFill
        //        view.insertSubview(backgroundImageView, at: 0)
        view.backgroundColor = UIColor(displayP3Red: 22/255, green: 22/255, blue: 22/255, alpha: 1)
        start()
        
    }
    
    //variables
    
    
    //let board_length : CGFloat = view.frame.width
    let board_origin_x : CGFloat = 20
    let board_origin_y : CGFloat = 100
    var total_moves : Int = 0
    var observerMode : Bool = true
    lazy var line_spacing : CGFloat = (view.frame.width - 19) / 19
    let board = UIView()
    let outer_board = UIView()
    
    var board_array : [[UIView]] = [[UIView]]()
    
    var stone_array : [[UIButton]] = [[UIButton]]()
    
    var highlight_history : [UIButton] = [UIButton]()
    
    var stone_map : [UIButton : (Int, Int)] = [UIButton : (Int, Int)]()
    
    var move_map : [UIButton : Int] = [UIButton : Int]()
    
    let xdir : [Int] = [-1, 1, 0, 0]
    
    let ydir : [Int] = [0, 0, -1, 1]
    
    var koCandidate : UIButton = UIButton()
    
    
    var cnt : Int = 0
    
    
    
    
    
    func start() {
        replay_array = Array(repeating: Array(repeating: Array(repeating: 0, count: 19), count: 19), count: Int(1000))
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
        end_state()
        game_replay()
        ready_up()
        exit_screen()
        show_moves()
        auto_replay()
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
    
    
    func end_state () {
        var stonex : Int = 0
        var stoney : Int = 0
        APICaller().read_moves(s: game_record_data, total_moves: total_moves, &stonex, &stoney)
        for _ in 0..<game_moves {
            var stonex : Int = 0
            var stoney : Int = 0
            APICaller().read_moves(s: game_record_data, total_moves: total_moves, &stonex, &stoney)
            observerMode = false
            place_stone(sender: stone_array[stoney][stonex])
            observerMode = true
            
            highlight_history.append(stone_array[stoney][stonex])
        }
        
        highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.cyan.cgColor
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
                view.addSubview(bt)
                inner.append(bt)
                let pair : (Int, Int) = (j, i)
                stone_map[bt] = pair
                
            }
            stone_array.append(inner)
            
        }
    }
    
    //0 == black; 1 == white
    @objc func place_stone(sender: UIButton) {
        if (observerMode) {
            return
        }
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
                capture_stones(x: stone_map[sender]!.0, y: stone_map[sender]!.1, color: "black")
                if (check_illegal(color : "black", sender : sender) == false) {
                    sender.backgroundColor = .black
                    move_map[sender] = total_moves
                    sender.damping()
                    total_moves = total_moves + 1
                    for i in 0..<19 {
                        for j in 0..<19 {
                            if (stone_array[i][j].backgroundColor == .black) {
                                replay_array[total_moves][i][j] = 1
                            }
                            else if (stone_array[i][j].backgroundColor == .white) {
                                replay_array[total_moves][i][j] = 2
                            }
                            
                        }
                    }
                }
            }
        }
        else if (total_moves % 2 == 1) {
            if move_map[sender] != nil {
                //nothing happens, move is not played as it already exists
            }
            else {
                capture_stones(x: stone_map[sender]!.0, y: stone_map[sender]!.1, color: "white")
                if (check_illegal(color : "white", sender : sender) == false) {
                    sender.backgroundColor = .white
                    sender.damping()
                    move_map[sender] = total_moves
                    total_moves = total_moves + 1
                    for i in 0..<19 {
                        for j in 0..<19 {
                            if (stone_array[i][j].backgroundColor == .black) {
                                replay_array[total_moves][i][j] = 1
                            }
                            else if (stone_array[i][j].backgroundColor == .white) {
                                replay_array[total_moves][i][j] = 2
                            }
                            
                        }
                    }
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
    
    // function to allow user to replay the game back and forth
    let forward_bt : UIButton = UIButton()
    let backward_bt : UIButton = UIButton()
    let end_bt : UIButton = UIButton()
    let beginning_bt : UIButton = UIButton()
    func game_replay() {
        
        let replay_bt_y : Int =  Int(board_origin_y + view.frame.width + view.frame.height / 30)
        let replay_bt_x_dist : Int = Int(view.frame.width / 9)
        let replay_bt_width : Int = Int(view.frame.width / 9)
        let replay_bt_height : Int = Int(view.frame.height / 20)
        let forward_text : String = ">"
        let backward_text : String = "<"
        
        
        let end_text : String = ">>"
        let beginning_text : String = "<<"
        
        
        forward_bt.frame = CGRect(x: (3 * replay_bt_x_dist) + (2 * replay_bt_width), y: replay_bt_y, width: replay_bt_width, height: replay_bt_height)
        backward_bt.frame = CGRect(x: (2 * replay_bt_x_dist) + replay_bt_width, y: replay_bt_y, width: replay_bt_width, height: replay_bt_height)
        forward_bt.setTitle(forward_text, for: .normal)
        backward_bt.setTitle(backward_text, for: .normal)
        forward_bt.setTitleColor(.black, for: .normal)
        backward_bt.setTitleColor(.black, for: .normal)
        
        forward_bt.backgroundColor = .clear
        backward_bt.backgroundColor = .clear
        
        forward_bt.addTarget(self, action: #selector(replay_forward(sender : )), for: .touchUpInside)
        backward_bt.addTarget(self, action: #selector(replay_backward(sender : )), for: .touchUpInside)
        let image1 = UIImage(named: "backward_bt_icon")
        backward_bt.setImage(image1, for: .normal)
        
        let image2 = UIImage(named: "forward_bt_icon")
        forward_bt.setImage(image2, for: .normal)
        
        view.addSubview(forward_bt)
        view.addSubview(backward_bt)
        
        beginning_bt.frame = CGRect(x: replay_bt_x_dist, y: replay_bt_y, width: replay_bt_width, height: replay_bt_height)
        end_bt.frame = CGRect(x: (4 * replay_bt_x_dist) + (3 * replay_bt_width), y: replay_bt_y, width: replay_bt_width, height: replay_bt_height)
        beginning_bt.setTitle(beginning_text, for: .normal)
        end_bt.setTitle(end_text, for: .normal)
        beginning_bt.setTitleColor(.black, for: .normal)
        end_bt.setTitleColor(.black, for: .normal)
        
        beginning_bt.backgroundColor = .clear
        end_bt.backgroundColor = .clear
        
        let image3 = UIImage(named: "begin_bt_icon")
        beginning_bt.setImage(image3, for: .normal)
        
        let image4 = UIImage(named: "end_bt_icon")
        end_bt.setImage(image4, for: .normal)
        
        beginning_bt.addTarget(self, action: #selector(replay_begin(sender : )), for: .touchUpInside)
        end_bt.addTarget(self, action: #selector(replay_end(sender : )), for: .touchUpInside)
        view.addSubview(beginning_bt)
        view.addSubview(end_bt)
        
        
    }
    
    //function that controls returning to initial game state
    @objc func replay_begin(sender : UIButton) {
        if (highlight_history.count != 0) {
            highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.clear.cgColor
            highlight_history.removeAll()
        }
        
        
        for _ in 0..<game_moves {
            if (total_moves == 0) {
                return
            }
            
            if (total_moves == 1) {
                for i in 0..<19 {
                    for j in 0..<19 {
                        stone_array[i][j].backgroundColor = .clear
                        move_map[stone_array[i][j]] = nil
                    }
                }
                total_moves -= 1
                return
            }
            
            for i in 0..<19 {
                for j in 0..<19 {
                    var stone_color : Int = 0
                    if (stone_array[i][j].backgroundColor == .clear) {
                        continue
                    }
                    
                    if (stone_array[i][j].backgroundColor == .black) {
                        stone_color = 1
                    }
                    else if (stone_array[i][j].backgroundColor == .white) {
                        stone_color = 2
                    }
                    if (stone_color != replay_array[total_moves - 1][i][j]) {
                        move_map[stone_array[i][j]] = nil
                    }
                    
                    
                }
            }
            
            
            for i in 0..<19 {
                for j in 0..<19 {
                    if (replay_array[total_moves - 1][i][j] == 0) {
                        stone_array[i][j].backgroundColor = .clear
                    }
                    else if (replay_array[total_moves - 1][i][j] == 1) {
                        stone_array[i][j].backgroundColor = .black
                    }
                    else if (replay_array[total_moves - 1][i][j] == 2) {
                        stone_array[i][j].backgroundColor = .white
                    }
                    
                    
                    
                }
            }
            
            
            total_moves -= 1
            moveCount.setTitle(String(total_moves) + "/" + String(game_moves), for: .normal)
        }
    }
    
    //function that sends user to last (end) game state
    @objc func replay_end(sender : UIButton) {
        if (total_moves == game_moves) {
            return
        }
        
        if (highlight_history.count != 0) {
            highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.clear.cgColor
        }
        
        
        for _ in 0..<game_moves {
            if (total_moves == game_moves) {
                return
            }
            sender.damping()
            var stonex : Int = 0
            var stoney : Int = 0
            APICaller().read_moves(s: game_record_data, total_moves: total_moves, &stonex, &stoney)
            observerMode = false
            place_stone(sender: stone_array[stoney][stonex])
            observerMode = true
            
            highlight_history.append(stone_array[stoney][stonex])
            
            if (total_moves == game_moves) {
                highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.cyan.cgColor
            }
            moveCount.setTitle(String(total_moves) + "/" + String(game_moves), for: .normal)
        }
        
        
        
    }
    
    
    
    
    //function that controls forward replay
    @objc func replay_forward(sender : UIButton) {
        if (total_moves == game_moves) {
            return
        }
        sender.damping()
        var stonex : Int = 0
        var stoney : Int = 0
        APICaller().read_moves(s: game_record_data, total_moves: total_moves, &stonex, &stoney)
        observerMode = false
        place_stone(sender: stone_array[stoney][stonex])
        observerMode = true
        
        stone_array[stoney][stonex].layer.borderColor = UIColor.cyan.cgColor
        if (highlight_history.count > 0) {
            highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.clear.cgColor
        }
        highlight_history.append(stone_array[stoney][stonex])
        moveCount.setTitle(String(total_moves) + "/" + String(game_moves), for: .normal)
        
    }
    
    
    //function that controls backwards replay
    @objc func replay_backward(sender : UIButton) {
        sender.damping()
        if (total_moves == 0) {
            return
        }
        
        if (total_moves == 1) {
            for i in 0..<19 {
                for j in 0..<19 {
                    stone_array[i][j].backgroundColor = .clear
                    move_map[stone_array[i][j]] = nil
                }
            }
            total_moves -= 1
            highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.clear.cgColor
            highlight_history.removeLast()
            
            return
        }
        
        for i in 0..<19 {
            for j in 0..<19 {
                var stone_color : Int = 0
                if (stone_array[i][j].backgroundColor == .clear) {
                    continue
                }
                
                if (stone_array[i][j].backgroundColor == .black) {
                    stone_color = 1
                }
                else if (stone_array[i][j].backgroundColor == .white) {
                    stone_color = 2
                }
                if (stone_color != replay_array[total_moves - 1][i][j]) {
                    move_map[stone_array[i][j]] = nil
                }
                
                
            }
        }
        
        
        for i in 0..<19 {
            for j in 0..<19 {
                if (replay_array[total_moves - 1][i][j] == 0) {
                    stone_array[i][j].backgroundColor = .clear
                }
                else if (replay_array[total_moves - 1][i][j] == 1) {
                    stone_array[i][j].backgroundColor = .black
                }
                else if (replay_array[total_moves - 1][i][j] == 2) {
                    stone_array[i][j].backgroundColor = .white
                }
                
                
                
            }
        }
        
        total_moves -= 1
        
        highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.clear.cgColor
        highlight_history.removeLast()
        highlight_history[highlight_history.count - 1].layer.borderColor = UIColor.cyan.cgColor
        
        moveCount.setTitle(String(total_moves) + "/" + String(game_moves), for: .normal)
        
        
    }
    
    
    
    let ready_Button = UIButton()
    let ready_Button_text : String = "Ready"
    
    func ready_up() {
        let temp = Int(board_origin_y + view.frame.width + view.frame.height / 30)
        ready_Button.frame = CGRect(x: Int(view.frame.width - 150) / 2, y: temp + 100, width: 150, height: 35)
        ready_Button.setTitle(ready_Button_text, for: .normal)
        ready_Button.backgroundColor = UIColor(displayP3Red: 30/255, green: 50/255, blue: 89/255, alpha: 1)
        ready_Button.setTitleColor(.white, for: .normal)
        ready_Button.layer.cornerRadius = 10
        ready_Button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16.0)
        ready_Button.addTarget(self, action: #selector(handle_ready(sender: )), for: .touchUpInside)
        view.addSubview(ready_Button)
    }
    
    
    @objc func handle_ready(sender : UIButton) {
        auto_status = false
        sender.damping()
        let vc = Play2_VC()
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
            auto_status = false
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
    let auto_bt = UIButton()
    let stop_bt = UIButton()
    
    func auto_replay() {
        stop_bt.isHidden = true
        auto_bt.frame = CGRect(x: 30, y: view.frame.height - 70, width: 70, height: 35)
        auto_bt.setTitle("Auto", for: .normal)
        auto_bt.backgroundColor = UIColor(displayP3Red: 255/255, green: 82/255, blue: 82/255, alpha: 1)
        auto_bt.setTitleColor(.white, for: .normal)
        auto_bt.layer.cornerRadius = 10
        auto_bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16.0)
        auto_bt.addTarget(self, action: #selector(handle_auto(sender: )), for: .touchUpInside)
        view.addSubview(auto_bt)
        stop_bt.frame = CGRect(x: 30, y: view.frame.height - 70, width: 70, height: 35)
        stop_bt.setTitle("Stop", for: .normal)
        stop_bt.backgroundColor = UIColor(displayP3Red: 255/255, green: 82/255, blue: 82/255, alpha: 1)
        stop_bt.setTitleColor(.white, for: .normal)
        stop_bt.layer.cornerRadius = 10
        stop_bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16.0)
        stop_bt.addTarget(self, action: #selector(handle_stop(sender: )), for: .touchUpInside)
        view.addSubview(stop_bt)
    }
    
    @objc func handle_auto(sender : UIButton) {
        auto_status = true
        beginning_bt.isHidden = true
        end_bt.isHidden = true
        forward_bt.isHidden = true
        backward_bt.isHidden = true
        stop_bt.isHidden = false
        sender.isHidden = true
    
        DispatchQueue.global().async {
            while self.total_moves != game_moves {
                if auto_status == false {
                    break
                }
                // Perform your tasks here
                DispatchQueue.main.async {
                    self.replay_forward(sender: self.forward_bt)
                }
                
                // Add a delay of 2 seconds
                Thread.sleep(forTimeInterval: 1.0)
            }
        }
        
    }
    
    @objc func handle_stop(sender : UIButton) {
        beginning_bt.isHidden = false
        end_bt.isHidden = false
        forward_bt.isHidden = false
        backward_bt.isHidden = false
        auto_bt.isHidden = false
        sender.isHidden = true
        auto_status = false
    }
    
    let moveCount = UIButton()
    
    func show_moves() {
        moveCount.frame = CGRect(x: 15, y: 50, width: 80, height: 30)
        moveCount.setTitle(String(game_moves) + "/" + String(game_moves), for: .normal)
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

