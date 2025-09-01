//
//  macos_blue_toothfairyApp.swift
//  macos-blue-toothfairy
//
//  Created by Chris Oh on 8/31/25.
//

import SwiftUI

@main
struct macos_blue_toothfairyApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}
