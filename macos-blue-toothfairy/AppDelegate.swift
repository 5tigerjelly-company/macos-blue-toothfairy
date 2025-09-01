import Cocoa
import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusBarItem: NSStatusItem?
    private var isToggleOn = true

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusBarItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        if let button = statusBarItem?.button {
            button.title = "🔵"
            button.action = #selector(statusBarButtonClicked(_:))
            button.target = self
        }
        setupMenu()
    }
    
    func setupMenu() {
        let menu = NSMenu()
        
        let statusItem = NSMenuItem(title: "Blue toothfairy checking status", action: nil, keyEquivalent: "")
        updateStatusIcon(statusItem)
        menu.addItem(statusItem)
        
        menu.addItem(NSMenuItem.separator())

        
        let toggleItem = NSMenuItem(title: "", action: #selector(toggleStatus), keyEquivalent: "")
        toggleItem.target = self
        updateToggleText(toggleItem)
        menu.addItem(toggleItem)
        
        menu.addItem(NSMenuItem.separator())
        
        let quitItem = NSMenuItem(title: "Quit", action: #selector(quitApp), keyEquivalent: "q")
        quitItem.target = self
        menu.addItem(quitItem)
        
        statusBarItem?.menu = menu
    }
    
    func updateStatusIcon(_ item: NSMenuItem) {
        item.title = isToggleOn ? "🟢 Blue toothfiary is running" : "🔴 Blue toothfiary stopped running"
    }
    
    func updateToggleText(_ item: NSMenuItem) {
        item.title = isToggleOn ? "Stop Blue Toothfairy" : "Start Blue Toothfairy"
    }

    @objc func statusBarButtonClicked(_ sender: NSStatusBarButton) {
        // Menu will show automatically
    }
    
    @objc func toggleStatus() {
        isToggleOn.toggle()
        if let menu = statusBarItem?.menu {
            if let statusItem = menu.item(at: 0) {
                updateStatusIcon(statusItem)
            }
            if let toggleItem = menu.item(at: 2) {
                updateToggleText(toggleItem)
            }
        }
    }
    
    @objc func quitApp() {
        NSApplication.shared.terminate(nil)
    }
}

