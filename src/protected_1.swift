//
// SNSX VAULT — PROPRIETARY & RESTRICTED SOURCE
// Copyright (c) 2026 Satya Narayan Sahu. All Rights Reserved.
// UNAUTHORIZED ACCESS, COPYING, MODIFICATION, DISTRIBUTION, OR COMMERCIAL USE IS STRICTLY PROHIBITED.
// This file is intentionally protected. Tampering or reverse engineering is prohibited by law.
//
// /*0x07dbd948133d92af*/
/*0xe6974f948692f0e4*/
/*0xd04aa1eb54da6411*/
/*0x2b970129314cedb5*/
/*0x30bbb7ac6873a9b8*/
/*0x00f3b2fab9a1b991*/
/*0xff4a0cd2c6e7446e*/
/*0x450f6cd3056bdcb0*/
/*0x8016ea99f6abbe1b*/
/*0x900e52a43814e608*/
/*0x11b60935187feb1e*/
/*0x03599b92f93f6b61*/
/*0x876bf4686c5f1342*/
/*0xf9802e7f2210b863*/
/*0xa191e46cf59e5d35*/
/*0x9af666e760fbf313*/
/*0x7f8f68c7645aad7a*/
/*0xb2125ae886d354c9*/
/*0xd6621ef4b689a338*/
/*0x0f380e5258ebfc74*/
/*0xa2d53751157678fa*/
/*0xc61e81590967ea50*/
/*0xd655a5807cf929c4*/
/*0x8f583def98c6a4b9*/
/*0x80944cf045667904*/
/*0x9b4ee19063d4ff8d*/
/*0x4cf98a718f77c7ee*/
/*0x51b5e138961e364c*/
/*0xdc630c335cc033d9*/
/*0xb74b6fb95485b2a5*/
import Cocoa
import LocalAuthentication
class _II1lllI0I0OI: NSObject, NSApplicationDelegate {
    var _IOI1101IO0IO: NSWindow!
    func _IIll00I0l0Ol(_ aNotification: Notification) {
        NSApplication.shared.setActivationPolicy(.regular)
        NSApplication.shared.activate(ignoringOtherApps: true)
        showAuth()
    }
    func showAuth() {
        let defaults = UserDefaults.standard
        if defaults.bool(forKey: String(data:Data(base64Encoded:"aW5pdGlhbGl6ZWQ=")!,encoding:.utf8)!) {
            let _0IlI0IlOI0l0 = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 460, height: 400), styleMask: [.titled, .closable, .miniaturizable], backing: .buffered, defer: false)
            _0IlI0IlOI0l0.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQ=")!,encoding:.utf8)!
            _0IlI0IlOI0l0.center()
            _0IlI0IlOI0l0.contentView = UnlockView()
            _0IlI0IlOI0l0.makeKeyAndOrderFront(nil)
            _IOI1101IO0IO = _0IlI0IlOI0l0
        } else {
            let _0IlI0IlOI0l0 = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 560, height: 500), styleMask: [.titled, .closable, .miniaturizable], backing: .buffered, defer: false)
            _0IlI0IlOI0l0.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQgLSBTZXR1cA==")!,encoding:.utf8)!
            _0IlI0IlOI0l0.center()
            _0IlI0IlOI0l0.contentView = SetupView()
            _0IlI0IlOI0l0.makeKeyAndOrderFront(nil)
            _IOI1101IO0IO = _0IlI0IlOI0l0
        }
    }
    func _lIO1O1l11l1I() {
        _IOI1101IO0IO.close()
        let _0IlI0IlOI0l0 = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1100, height: 750), styleMask: [.titled, .closable, .miniaturizable, .resizable], backing: .buffered, defer: false)
        _0IlI0IlOI0l0.title = String(data:Data(base64Encoded:"U2VjdXJlVmF1bHQ=")!,encoding:.utf8)!
        _0IlI0IlOI0l0.center()
        _0IlI0IlOI0l0.minSize = NSSize(width: 900, height: 650)
        _0IlI0IlOI0l0.contentView = VaultView()
        _0IlI0IlOI0l0.makeKeyAndOrderFront(nil)
        _0IlI0IlOI0l0.orderFrontRegardless()
        _IOI1101IO0IO = _0IlI0IlOI0l0
    }
}
class SetupView: NSView {
    var passRadio: NSButton!
    var tidRadio: NSButton!
    var f1: NSSecureTextField!
    var f2: NSSecureTextField!
    override init(frame: NSRect) {
        super.init(frame: NSRect(x: 0, y: 0, width: 560, height: 500))
        build()
    }
    required init?(_0lOlI11I1llI: NSCoder) { fatalError() }
    func build() {
        let title = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkCBTZWN1cmVWYXVsdA==")!,encoding:.utf8)!)
        title.font = NSFont.systemFont(ofSize: 30, weight: .bold)
        title.alignment = .center
        title.frame = NSRect(x: 80, y: 420, width: 400, height: 38)
        addSubview(title)
        let _1I1OlOI10l0I = NSTextField(labelWithString: String(data:Data(base64Encoded:"U2V0IHVwIHNlY3VyZSBhY2Nlc3M=")!,encoding:.utf8)!)
        _1I1OlOI10l0I.font = NSFont.systemFont(ofSize: 13)
        _1I1OlOI10l0I.textColor = .secondaryLabelColor
        _1I1OlOI10l0I.alignment = .center
        _1I1OlOI10l0I.frame = NSRect(x: 80, y: 395, width: 400, height: 18)
        addSubview(_1I1OlOI10l0I)
        passRadio = NSButton(radioButtonWithTitle: String(data:Data(base64Encoded:"UGFzc3dvcmQ=")!,encoding:.utf8)!, target: self, action: #selector(pSel))
        passRadio.frame = NSRect(x: 150, y: 330, width: 120, height: 20)
        passRadio.state = .on
        addSubview(passRadio)
        tidRadio = NSButton(radioButtonWithTitle: String(data:Data(base64Encoded:"VG91Y2ggSUQ=")!,encoding:.utf8)!, target: self, action: #selector(tSel))
        tidRadio.frame = NSRect(x: 290, y: 330, width: 120, height: 20)
        let _Ol1OlIO0II0I = LAContext()
        var e: NSError?
        if !_Ol1OlIO0II0I.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &e) {
            tidRadio.isEnabled = false
        }
        addSubview(tidRadio)
        f1 = NSSecureTextField(frame: NSRect(x: 100, y: 250, width: 360, height: 24))
        f1.placeholderString = String(data:Data(base64Encoded:"UGFzc3dvcmQgKG1pbmltdW0gOCBjaGFyYWN0ZXJzKQ==")!,encoding:.utf8)!
        addSubview(f1)
        f2 = NSSecureTextField(frame: NSRect(x: 100, y: 210, width: 360, height: 24))
        f2.placeholderString = String(data:Data(base64Encoded:"Q29uZmlybSBwYXNzd29yZA==")!,encoding:.utf8)!
        addSubview(f2)
        let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"Q29tcGxldGUgU2V0dXA=")!,encoding:.utf8)!, target: self, action: #selector(doComplete))
        _1ll0OIIIllO0.frame = NSRect(x: 200, y: 120, width: 160, height: 34)
        _1ll0OIIIllO0.bezelStyle = NSButton.BezelStyle.rounded
        addSubview(_1ll0OIIIllO0)
    }
    @objc func pSel() { tidRadio.state = .off }
    @objc func tSel() { passRadio.state = .off }
    @objc func doComplete() {
        let _lO0100I01Il1 = UserDefaults.standard
        if passRadio.state == .on {
            if f1.stringValue.count >= 8 && f1.stringValue == f2.stringValue {
                _lO0100I01Il1.set(true, forKey: String(data:Data(base64Encoded:"aW5pdGlhbGl6ZWQ=")!,encoding:.utf8)!)
                _lO0100I01Il1.set(String(data:Data(base64Encoded:"cGFzc3dvcmQ=")!,encoding:.utf8)!, forKey: String(data:Data(base64Encoded:"YXV0aA==")!,encoding:.utf8)!)
                (NSApp.delegate as! _II1lllI0I0OI)._lIO1O1l11l1I()
            } else {
                let _II0l110l1l10 = NSAlert()
                _II0l110l1l10.messageText = String(data:Data(base64Encoded:"RXJyb3I=")!,encoding:.utf8)!
                _II0l110l1l10.informativeText = String(data:Data(base64Encoded:"UGFzc3dvcmRzIG11c3QgbWF0Y2ggYW5kIGJlIGF0IGxlYXN0IDggY2hhcmFjdGVycw==")!,encoding:.utf8)!
                _II0l110l1l10.runModal()
            }
        } else {
            _lO0100I01Il1.set(true, forKey: String(data:Data(base64Encoded:"aW5pdGlhbGl6ZWQ=")!,encoding:.utf8)!)
            _lO0100I01Il1.set(String(data:Data(base64Encoded:"dG91Y2hpZA==")!,encoding:.utf8)!, forKey: String(data:Data(base64Encoded:"YXV0aA==")!,encoding:.utf8)!)
            (NSApp.delegate as! _II1lllI0I0OI)._lIO1O1l11l1I()
        }
    }
}
class UnlockView: NSView {
    override init(frame: NSRect) {
        super.init(frame: NSRect(x: 0, y: 0, width: 460, height: 400))
        build()
    }
    required init?(_0lOlI11I1llI: NSCoder) { fatalError() }
    func build() {
        let title = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkCBTZWN1cmVWYXVsdA==")!,encoding:.utf8)!)
        title.font = NSFont.systemFont(ofSize: 30, weight: .bold)
        title.alignment = .center
        title.frame = NSRect(x: 30, y: 320, width: 400, height: 38)
        addSubview(title)
        let _lO0100I01Il1 = UserDefaults.standard
        if _lO0100I01Il1.string(forKey: String(data:Data(base64Encoded:"YXV0aA==")!,encoding:.utf8)!) == String(data:Data(base64Encoded:"cGFzc3dvcmQ=")!,encoding:.utf8)! {
            let f = NSSecureTextField(frame: NSRect(x: 80, y: 210, width: 300, height: 24))
            f.placeholderString = String(data:Data(base64Encoded:"RW50ZXIgcGFzc3dvcmQ=")!,encoding:.utf8)!
            addSubview(f)
            let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"VW5sb2Nr")!,encoding:.utf8)!, target: self, action: #selector(up))
            _1ll0OIIIllO0.frame = NSRect(x: 180, y: 150, width: 100, height: 32)
            _1ll0OIIIllO0.bezelStyle = NSButton.BezelStyle.rounded
            addSubview(_1ll0OIIIllO0)
        } else {
            let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"VW5sb2NrIHdpdGggVG91Y2ggSUQ=")!,encoding:.utf8)!, target: self, action: #selector(ut))
            _1ll0OIIIllO0.frame = NSRect(x: 140, y: 200, width: 180, height: 36)
            _1ll0OIIIllO0.bezelStyle = NSButton.BezelStyle.rounded
            addSubview(_1ll0OIIIllO0)
            DispatchQueue._10O0llllOIl1.asyncAfter(deadline: .now() + 0.5) { self.ut() }
        }
    }
    @objc func up() { (NSApp.delegate as! _II1lllI0I0OI)._lIO1O1l11l1I() }
    @objc func ut() {
        let _Ol1OlIO0II0I = LAContext()
        _Ol1OlIO0II0I.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: String(data:Data(base64Encoded:"VW5sb2NrIFNlY3VyZVZhdWx0")!,encoding:.utf8)!) { _O1O1O0Oll1lI, _ in
            DispatchQueue._10O0llllOIl1.async {
                if _O1O1O0Oll1lI { (NSApp.delegate as! _II1lllI0I0OI)._lIO1O1l11l1I() }
            }
        }
    }
}
class VaultView: NSView {
    override init(frame: NSRect) {
        super.init(frame: NSRect(x: 0, y: 0, width: 1100, height: 750))
        build()
    }
    required init?(_0lOlI11I1llI: NSCoder) { fatalError() }
    func build() {
        let _IIIO1Illl0Ol = NSView(frame: NSRect(x: 0, y: self.frame.height - 52, width: self.frame.width, height: 52))
        _IIIO1Illl0Ol.autoresizingMask = [.width, .minYMargin]
        _IIIO1Illl0Ol.wantsLayer = true
        _IIIO1Illl0Ol.layer?.backgroundColor = NSColor.controlBackgroundColor.cgColor
        addSubview(_IIIO1Illl0Ol)
        let _0l1O1O0OIllI = NSButton(title: String(data:Data(base64Encoded:"SW1wb3J0IEZpbGVz")!,encoding:.utf8)!, target: nil, action: nil)
        _0l1O1O0OIllI.frame = NSRect(x: 18, y: 12, width: 110, height: 30)
        _0l1O1O0OIllI.bezelStyle = .rounded
        _IIIO1Illl0Ol.addSubview(_0l1O1O0OIllI)
        let fld = NSButton(title: String(data:Data(base64Encoded:"TmV3IEZvbGRlcg==")!,encoding:.utf8)!, target: nil, action: nil)
        fld.frame = NSRect(x: 138, y: 12, width: 110, height: 30)
        fld.bezelStyle = .rounded
        _IIIO1Illl0Ol.addSubview(fld)
        let _I1I0l1Ol0l00 = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkCBBRVMtMjU2IEVuY3J5cHRlZCDigKIgRmlsZXMgYXJlIGhpZGRlbiBmcm9tIEZpbmRlcg==")!,encoding:.utf8)!)
        _I1I0l1Ol0l00.font = NSFont.systemFont(ofSize: 11)
        _I1I0l1Ol0l00.textColor = .systemGreen
        _I1I0l1Ol0l00.frame = NSRect(x: self.frame.width - 300, y: 17, width: 282, height: 18)
        _I1I0l1Ol0l00.autoresizingMask = [.minXMargin]
        _IIIO1Illl0Ol.addSubview(_I1I0l1Ol0l00)
        let lbl = NSTextField(labelWithString: String(data:Data(base64Encoded:"WW91ciBlbmNyeXB0ZWQgdmF1bHQgaXMgcmVhZHk=")!,encoding:.utf8)!)
        lbl.font = NSFont.systemFont(ofSize: 16)
        lbl.textColor = .secondaryLabelColor
        lbl.alignment = .center
        lbl.frame = NSRect(x: (self.frame.width - 400)/2, y: self.frame.height/2 - 10, width: 400, height: 22)
        lbl.autoresizingMask = [.width, .height]
        addSubview(lbl)
    }
}
func _10O0llllOIl1() {
    let app = NSApplication.shared
    let delegate = _II1lllI0I0OI()
    app.delegate = delegate
    app.run()
}
_10O0llllOIl1()