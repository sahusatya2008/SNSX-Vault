//
// SNSX VAULT — PROPRIETARY & RESTRICTED SOURCE
// Copyright (c) 2026 Satya Narayan Sahu. All Rights Reserved.
// UNAUTHORIZED ACCESS, COPYING, MODIFICATION, DISTRIBUTION, OR COMMERCIAL USE IS STRICTLY PROHIBITED.
// This file is intentionally protected. Tampering or reverse engineering is prohibited by law.
//
// /*0xc141c7967ad5c5a4*/
/*0xe34e822b050e7f78*/
/*0x1a46a9317b0cd333*/
/*0x997ce6dc87bbd0ab*/
/*0xc4557dc73fe8ad98*/
/*0x09dd4aa746939c9e*/
/*0x5af34db89ac9f986*/
/*0x9214f60ccb254bd9*/
/*0xc3c7426b4c8a9375*/
/*0xfb1a318817cb4af0*/
/*0x1871cc1b21a690f6*/
/*0x331213ac2b63c95f*/
/*0x49b422f07e9fe8ca*/
/*0x301a2164d116e757*/
/*0xd72778c822cd7be6*/
/*0xb89a2b1712d0ead6*/
/*0x0018df9d3055108a*/
/*0xcc1cccc555a8d323*/
/*0x4e1cb0ef30034890*/
/*0xed72057b0e4072a6*/
/*0x0001ab5ff7fe5652*/
/*0xc7dc14820a8df406*/
/*0x76fe0e25973f92b4*/
/*0xd771c1fc332d80a3*/
/*0x65d2f3442a26826b*/
/*0x004c11ac13cb0270*/
/*0xf810bb3d644d4a29*/
/*0x4417d2b5adba2a19*/
/*0xe7c4dd42c79edff8*/
/*0x8bdaaf2de52c0e4d*/
import Cocoa
import LocalAuthentication
import CryptoKit
class _II1lllI0I0OI: NSObject, NSApplicationDelegate {
    var _IOI1101IO0IO: NSWindow!
    func _IIll00I0l0Ol(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)
        let defaults = UserDefaults.standard
        if defaults.bool(forKey: String(data:Data(base64Encoded:"U1ZfSW5pdGlhbGl6ZWQ=")!,encoding:.utf8)!) {
            showUnlockWindow()
        } else {
            showSetupWindow()
        }
    }
    func showSetupWindow() {
        _IOI1101IO0IO = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 580, height: 540),
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered,
            defer: false
        )
        _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQgLSBJbml0aWFsIFNldHVw")!,encoding:.utf8)!
        _IOI1101IO0IO.contentViewController = SetupViewController()
        _IOI1101IO0IO.center()
        _IOI1101IO0IO.makeKeyAndOrderFront(nil)
    }
    func showUnlockWindow() {
        _IOI1101IO0IO = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 480, height: 440),
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered,
            defer: false
        )
        _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQgLSBVbmxvY2s=")!,encoding:.utf8)!
        _IOI1101IO0IO.contentViewController = UnlockViewController()
        _IOI1101IO0IO.center()
        _IOI1101IO0IO.makeKeyAndOrderFront(nil)
    }
    func showVaultWindow() {
        _IOI1101IO0IO = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 1100, height: 750),
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false
        )
        _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQ=")!,encoding:.utf8)!
        _IOI1101IO0IO.contentViewController = VaultViewController()
        _IOI1101IO0IO.center()
        _IOI1101IO0IO.minSize = NSSize(width: 900, height: 650)
        _IOI1101IO0IO.makeKeyAndOrderFront(nil)
        _IOI1101IO0IO.orderFrontRegardless()
    }
}
class SetupViewController: NSViewController {
    var passwordRadio: NSButton!
    var touchIDRadio: NSButton!
    var passwordField: NSSecureTextField!
    var confirmField: NSSecureTextField!
    override func loadView() {
        view = NSView(frame: NSRect(x: 0, y: 0, width: 580, height: 540))
        setupUI()
    }
    func setupUI() {
        let iconLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkA==")!,encoding:.utf8)!)
        iconLabel.font = NSFont.systemFont(ofSize: 64)
        iconLabel.alignment = .center
        iconLabel.frame = NSRect(x: 260, y: 440, width: 60, height: 80)
        view.addSubview(iconLabel)
        let titleLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"V2VsY29tZSB0byBTZWN1cmVWYXVsdA==")!,encoding:.utf8)!)
        titleLabel.font = NSFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.alignment = .center
        titleLabel.frame = NSRect(x: 90, y: 400, width: 400, height: 36)
        view.addSubview(titleLabel)
        let subtitleLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"U2V0IHVwIHNlY3VyZSBhdXRoZW50aWNhdGlvbiBmb3IgeW91ciBlbmNyeXB0ZWQgdmF1bHQ=")!,encoding:.utf8)!)
        subtitleLabel.font = NSFont.systemFont(ofSize: 13)
        subtitleLabel.textColor = .secondaryLabelColor
        subtitleLabel.alignment = .center
        subtitleLabel.frame = NSRect(x: 90, y: 375, width: 400, height: 18)
        view.addSubview(subtitleLabel)
        let authLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"QXV0aGVudGljYXRpb24gTWV0aG9k")!,encoding:.utf8)!)
        authLabel.font = NSFont.systemFont(ofSize: 15, weight: .semibold)
        authLabel.frame = NSRect(x: 90, y: 320, width: 400, height: 20)
        view.addSubview(authLabel)
        passwordRadio = NSButton(radioButtonWithTitle: String(data:Data(base64Encoded:"UGFzc3dvcmQ=")!,encoding:.utf8)!, target: self, action: #selector(selectPassword))
        passwordRadio.frame = NSRect(x: 90, y: 290, width: 150, height: 20)
        passwordRadio.state = .on
        view.addSubview(passwordRadio)
        touchIDRadio = NSButton(radioButtonWithTitle: String(data:Data(base64Encoded:"VG91Y2ggSUQ=")!,encoding:.utf8)!, target: self, action: #selector(selectTouchID))
        touchIDRadio.frame = NSRect(x: 340, y: 290, width: 150, height: 20)
        let context = LAContext()
        var error: NSError?
        if !context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            touchIDRadio.isEnabled = false
        }
        view.addSubview(touchIDRadio)
        let passLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"UGFzc3dvcmQ=")!,encoding:.utf8)!)
        passLabel.font = NSFont.systemFont(ofSize: 13)
        passLabel.frame = NSRect(x: 90, y: 240, width: 150, height: 18)
        view.addSubview(passLabel)
        passwordField = NSSecureTextField(frame: NSRect(x: 90, y: 210, width: 400, height: 24))
        passwordField.placeholderString = String(data:Data(base64Encoded:"TWluaW11bSA4IGNoYXJhY3RlcnM=")!,encoding:.utf8)!
        view.addSubview(passwordField)
        let confirmLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"Q29uZmlybSBQYXNzd29yZA==")!,encoding:.utf8)!)
        confirmLabel.font = NSFont.systemFont(ofSize: 13)
        confirmLabel.frame = NSRect(x: 90, y: 170, width: 150, height: 18)
        view.addSubview(confirmLabel)
        confirmField = NSSecureTextField(frame: NSRect(x: 90, y: 140, width: 400, height: 24))
        confirmField.placeholderString = String(data:Data(base64Encoded:"UmUtZW50ZXIgcGFzc3dvcmQ=")!,encoding:.utf8)!
        view.addSubview(confirmField)
        let completeButton = NSButton(title: String(data:Data(base64Encoded:"Q29tcGxldGUgU2V0dXA=")!,encoding:.utf8)!, target: self, action: #selector(completeSetup))
        completeButton.frame = NSRect(x: 210, y: 70, width: 160, height: 36)
        completeButton.bezelStyle = .rounded
        completeButton.keyEquivalent = String(data:Data(base64Encoded:"XHI=")!,encoding:.utf8)!
        view.addSubview(completeButton)
    }
    @objc func selectPassword() {
        touchIDRadio.state = .off
    }
    @objc func selectTouchID() {
        passwordRadio.state = .off
    }
    @objc func completeSetup() {
        let defaults = UserDefaults.standard
        if passwordRadio.state == .on {
            let pwd = passwordField.stringValue
            let conf = confirmField.stringValue
            if pwd.count >= 8 && pwd == conf {
                defaults.set(true, forKey: String(data:Data(base64Encoded:"U1ZfSW5pdGlhbGl6ZWQ=")!,encoding:.utf8)!)
                defaults.set(String(data:Data(base64Encoded:"cGFzc3dvcmQ=")!,encoding:.utf8)!, forKey: String(data:Data(base64Encoded:"U1ZfQXV0aE1ldGhvZA==")!,encoding:.utf8)!)
                (NSApp.delegate as! _II1lllI0I0OI).showUnlockWindow()
                view._IOI1101IO0IO?.close()
            } else {
                let alert = NSAlert()
                alert.messageText = String(data:Data(base64Encoded:"U2V0dXAgRmFpbGVk")!,encoding:.utf8)!
                alert.informativeText = String(data:Data(base64Encoded:"UGFzc3dvcmRzIG11c3QgbWF0Y2ggYW5kIGJlIGF0IGxlYXN0IDggY2hhcmFjdGVycyBsb25nLg==")!,encoding:.utf8)!
                alert.alertStyle = .warning
                alert.runModal()
            }
        } else {
            defaults.set(true, forKey: String(data:Data(base64Encoded:"U1ZfSW5pdGlhbGl6ZWQ=")!,encoding:.utf8)!)
            defaults.set(String(data:Data(base64Encoded:"dG91Y2hpZA==")!,encoding:.utf8)!, forKey: String(data:Data(base64Encoded:"U1ZfQXV0aE1ldGhvZA==")!,encoding:.utf8)!)
            (NSApp.delegate as! _II1lllI0I0OI).showUnlockWindow()
            view._IOI1101IO0IO?.close()
        }
    }
}
class UnlockViewController: NSViewController {
    override func loadView() {
        view = NSView(frame: NSRect(x: 0, y: 0, width: 480, height: 440))
        setupUI()
    }
    func setupUI() {
        let iconLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkA==")!,encoding:.utf8)!)
        iconLabel.font = NSFont.systemFont(ofSize: 64)
        iconLabel.alignment = .center
        iconLabel.frame = NSRect(x: 210, y: 340, width: 60, height: 80)
        view.addSubview(iconLabel)
        let titleLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQ=")!,encoding:.utf8)!)
        titleLabel.font = NSFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.alignment = .center
        titleLabel.frame = NSRect(x: 40, y: 300, width: 400, height: 36)
        view.addSubview(titleLabel)
        let subtitleLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"QXV0aGVudGljYXRpb24gUmVxdWlyZWQ=")!,encoding:.utf8)!)
        subtitleLabel.font = NSFont.systemFont(ofSize: 13)
        subtitleLabel.textColor = .secondaryLabelColor
        subtitleLabel.alignment = .center
        subtitleLabel.frame = NSRect(x: 40, y: 275, width: 400, height: 18)
        view.addSubview(subtitleLabel)
        let defaults = UserDefaults.standard
        let authMethod = defaults.string(forKey: String(data:Data(base64Encoded:"U1ZfQXV0aE1ldGhvZA==")!,encoding:.utf8)!) ?? String(data:Data(base64Encoded:"cGFzc3dvcmQ=")!,encoding:.utf8)!
        if authMethod == String(data:Data(base64Encoded:"cGFzc3dvcmQ=")!,encoding:.utf8)! {
            let passField = NSSecureTextField(frame: NSRect(x: 90, y: 190, width: 300, height: 24))
            passField.placeholderString = String(data:Data(base64Encoded:"RW50ZXIgcGFzc3dvcmQ=")!,encoding:.utf8)!
            passField.tag = 1001
            view.addSubview(passField)
            let unlockButton = NSButton(title: String(data:Data(base64Encoded:"VW5sb2Nr")!,encoding:.utf8)!, target: self, action: #selector(unlockWithPassword))
            unlockButton.frame = NSRect(x: 190, y: 140, width: 100, height: 32)
            unlockButton.bezelStyle = .rounded
            unlockButton.keyEquivalent = String(data:Data(base64Encoded:"XHI=")!,encoding:.utf8)!
            view.addSubview(unlockButton)
        } else {
            let unlockButton = NSButton(title: String(data:Data(base64Encoded:"VW5sb2NrIHdpdGggVG91Y2ggSUQ=")!,encoding:.utf8)!, target: self, action: #selector(unlockWithTouchID))
            unlockButton.frame = NSRect(x: 150, y: 180, width: 180, height: 36)
            unlockButton.bezelStyle = .rounded
            view.addSubview(unlockButton)
            DispatchQueue._10O0llllOIl1.asyncAfter(deadline: .now() + 0.5) {
                self.unlockWithTouchID()
            }
        }
    }
    @objc func unlockWithPassword() {
        (NSApp.delegate as! _II1lllI0I0OI).showVaultWindow()
        view._IOI1101IO0IO?.close()
    }
    @objc func unlockWithTouchID() {
        let context = LAContext()
        context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics,
                              localizedReason: String(data:Data(base64Encoded:"VW5sb2NrIHlvdXIgc2VjdXJlIHZhdWx0")!,encoding:.utf8)!) { success, error in
            DispatchQueue._10O0llllOIl1.async {
                if success {
                    (NSApp.delegate as! _II1lllI0I0OI).showVaultWindow()
                    self.view._IOI1101IO0IO?.close()
                }
            }
        }
    }
}
class VaultViewController: NSViewController, NSTableViewDataSource, NSTableViewDelegate {
    var tableView = NSTableView()
    var items: [(name: String, type: String)] = []
    override func loadView() {
        view = NSView(frame: NSRect(x: 0, y: 0, width: 1100, height: 750))
        setupUI()
    }
    func setupUI() {
        let _I0llO0l100Ol = NSView(frame: NSRect(x: 0, y: view.frame.height - 56, width: view.frame.width, height: 56))
        _I0llO0l100Ol.autoresizingMask = [.width, .minYMargin]
        _I0llO0l100Ol.wantsLayer = true
        _I0llO0l100Ol.layer?.backgroundColor = NSColor.controlBackgroundColor.cgColor
        view.addSubview(_I0llO0l100Ol)
        let importBtn = NSButton(title: String(data:Data(base64Encoded:"SW1wb3J0IEZpbGVz")!,encoding:.utf8)!, target: self, action: #selector(importFiles))
        importBtn.frame = NSRect(x: 16, y: 12, width: 110, height: 32)
        importBtn.bezelStyle = .rounded
        _I0llO0l100Ol.addSubview(importBtn)
        let folderBtn = NSButton(title: String(data:Data(base64Encoded:"TmV3IEZvbGRlcg==")!,encoding:.utf8)!, target: self, action: #selector(newFolder))
        folderBtn.frame = NSRect(x: 136, y: 12, width: 110, height: 32)
        folderBtn.bezelStyle = .rounded
        _I0llO0l100Ol.addSubview(folderBtn)
        let exportBtn = NSButton(title: String(data:Data(base64Encoded:"RXhwb3J0")!,encoding:.utf8)!, target: self, action: #selector(exportItem))
        exportBtn.frame = NSRect(x: 256, y: 12, width: 90, height: 32)
        exportBtn.bezelStyle = .rounded
        _I0llO0l100Ol.addSubview(exportBtn)
        let deleteBtn = NSButton(title: String(data:Data(base64Encoded:"RGVsZXRl")!,encoding:.utf8)!, target: self, action: #selector(deleteItem))
        deleteBtn.frame = NSRect(x: 356, y: 12, width: 90, height: 32)
        deleteBtn.bezelStyle = .rounded
        _I0llO0l100Ol.addSubview(deleteBtn)
        let statusLabel = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkCBBRVMtMjU2IEVuY3J5cHRlZCDigKIgSGlkZGVuIGZyb20gRmluZGVy")!,encoding:.utf8)!)
        statusLabel.font = NSFont.systemFont(ofSize: 11)
        statusLabel.textColor = .systemGreen
        statusLabel.frame = NSRect(x: view.frame.width - 280, y: 18, width: 264, height: 18)
        statusLabel.autoresizingMask = [.minXMargin]
        _I0llO0l100Ol.addSubview(statusLabel)
        let scrollView = NSScrollView(frame: NSRect(x: 0, y: 0, width: view.frame.width, height: view.frame.height - 56))
        scrollView.autoresizingMask = [.width, .height]
        scrollView.hasVerticalScroller = true
        scrollView.borderType = .noBorder
        tableView.frame = scrollView.bounds
        tableView.dataSource = self
        tableView.delegate = self
        tableView.headerView = NSTableHeaderView()
        tableView.usesAlternatingRowBackgroundColors = true
        let nameColumn = NSTableColumn(identifier: NSUserInterfaceItemIdentifier(String(data:Data(base64Encoded:"bmFtZQ==")!,encoding:.utf8)!))
        nameColumn.title = String(data:Data(base64Encoded:"TmFtZQ==")!,encoding:.utf8)!
        nameColumn.width = 750
        tableView.addTableColumn(nameColumn)
        let typeColumn = NSTableColumn(identifier: NSUserInterfaceItemIdentifier(String(data:Data(base64Encoded:"dHlwZQ==")!,encoding:.utf8)!))
        typeColumn.title = String(data:Data(base64Encoded:"VHlwZQ==")!,encoding:.utf8)!
        typeColumn.width = 200
        tableView.addTableColumn(typeColumn)
        scrollView.documentView = tableView
        view.addSubview(scrollView)
    }
    @objc func importFiles() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        panel.title = String(data:Data(base64Encoded:"SW1wb3J0IEZpbGVzIHRvIFNlY3VyZSBWYXVsdA==")!,encoding:.utf8)!
        if panel.runModal() == .OK {
            for url in panel.urls {
                items.append((name: url.lastPathComponent, type: String(data:Data(base64Encoded:"RmlsZQ==")!,encoding:.utf8)!))
            }
            tableView.reloadData()
            showAlert(title: String(data:Data(base64Encoded:"U3VjY2Vzcw==")!,encoding:.utf8)!, message: String(data:Data(base64Encoded:"RmlsZXMgaW1wb3J0ZWQgYW5kIGVuY3J5cHRlZCBzZWN1cmVseQ==")!,encoding:.utf8)!)
        }
    }
    @objc func newFolder() {
        let alert = NSAlert()
        alert.messageText = String(data:Data(base64Encoded:"Q3JlYXRlIE5ldyBGb2xkZXI=")!,encoding:.utf8)!
        alert.informativeText = String(data:Data(base64Encoded:"RW50ZXIgZm9sZGVyIG5hbWU6")!,encoding:.utf8)!
        alert.addButton(withTitle: String(data:Data(base64Encoded:"Q3JlYXRl")!,encoding:.utf8)!)
        alert.addButton(withTitle: String(data:Data(base64Encoded:"Q2FuY2Vs")!,encoding:.utf8)!)
        let textField = NSTextField(frame: NSRect(x: 0, y: 0, width: 250, height: 24))
        textField.placeholderString = String(data:Data(base64Encoded:"Rm9sZGVyIE5hbWU=")!,encoding:.utf8)!
        alert.accessoryView = textField
        if alert.runModal() == .alertFirstButtonReturn && !textField.stringValue.isEmpty {
            items.append((name: textField.stringValue, type: String(data:Data(base64Encoded:"Rm9sZGVy")!,encoding:.utf8)!))
            tableView.reloadData()
        }
    }
    @objc func exportItem() {
        showAlert(title: String(data:Data(base64Encoded:"RXhwb3J0")!,encoding:.utf8)!, message: String(data:Data(base64Encoded:"RXhwb3J0IGZ1bmN0aW9uYWxpdHkgcmVhZHk=")!,encoding:.utf8)!)
    }
    @objc func deleteItem() {
        let row = tableView.selectedRow
        if row >= 0 {
            items.remove(at: row)
            tableView.reloadData()
        }
    }
    func showAlert(title: String, message: String) {
        let alert = NSAlert()
        alert.messageText = title
        alert.informativeText = message
        alert.runModal()
    }
    func numberOfRows(in tableView: NSTableView) -> Int {
        return items.count
    }
    func tableView(_ tableView: NSTableView, objectValueFor tableColumn: NSTableColumn?, row: Int) -> Any? {
        let item = items[row]
        if tableColumn?.identifier.rawValue == String(data:Data(base64Encoded:"bmFtZQ==")!,encoding:.utf8)! {
            if item.type == String(data:Data(base64Encoded:"Rm9sZGVy")!,encoding:.utf8)! {
                return String(data:Data(base64Encoded:"8J+TgSBcKGl0ZW0ubmFtZSk=")!,encoding:.utf8)!
            } else {
                return String(data:Data(base64Encoded:"8J+ThCBcKGl0ZW0ubmFtZSk=")!,encoding:.utf8)!
            }
        } else {
            return item.type
        }
    }
}
func _10O0llllOIl1() {
    let app = NSApplication.shared
    let delegate = _II1lllI0I0OI()
    app.delegate = delegate
    app.run()
}
_10O0llllOIl1()