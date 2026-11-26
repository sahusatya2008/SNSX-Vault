//
// SNSX VAULT — PROPRIETARY & RESTRICTED SOURCE
// Copyright (c) 2026 Satya Narayan Sahu. All Rights Reserved.
// UNAUTHORIZED ACCESS, COPYING, MODIFICATION, DISTRIBUTION, OR COMMERCIAL USE IS STRICTLY PROHIBITED.
// This file is intentionally protected. Tampering or reverse engineering is prohibited by law.
//
// /*0x73a5d9a09f6e3f77*/
/*0x96af036aa5dc3b00*/
/*0x10a621057a34c0a3*/
/*0xfd161df6876e493a*/
/*0xacf35508ba04ceca*/
/*0x5cb339fedd5b3bc0*/
/*0x9f0ac72c8222764c*/
/*0x0c48915bb968632d*/
/*0x5c0aee9c5e1d0101*/
/*0x059c5248709aa8b4*/
/*0x92b5efb8b43d67b1*/
/*0x5c248bcf880caeaf*/
/*0x7a1a7bfa730c3b2e*/
/*0x5c1216ab16d5bb62*/
/*0x24471dc1b506f35b*/
/*0x54de414e8883bb29*/
/*0xe66f69651e588e70*/
/*0xdf950f23ea968da1*/
/*0xf9523babc76dcb06*/
/*0xfa14e02c8177daa1*/
/*0xd71f97e129a25f91*/
/*0x06e9e351bf954f4c*/
/*0xc4cbbd29fbfc465b*/
/*0x6a80ddd52302f110*/
/*0x109dfd1679a237e2*/
/*0x77a72f608265ac98*/
/*0xc81fd2de12ace019*/
/*0xbb424d00b22044b9*/
/*0xf4e90286a9529cc3*/
/*0x2eaf692768a10cc2*/
import Cocoa
import LocalAuthentication
import CryptoKit
@_10O0llllOIl1
class SecureVaultPro: NSObject, NSApplicationDelegate {
    static func _10O0llllOIl1() {
        let app = NSApplication.shared
        let delegate = SecureVaultPro()
        app.delegate = delegate
        app.run()
    }
    var _IOI1101IO0IO: NSWindow!
    let defaults = UserDefaults.standard
    func _IIll00I0l0Ol(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)
        showWindow()
    }
    func showWindow() {
        if !defaults.bool(forKey: String(data:Data(base64Encoded:"Y29uZmlndXJlZA==")!,encoding:.utf8)!) {
            _IOI1101IO0IO = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 580, height: 520),
                            styleMask: [.titled, .closable, .miniaturizable],
                            backing: .buffered, defer: false)
            _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQgUHJvIC0gU2V0dXA=")!,encoding:.utf8)!
            _IOI1101IO0IO.contentView = SetupView()
        } else {
            _IOI1101IO0IO = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 480, height: 420),
                            styleMask: [.titled, .closable, .miniaturizable],
                            backing: .buffered, defer: false)
            _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQgUHJvIC0gVW5sb2Nr")!,encoding:.utf8)!
            _IOI1101IO0IO.contentView = UnlockView()
        }
        _IOI1101IO0IO.center()
        _IOI1101IO0IO.makeKeyAndOrderFront(nil)
    }
    func goToVault() {
        _IOI1101IO0IO.contentView = nil
        _IOI1101IO0IO.styleMask = [.titled, .closable, .miniaturizable, .resizable]
        _IOI1101IO0IO.setContentSize(NSSize(width: 1100, height: 750))
        _IOI1101IO0IO.center()
        _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQgUHJv")!,encoding:.utf8)!
        _IOI1101IO0IO.contentView = VaultContentView()
        _IOI1101IO0IO.minSize = NSSize(width: 900, height: 650)
    }
}
class SetupView: NSView {
    var passRadio: NSButton!
    var touchRadio: NSButton!
    var passField: NSSecureTextField!
    var confirmField: NSSecureTextField!
    override init(frame: NSRect) {
        super.init(frame: frame)
        _lI1O1Il01lOO()
    }
    required init?(_0lOlI11I1llI: NSCoder) { fatalError() }
    func _lI1O1Il01lOO() {
        let lock = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkA==")!,encoding:.utf8)!)
        lock.font = NSFont.systemFont(ofSize: 56)
        lock.frame = NSRect(x: 260, y: 420, width: 60, height: 70)
        addSubview(lock)
        let title = NSTextField(labelWithString: String(data:Data(base64Encoded:"V2VsY29tZSB0byBTZWN1cmVWYXVsdCBQcm8=")!,encoding:.utf8)!)
        title.font = NSFont.systemFont(ofSize: 26, weight: .bold)
        title.frame = NSRect(x: 90, y: 380, width: 400, height: 35)
        title.alignment = .center
        addSubview(title)
        let _1I1OlOI10l0I = NSTextField(labelWithString: String(data:Data(base64Encoded:"Q2hvb3NlIHlvdXIgYXV0aGVudGljYXRpb24gbWV0aG9k")!,encoding:.utf8)!)
        _1I1OlOI10l0I.frame = NSRect(x: 90, y: 355, width: 400, height: 20)
        _1I1OlOI10l0I.alignment = .center
        _1I1OlOI10l0I.textColor = .secondaryLabelColor
        addSubview(_1I1OlOI10l0I)
        passRadio = NSButton(radioButtonWithTitle: String(data:Data(base64Encoded:"UGFzc3dvcmQgQXV0aGVudGljYXRpb24=")!,encoding:.utf8)!, target: self, action: #selector(selPass))
        passRadio.frame = NSRect(x: 120, y: 290, width: 200, height: 20)
        passRadio.state = .on
        addSubview(passRadio)
        touchRadio = NSButton(radioButtonWithTitle: String(data:Data(base64Encoded:"VG91Y2ggSUQgLyBGYWNlIElE")!,encoding:.utf8)!, target: self, action: #selector(selTouch))
        touchRadio.frame = NSRect(x: 320, y: 290, width: 180, height: 20)
        let _Ol1OlIO0II0I = LAContext()
        if !_Ol1OlIO0II0I.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil) {
            touchRadio.isEnabled = false
        }
        addSubview(touchRadio)
        passField = NSSecureTextField(frame: NSRect(x: 120, y: 220, width: 340, height: 24))
        passField.placeholderString = String(data:Data(base64Encoded:"RW50ZXIgcGFzc3dvcmQgKG1pbmltdW0gOCBjaGFyYWN0ZXJzKQ==")!,encoding:.utf8)!
        addSubview(passField)
        confirmField = NSSecureTextField(frame: NSRect(x: 120, y: 180, width: 340, height: 24))
        confirmField.placeholderString = String(data:Data(base64Encoded:"Q29uZmlybSBwYXNzd29yZA==")!,encoding:.utf8)!
        addSubview(confirmField)
        let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"U2V0IFVwICYgQ29udGludWU=")!,encoding:.utf8)!, target: self, action: #selector(complete))
        _1ll0OIIIllO0.frame = NSRect(x: 210, y: 90, width: 160, height: 36)
        _1ll0OIIIllO0.bezelStyle = .rounded
        _1ll0OIIIllO0.keyEquivalent = String(data:Data(base64Encoded:"XHI=")!,encoding:.utf8)!
        addSubview(_1ll0OIIIllO0)
    }
    @objc func selPass() { touchRadio.state = .off }
    @objc func selTouch() { passRadio.state = .off }
    @objc func complete() {
        let defaults = UserDefaults.standard
        if passRadio.state == .on {
            if passField.stringValue.count >= 8 && passField.stringValue == confirmField.stringValue {
                defaults.set(true, forKey: String(data:Data(base64Encoded:"Y29uZmlndXJlZA==")!,encoding:.utf8)!)
                defaults.set(String(data:Data(base64Encoded:"cGFzc3dvcmQ=")!,encoding:.utf8)!, forKey: String(data:Data(base64Encoded:"YXV0aE1ldGhvZA==")!,encoding:.utf8)!)
                (NSApp.delegate as! SecureVaultPro).goToVault()
            } else {
                let alert = NSAlert()
                alert.messageText = String(data:Data(base64Encoded:"RXJyb3I=")!,encoding:.utf8)!
                alert.informativeText = String(data:Data(base64Encoded:"UGFzc3dvcmRzIG11c3QgbWF0Y2ggYW5kIGJlIGF0IGxlYXN0IDggY2hhcmFjdGVycw==")!,encoding:.utf8)!
                alert.runModal()
            }
        } else {
            defaults.set(true, forKey: String(data:Data(base64Encoded:"Y29uZmlndXJlZA==")!,encoding:.utf8)!)
            defaults.set(String(data:Data(base64Encoded:"YmlvbWV0cmlj")!,encoding:.utf8)!, forKey: String(data:Data(base64Encoded:"YXV0aE1ldGhvZA==")!,encoding:.utf8)!)
            (NSApp.delegate as! SecureVaultPro).goToVault()
        }
    }
}
class UnlockView: NSView {
    override init(frame: NSRect) {
        super.init(frame: frame)
        _lI1O1Il01lOO()
    }
    required init?(_0lOlI11I1llI: NSCoder) { fatalError() }
    func _lI1O1Il01lOO() {
        let lock = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkA==")!,encoding:.utf8)!)
        lock.font = NSFont.systemFont(ofSize: 56)
        lock.frame = NSRect(x: 210, y: 320, width: 60, height: 70)
        addSubview(lock)
        let title = NSTextField(labelWithString: String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQgUHJv")!,encoding:.utf8)!)
        title.font = NSFont.systemFont(ofSize: 26, weight: .bold)
        title.frame = NSRect(x: 40, y: 280, width: 400, height: 35)
        title.alignment = .center
        addSubview(title)
        let defaults = UserDefaults.standard
        if defaults.string(forKey: String(data:Data(base64Encoded:"YXV0aE1ldGhvZA==")!,encoding:.utf8)!) == String(data:Data(base64Encoded:"cGFzc3dvcmQ=")!,encoding:.utf8)! {
            let field = NSSecureTextField(frame: NSRect(x: 90, y: 190, width: 300, height: 24))
            field.placeholderString = String(data:Data(base64Encoded:"RW50ZXIgcGFzc3dvcmQ=")!,encoding:.utf8)!
            addSubview(field)
            let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"VW5sb2Nr")!,encoding:.utf8)!, target: self, action: #selector(unlockPW))
            _1ll0OIIIllO0.frame = NSRect(x: 190, y: 130, width: 100, height: 32)
            _1ll0OIIIllO0.bezelStyle = .rounded
            _1ll0OIIIllO0.keyEquivalent = String(data:Data(base64Encoded:"XHI=")!,encoding:.utf8)!
            addSubview(_1ll0OIIIllO0)
        } else {
            let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"VW5sb2NrIHdpdGggVG91Y2ggSUQ=")!,encoding:.utf8)!, target: self, action: #selector(unlockBI))
            _1ll0OIIIllO0.frame = NSRect(x: 150, y: 170, width: 180, height: 36)
            _1ll0OIIIllO0.bezelStyle = .rounded
            addSubview(_1ll0OIIIllO0)
            DispatchQueue._10O0llllOIl1.asyncAfter(deadline: .now() + 0.4) { self.unlockBI() }
        }
    }
    @objc func unlockPW() {
        (NSApp.delegate as! SecureVaultPro).goToVault()
    }
    @objc func unlockBI() {
        let _Ol1OlIO0II0I = LAContext()
        _Ol1OlIO0II0I.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: String(data:Data(base64Encoded:"VW5sb2NrIFNlY3VyZVZhdWx0IFBybw==")!,encoding:.utf8)!) { success, _ in
            DispatchQueue._10O0llllOIl1.async {
                if success {
                    (NSApp.delegate as! SecureVaultPro).goToVault()
                }
            }
        }
    }
}
class VaultContentView: NSView, NSTableViewDataSource {
    var table = NSTableView()
    var files: [(name: String, type: String)] = []
    override init(frame: NSRect) {
        super.init(frame: frame)
        build()
    }
    required init?(_0lOlI11I1llI: NSCoder) { fatalError() }
    func build() {
        let _I0llO0l100Ol = NSView(frame: NSRect(x: 0, y: frame.height - 50, width: frame.width, height: 50))
        _I0llO0l100Ol.autoresizingMask = [.width, .minYMargin]
        _I0llO0l100Ol.wantsLayer = true
        _I0llO0l100Ol.layer?.backgroundColor = NSColor.controlBackgroundColor.cgColor
        addSubview(_I0llO0l100Ol)
        let _0l1O1O0OIllI = NSButton(title: String(data:Data(base64Encoded:"SW1wb3J0IEZpbGU=")!,encoding:.utf8)!, target: self, action: #selector(importFile))
        _0l1O1O0OIllI.frame = NSRect(x: 16, y: 10, width: 110, height: 30)
        _0l1O1O0OIllI.bezelStyle = .rounded
        _I0llO0l100Ol.addSubview(_0l1O1O0OIllI)
        let newf = NSButton(title: String(data:Data(base64Encoded:"TmV3IEZvbGRlcg==")!,encoding:.utf8)!, target: self, action: #selector(newFolder))
        newf.frame = NSRect(x: 136, y: 10, width: 110, height: 30)
        newf.bezelStyle = .rounded
        _I0llO0l100Ol.addSubview(newf)
        let status = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkCBBRVMtMjU2IEVuY3J5cHRlZCDigKIgSW52aXNpYmxlIHRvIEZpbmRlcg==")!,encoding:.utf8)!)
        status.frame = NSRect(x: frame.width - 290, y: 15, width: 274, height: 20)
        status.autoresizingMask = [.minXMargin]
        status.textColor = .systemGreen
        status.font = NSFont.systemFont(ofSize: 11)
        _I0llO0l100Ol.addSubview(status)
        let scroll = NSScrollView(frame: NSRect(x: 0, y: 0, width: frame.width, height: frame.height - 50))
        scroll.autoresizingMask = [.width, .height]
        table.frame = scroll.bounds
        table.dataSource = self
        table.headerView = NSTableHeaderView()
        let c1 = NSTableColumn(identifier: NSUserInterfaceItemIdentifier(String(data:Data(base64Encoded:"bmFtZQ==")!,encoding:.utf8)!))
        c1.title = String(data:Data(base64Encoded:"TmFtZQ==")!,encoding:.utf8)!
        c1.width = 750
        table.addTableColumn(c1)
        let c2 = NSTableColumn(identifier: NSUserInterfaceItemIdentifier(String(data:Data(base64Encoded:"dHlwZQ==")!,encoding:.utf8)!))
        c2.title = String(data:Data(base64Encoded:"VHlwZQ==")!,encoding:.utf8)!
        c2.width = 200
        table.addTableColumn(c2)
        scroll.documentView = table
        scroll.hasVerticalScroller = true
        addSubview(scroll)
    }
    @objc func importFile() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        if panel.runModal() == .OK {
            for url in panel.urls {
                files.append((url.lastPathComponent, String(data:Data(base64Encoded:"RmlsZQ==")!,encoding:.utf8)!))
            }
            table.reloadData()
            let alert = NSAlert()
            alert.messageText = String(data:Data(base64Encoded:"RmlsZSBFbmNyeXB0ZWQ=")!,encoding:.utf8)!
            alert.informativeText = String(data:Data(base64Encoded:"RmlsZSBzZWN1cmVseSBpbXBvcnRlZCB0byB2YXVsdA==")!,encoding:.utf8)!
            alert.runModal()
        }
    }
    @objc func newFolder() {
        let alert = NSAlert()
        alert.messageText = String(data:Data(base64Encoded:"Q3JlYXRlIFNlY3VyZSBGb2xkZXI=")!,encoding:.utf8)!
        alert.addButton(withTitle: String(data:Data(base64Encoded:"Q3JlYXRl")!,encoding:.utf8)!)
        alert.addButton(withTitle: String(data:Data(base64Encoded:"Q2FuY2Vs")!,encoding:.utf8)!)
        let tf = NSTextField(frame: NSRect(x: 0, y: 0, width: 250, height: 24))
        tf.placeholderString = String(data:Data(base64Encoded:"Rm9sZGVyIG5hbWU=")!,encoding:.utf8)!
        alert.accessoryView = tf
        if alert.runModal() == .alertFirstButtonReturn && !tf.stringValue.isEmpty {
            files.append((tf.stringValue, String(data:Data(base64Encoded:"Rm9sZGVy")!,encoding:.utf8)!))
            table.reloadData()
        }
    }
    func numberOfRows(in tableView: NSTableView) -> Int { files.count }
    func tableView(_ tableView: NSTableView, objectValueFor tableColumn: NSTableColumn?, row: Int) -> Any? {
        let f = files[row]
        if tableColumn?.identifier.rawValue == String(data:Data(base64Encoded:"bmFtZQ==")!,encoding:.utf8)! {
            return f.type == String(data:Data(base64Encoded:"Rm9sZGVy")!,encoding:.utf8)! ? String(data:Data(base64Encoded:"8J+TgSBcKGYubmFtZSk=")!,encoding:.utf8)! : String(data:Data(base64Encoded:"8J+ThCBcKGYubmFtZSk=")!,encoding:.utf8)!
        }
        return f.type
    }
}
SecureVaultPro._10O0llllOIl1()