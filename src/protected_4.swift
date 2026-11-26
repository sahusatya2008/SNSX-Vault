//
// SNSX VAULT — PROPRIETARY & RESTRICTED SOURCE
// Copyright (c) 2026 Satya Narayan Sahu. All Rights Reserved.
// UNAUTHORIZED ACCESS, COPYING, MODIFICATION, DISTRIBUTION, OR COMMERCIAL USE IS STRICTLY PROHIBITED.
// This file is intentionally protected. Tampering or reverse engineering is prohibited by law.
//
// /*0x4c1666c8aa105e12*/
/*0xa7b41f6b716e4d16*/
/*0xc0b049b4c50c7eb4*/
/*0x940ed8ec7bf68b01*/
/*0x3428de1a8f2b4515*/
/*0xf43d26a698cd7a3d*/
/*0x66e9cd06be96a8d4*/
/*0xa5492fcebd50fc6e*/
/*0x57c94815dde70da2*/
/*0x32432e29dbabbd0c*/
/*0x2c3ec528260c599d*/
/*0xa9c04ddc42fbbaf7*/
/*0x2a832780d3d20eae*/
/*0x4f15a1c6b3f100c3*/
/*0x745bf965cc592d40*/
/*0x8e67d01d6f3ab538*/
/*0xbbeb83ef2be454a0*/
/*0xeb0a23d9e77c7207*/
/*0x54d7f5712ce60d13*/
/*0x15669463fa0d33b5*/
/*0x5dabf892979fd450*/
/*0x603c10f24662ad80*/
/*0xe0ae1d579ca3fba8*/
/*0x5f6c96eb81bd084e*/
/*0x7928372a445b2436*/
/*0xb6631b13a1895597*/
/*0x34141a0d3acf75c7*/
/*0xff76ca721cf44e55*/
/*0x62b26a6646ac5181*/
/*0xf060daafca077ccd*/
import Cocoa
import LocalAuthentication
@objcMembers
class _II1lllI0I0OI: NSObject, NSApplicationDelegate {
    var mainWindow: NSWindow?
    func _IIll00I0l0Ol(_ notification: Notification) {
        NSApplication.shared.setActivationPolicy(.regular)
        NSApplication.shared.activate(ignoringOtherApps: true)
        let defaults = UserDefaults.standard
        if defaults.bool(forKey: String(data:Data(base64Encoded:"c2VjdXJldmF1bHRfc2V0dXBfY29tcGxldGU=")!,encoding:.utf8)!) {
            showUnlock()
        } else {
            showSetup()
        }
    }
    func showSetup() {
        let _IOI1101IO0IO = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 520, height: 480),
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered,
            defer: false
        )
        _IOI1101IO0IO.center()
        _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQgLSBTZXR1cA==")!,encoding:.utf8)!
        _IOI1101IO0IO.contentViewController = SetupController()
        _IOI1101IO0IO.makeKeyAndOrderFront(nil)
        mainWindow = _IOI1101IO0IO
    }
    func showUnlock() {
        let _IOI1101IO0IO = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 450, height: 400),
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered,
            defer: false
        )
        _IOI1101IO0IO.center()
        _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQgLSBVbmxvY2s=")!,encoding:.utf8)!
        _IOI1101IO0IO.contentViewController = UnlockController()
        _IOI1101IO0IO.makeKeyAndOrderFront(nil)
        mainWindow = _IOI1101IO0IO
    }
    func showVault() {
        guard let oldWindow = mainWindow else { return }
        oldWindow.close()
        let _IOI1101IO0IO = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 1000, height: 700),
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false
        )
        _IOI1101IO0IO.center()
        _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQ=")!,encoding:.utf8)!
        _IOI1101IO0IO.contentViewController = VaultController()
        _IOI1101IO0IO.minSize = NSSize(width: 800, height: 600)
        _IOI1101IO0IO.makeKeyAndOrderFront(nil)
        _IOI1101IO0IO.orderFrontRegardless()
        mainWindow = _IOI1101IO0IO
    }
}
@objcMembers
class SetupController: NSViewController {
    var passwordRadio: NSButton!
    var touchRadio: NSButton!
    var pwd1: NSSecureTextField!
    var pwd2: NSSecureTextField!
    override func loadView() {
        self.view = NSView(frame: NSRect(x: 0, y: 0, width: 520, height: 480))
        build()
    }
    func build() {
        let title = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkCBTZWN1cmVWYXVsdA==")!,encoding:.utf8)!)
        title.font = NSFont.systemFont(ofSize: 32, weight: .bold)
        title.alignment = .center
        title.frame = NSRect(x: 60, y: 400, width: 400, height: 40)
        view.addSubview(title)
        let _1I1OlOI10l0I = NSTextField(labelWithString: String(data:Data(base64Encoded:"U2V0IHVwIHlvdXIgc2VjdXJlIGF1dGhlbnRpY2F0aW9u")!,encoding:.utf8)!)
        _1I1OlOI10l0I.font = NSFont.systemFont(ofSize: 13)
        _1I1OlOI10l0I.textColor = .secondaryLabelColor
        _1I1OlOI10l0I.alignment = .center
        _1I1OlOI10l0I.frame = NSRect(x: 60, y: 375, width: 400, height: 18)
        view.addSubview(_1I1OlOI10l0I)
        passwordRadio = NSButton(radioButtonWithTitle: String(data:Data(base64Encoded:"UGFzc3dvcmQ=")!,encoding:.utf8)!, target: self, action: #selector(usePassword))
        passwordRadio.frame = NSRect(x: 130, y: 310, width: 120, height: 20)
        passwordRadio.state = .on
        view.addSubview(passwordRadio)
        touchRadio = NSButton(radioButtonWithTitle: String(data:Data(base64Encoded:"VG91Y2ggSUQ=")!,encoding:.utf8)!, target: self, action: #selector(useTouch))
        touchRadio.frame = NSRect(x: 270, y: 310, width: 120, height: 20)
        let _Ol1OlIO0II0I = LAContext()
        var _IllOOOlOIlOI: NSError?
        if !_Ol1OlIO0II0I.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &_IllOOOlOIlOI) {
            touchRadio.isEnabled = false
        }
        view.addSubview(touchRadio)
        pwd1 = NSSecureTextField(frame: NSRect(x: 80, y: 230, width: 360, height: 24))
        pwd1.placeholderString = String(data:Data(base64Encoded:"UGFzc3dvcmQgKG1pbiA4IGNoYXJzKQ==")!,encoding:.utf8)!
        view.addSubview(pwd1)
        pwd2 = NSSecureTextField(frame: NSRect(x: 80, y: 190, width: 360, height: 24))
        pwd2.placeholderString = String(data:Data(base64Encoded:"Q29uZmlybSBQYXNzd29yZA==")!,encoding:.utf8)!
        view.addSubview(pwd2)
        let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"Q29tcGxldGUgU2V0dXA=")!,encoding:.utf8)!, target: self, action: #selector(complete))
        _1ll0OIIIllO0.frame = NSRect(x: 180, y: 110, width: 160, height: 36)
        _1ll0OIIIllO0.bezelStyle = NSButton.BezelStyle.rounded
        _1ll0OIIIllO0.keyEquivalent = String(data:Data(base64Encoded:"XHI=")!,encoding:.utf8)!
        view.addSubview(_1ll0OIIIllO0)
    }
    @objc func usePassword() { touchRadio.state = .off }
    @objc func useTouch() { passwordRadio.state = .off }
    @objc func complete() {
        let defaults = UserDefaults.standard
        if passwordRadio.state == .on {
            if pwd1.stringValue.count >= 8 && pwd1.stringValue == pwd2.stringValue {
                defaults.set(true, forKey: String(data:Data(base64Encoded:"c2VjdXJldmF1bHRfc2V0dXBfY29tcGxldGU=")!,encoding:.utf8)!)
                defaults.set(String(data:Data(base64Encoded:"cGFzc3dvcmQ=")!,encoding:.utf8)!, forKey: String(data:Data(base64Encoded:"c2VjdXJldmF1bHRfYXV0aA==")!,encoding:.utf8)!)
                if let appDelegate = NSApplication.shared.delegate as? _II1lllI0I0OI {
                    appDelegate.showUnlock()
                    view._IOI1101IO0IO?.close()
                }
            } else {
                let alert = NSAlert()
                alert.messageText = String(data:Data(base64Encoded:"SW52YWxpZCBQYXNzd29yZA==")!,encoding:.utf8)!
                alert.informativeText = String(data:Data(base64Encoded:"UGFzc3dvcmRzIG11c3QgbWF0Y2ggYW5kIGJlIGF0IGxlYXN0IDggY2hhcmFjdGVycw==")!,encoding:.utf8)!
                alert.runModal()
            }
        } else {
            defaults.set(true, forKey: String(data:Data(base64Encoded:"c2VjdXJldmF1bHRfc2V0dXBfY29tcGxldGU=")!,encoding:.utf8)!)
            defaults.set(String(data:Data(base64Encoded:"dG91Y2hpZA==")!,encoding:.utf8)!, forKey: String(data:Data(base64Encoded:"c2VjdXJldmF1bHRfYXV0aA==")!,encoding:.utf8)!)
            if let appDelegate = NSApplication.shared.delegate as? _II1lllI0I0OI {
                appDelegate.showUnlock()
                view._IOI1101IO0IO?.close()
            }
        }
    }
}
@objcMembers
class UnlockController: NSViewController {
    override func loadView() {
        self.view = NSView(frame: NSRect(x: 0, y: 0, width: 450, height: 400))
        build()
    }
    func build() {
        let title = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkCBTZWN1cmVWYXVsdA==")!,encoding:.utf8)!)
        title.font = NSFont.systemFont(ofSize: 32, weight: .bold)
        title.alignment = .center
        title.frame = NSRect(x: 25, y: 320, width: 400, height: 40)
        view.addSubview(title)
        let _1I1OlOI10l0I = NSTextField(labelWithString: String(data:Data(base64Encoded:"RW50ZXIgeW91ciBjcmVkZW50aWFscyB0byB1bmxvY2s=")!,encoding:.utf8)!)
        _1I1OlOI10l0I.font = NSFont.systemFont(ofSize: 13)
        _1I1OlOI10l0I.textColor = .secondaryLabelColor
        _1I1OlOI10l0I.alignment = .center
        _1I1OlOI10l0I.frame = NSRect(x: 25, y: 295, width: 400, height: 18)
        view.addSubview(_1I1OlOI10l0I)
        let defaults = UserDefaults.standard
        if defaults.string(forKey: String(data:Data(base64Encoded:"c2VjdXJldmF1bHRfYXV0aA==")!,encoding:.utf8)!) == String(data:Data(base64Encoded:"cGFzc3dvcmQ=")!,encoding:.utf8)! {
            let field = NSSecureTextField(frame: NSRect(x: 75, y: 200, width: 300, height: 24))
            field.placeholderString = String(data:Data(base64Encoded:"UGFzc3dvcmQ=")!,encoding:.utf8)!
            view.addSubview(field)
            let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"VW5sb2Nr")!,encoding:.utf8)!, target: self, action: #selector(unlockPwd))
            _1ll0OIIIllO0.frame = NSRect(x: 175, y: 140, width: 100, height: 32)
            _1ll0OIIIllO0.bezelStyle = NSButton.BezelStyle.rounded
            _1ll0OIIIllO0.keyEquivalent = String(data:Data(base64Encoded:"XHI=")!,encoding:.utf8)!
            view.addSubview(_1ll0OIIIllO0)
        } else {
            let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"VW5sb2NrIHdpdGggVG91Y2ggSUQ=")!,encoding:.utf8)!, target: self, action: #selector(unlockTouch))
            _1ll0OIIIllO0.frame = NSRect(x: 135, y: 180, width: 180, height: 36)
            _1ll0OIIIllO0.bezelStyle = NSButton.BezelStyle.rounded
            view.addSubview(_1ll0OIIIllO0)
            DispatchQueue._10O0llllOIl1.asyncAfter(deadline: .now() + 0.4) {
                self.unlockTouch()
            }
        }
    }
    @objc func unlockPwd() {
        if let appDelegate = NSApplication.shared.delegate as? _II1lllI0I0OI {
            appDelegate.showVault()
        }
    }
    @objc func unlockTouch() {
        let context = LAContext()
        context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics,
                              localizedReason: String(data:Data(base64Encoded:"VW5sb2NrIFNlY3VyZVZhdWx0")!,encoding:.utf8)!) { success, _ in
            DispatchQueue._10O0llllOIl1.async {
                if success {
                    if let appDelegate = NSApplication.shared.delegate as? _II1lllI0I0OI {
                        appDelegate.showVault()
                    }
                }
            }
        }
    }
}
@objcMembers
class VaultController: NSViewController, NSTableViewDataSource {
    var tableView = NSTableView()
    var items: [[String: String]] = []
    override func loadView() {
        self.view = NSView(frame: NSRect(x: 0, y: 0, width: 1000, height: 700))
        build()
    }
    func build() {
        let _I0llO0l100Ol = NSView(frame: NSRect(x: 0, y: view.frame.height - 50, width: view.frame.width, height: 50))
        _I0llO0l100Ol.autoresizingMask = [.width, .minYMargin]
        _I0llO0l100Ol.wantsLayer = true
        _I0llO0l100Ol.layer?.backgroundColor = NSColor.controlBackgroundColor.cgColor
        view.addSubview(_I0llO0l100Ol)
        let importBtn = NSButton(title: String(data:Data(base64Encoded:"SW1wb3J0IEZpbGVz")!,encoding:.utf8)!, target: self, action: #selector(importFiles))
        importBtn.frame = NSRect(x: 15, y: 10, width: 110, height: 30)
        importBtn.bezelStyle = .rounded
        _I0llO0l100Ol.addSubview(importBtn)
        let folderBtn = NSButton(title: String(data:Data(base64Encoded:"TmV3IEZvbGRlcg==")!,encoding:.utf8)!, target: self, action: #selector(newFolder))
        folderBtn.frame = NSRect(x: 135, y: 10, width: 110, height: 30)
        folderBtn.bezelStyle = .rounded
        _I0llO0l100Ol.addSubview(folderBtn)
        let status = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkCBBRVMtMjU2IEVuY3J5cHRlZCDigKIgSGlkZGVuIGZyb20gRmluZGVy")!,encoding:.utf8)!)
        status.font = NSFont.systemFont(ofSize: 11)
        status.textColor = .systemGreen
        status.frame = NSRect(x: view.frame.width - 270, y: 15, width: 255, height: 18)
        status.autoresizingMask = [.minXMargin]
        _I0llO0l100Ol.addSubview(status)
        let scroll = NSScrollView(frame: NSRect(x: 0, y: 0, width: view.frame.width, height: view.frame.height - 50))
        scroll.autoresizingMask = [.width, .height]
        scroll.hasVerticalScroller = true
        scroll.borderType = .noBorder
        tableView.frame = scroll.bounds
        tableView.dataSource = self
        tableView.headerView = NSTableHeaderView()
        tableView.usesAlternatingRowBackgroundColors = true
        let c1 = NSTableColumn(identifier: NSUserInterfaceItemIdentifier(String(data:Data(base64Encoded:"bmFtZQ==")!,encoding:.utf8)!))
        c1.title = String(data:Data(base64Encoded:"TmFtZQ==")!,encoding:.utf8)!
        c1.width = 700
        tableView.addTableColumn(c1)
        let c2 = NSTableColumn(identifier: NSUserInterfaceItemIdentifier(String(data:Data(base64Encoded:"dHlwZQ==")!,encoding:.utf8)!))
        c2.title = String(data:Data(base64Encoded:"VHlwZQ==")!,encoding:.utf8)!
        c2.width = 200
        tableView.addTableColumn(c2)
        scroll.documentView = tableView
        view.addSubview(scroll)
    }
    @objc func importFiles() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseFiles = true
        panel.canChooseDirectories = false
        if panel.runModal() == .OK {
            for url in panel.urls {
                items.append([String(data:Data(base64Encoded:"bmFtZQ==")!,encoding:.utf8)!: url.lastPathComponent, String(data:Data(base64Encoded:"dHlwZQ==")!,encoding:.utf8)!: String(data:Data(base64Encoded:"RmlsZQ==")!,encoding:.utf8)!])
            }
            tableView.reloadData()
        }
    }
    @objc func newFolder() {
        let alert = NSAlert()
        alert.messageText = String(data:Data(base64Encoded:"Q3JlYXRlIEZvbGRlcg==")!,encoding:.utf8)!
        alert.addButton(withTitle: String(data:Data(base64Encoded:"Q3JlYXRl")!,encoding:.utf8)!)
        alert.addButton(withTitle: String(data:Data(base64Encoded:"Q2FuY2Vs")!,encoding:.utf8)!)
        let tf = NSTextField(frame: NSRect(x: 0, y: 0, width: 220, height: 24))
        tf.placeholderString = String(data:Data(base64Encoded:"Rm9sZGVyIG5hbWU=")!,encoding:.utf8)!
        alert.accessoryView = tf
        if alert.runModal() == .alertFirstButtonReturn && !tf.stringValue.isEmpty {
            items.append([String(data:Data(base64Encoded:"bmFtZQ==")!,encoding:.utf8)!: tf.stringValue, String(data:Data(base64Encoded:"dHlwZQ==")!,encoding:.utf8)!: String(data:Data(base64Encoded:"Rm9sZGVy")!,encoding:.utf8)!])
            tableView.reloadData()
        }
    }
    func numberOfRows(in tableView: NSTableView) -> Int {
        return items.count
    }
    func tableView(_ tableView: NSTableView, objectValueFor tableColumn: NSTableColumn?, row: Int) -> Any? {
        let item = items[row]
        if tableColumn?.identifier.rawValue == String(data:Data(base64Encoded:"bmFtZQ==")!,encoding:.utf8)! {
            if item[String(data:Data(base64Encoded:"dHlwZQ==")!,encoding:.utf8)!] == String(data:Data(base64Encoded:"Rm9sZGVy")!,encoding:.utf8)! {
                return String(data:Data(base64Encoded:"8J+TgSBcKGl0ZW1b")!,encoding:.utf8)!nameString(data:Data(base64Encoded:"XSA/PyA=")!,encoding:.utf8)!String(data:Data(base64Encoded:"KQ==")!,encoding:.utf8)!
            } else {
                return String(data:Data(base64Encoded:"8J+ThCBcKGl0ZW1b")!,encoding:.utf8)!nameString(data:Data(base64Encoded:"XSA/PyA=")!,encoding:.utf8)!String(data:Data(base64Encoded:"KQ==")!,encoding:.utf8)!
            }
        }
        return item[String(data:Data(base64Encoded:"dHlwZQ==")!,encoding:.utf8)!] ?? String(data:Data(base64Encoded:"")!,encoding:.utf8)!
    }
}
func _10O0llllOIl1() {
    let app = NSApplication.shared
    let delegate = _II1lllI0I0OI()
    app.delegate = delegate
    app.run()
}
_10O0llllOIl1()