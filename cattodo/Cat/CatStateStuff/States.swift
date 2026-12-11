//
//  structsandwhatevers.swift
//  cattodo
//
//  Created by Dhanush  on 22/11/26.
//

import Foundation
import SwiftUI

//define all the stuff that cat can do
enum CatActions {
    case walking, idle, petting, pickedUp, draggingStuff
}

//what state the cat is in, and some factors affecting it
struct CatState {
    var catAction: CatActions
    var DND: Bool = false
    var beingDragged: Bool = false
    var hover: Bool = false
    var draggingThingsIn: Bool = false
    var isFocusing: Bool = false
}
