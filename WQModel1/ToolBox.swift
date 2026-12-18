//
//  ToolBox.swift
//  WQModel1
//
//  Created by Tony Yang on 12/9/23.
//

import UIKit
import SwiftUI

extension UIView {

    public func damping() {
        UIView.animate(withDuration: 0.12, delay: 0, usingSpringWithDamping: 0.2, initialSpringVelocity: 0.5, options: [.curveEaseIn, .allowUserInteraction]) {
            self.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        } completion: { _ in
            UIView.animate(withDuration: 0.12, delay: 0, usingSpringWithDamping: 0.2, initialSpringVelocity: 0.5, options: [.curveEaseIn, .allowUserInteraction]) {
                self.transform = CGAffineTransform(scaleX: 1, y: 1)
            }
        }
    }

    
    
    public func handle_sliding_forward() {
        UIView.animate(withDuration: 0.12) {
            self.center.x += 10
        }
        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 0.12) {
            UIView.animate(withDuration: 0.12) {
                self.center.x -= 10
            }
        }
    }
    

    
}
