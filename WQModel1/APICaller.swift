//
//  APICaller.swift
//  WQModel1
//
//  Created by Tony Yang on 11/18/23.
//

import UIKit

var game_moves : Int = 0

class APICaller : Encodable, Decodable {
    func read_moves(s : String, total_moves : Int, _ stonex : inout Int, _ stoney : inout Int) {
        var cnt = 0;
        let alphabetMapping: [Character: Int] = [
            "a": 0, "b": 1, "c": 2, "d": 3, "e": 4, "f": 5, "g": 6, "h": 7, "i": 8, "j": 9,
            "k": 10, "l": 11, "m": 12, "n": 13, "o": 14, "p": 15, "q": 16, "r": 17, "s": 18, "t": 19,
            "u": 20, "v": 21, "w": 22, "x": 23, "y": 24, "z": 25
        ]

        let S = Array(s)
        for i in 0..<s.count {
            
            if (S[i] == ";" && S[i+2] == "[" && S[i+5] == "]") {
                if (cnt == total_moves) {
                    stonex = alphabetMapping[(S[i+3])]!
                    stoney = alphabetMapping[S[i+4]]!
                }
                cnt += 1
        
            }
        }
        game_moves = cnt
    }
}
