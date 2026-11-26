//
// SNSX VAULT — PROPRIETARY & RESTRICTED SOURCE
// Copyright (c) 2026 Satya Narayan Sahu. All Rights Reserved.
// UNAUTHORIZED ACCESS, COPYING, MODIFICATION, DISTRIBUTION, OR COMMERCIAL USE IS STRICTLY PROHIBITED.
// This file is intentionally protected. Tampering or reverse engineering is prohibited by law.
//
// /*0xe9c3f5a77334446a*/
/*0x4cb7c637c86ab6d7*/
/*0x57ab63b39e8a88f6*/
/*0xb7e6524942ae1348*/
/*0xf0bdc42ad280b250*/
/*0xea7178c3f95fb725*/
/*0xaf4391e72ad3a970*/
/*0xc428f5f95fde9eb4*/
/*0x153599937dd1ab8b*/
/*0x0d85e83341c17fc8*/
/*0x1a50b5a52e3b0395*/
/*0x9e589d75a0e03cd1*/
/*0x62011affdffc0a7c*/
/*0x308dbf81296e8d99*/
/*0xb9b52f78b2843822*/
/*0xf8bbb8d05111cf8e*/
/*0x221887f0ac596bef*/
/*0x85d912b8465ed295*/
/*0x5d954b93b07507c3*/
/*0xaae00a803d1ac574*/
/*0x6612e169c361e048*/
/*0x543686a620c7b76a*/
/*0xa97b3decc3ce3234*/
/*0xeca80509f4aef609*/
/*0x4670492338a40c0d*/
/*0x474b8f62e88148bc*/
/*0xcb6ce1ad4c090de5*/
/*0x25adbfa83f65ddbd*/
/*0xdca9ceb1d349dd1b*/
/*0xf3c23365370fa15d*/
import Cocoa
import LocalAuthentication
class _II1lllI0I0OI: NSObject, NSApplicationDelegate {
    var _IOI1101IO0IO: NSWindow!
    func _IIll00I0l0Ol(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)
        _O01IlO11ll1I()
    }
    func _O01IlO11ll1I() {
        _IOI1101IO0IO = NSWindow(contentRect: NSRect(x:0,y:0,width:560,height:460),
                          styleMask:[.titled,.closable,.miniaturizable], backing:.buffered, defer:false)
        _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U05TWCBWYXVsdA==")!,encoding:.utf8)!
        _IOI1101IO0IO.center()
        let _00I1II0O00lI = NSView(frame: NSRect(x:0,y:0,width:560,height:460))
        _IOI1101IO0IO.contentView = _00I1II0O00lI
        let _OII11lIl0IIO = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkA==")!,encoding:.utf8)!)
        _OII11lIl0IIO.font = NSFont.systemFont(ofSize: 52)
        _OII11lIl0IIO.alignment = .center
        _OII11lIl0IIO.frame = NSRect(x:230,y:360,width:100,height:60)
        _00I1II0O00lI.addSubview(_OII11lIl0IIO)
        let _IOO0O010II01 = NSTextField(labelWithString: String(data:Data(base64Encoded:"U05TWCBWYXVsdA==")!,encoding:.utf8)!)
        _IOO0O010II01.font = NSFont.boldSystemFont(ofSize: 34)
        _IOO0O010II01.alignment = .center
        _IOO0O010II01.frame = NSRect(x:80,y:315,width:400,height:42)
        _00I1II0O00lI.addSubview(_IOO0O010II01)
        let _1I1OlOI10l0I = NSTextField(labelWithString: String(data:Data(base64Encoded:"U2VjdXJlIEVuY3J5cHRlZCBTdG9yYWdlIOKAoiBUb3VjaCBJRCAvIFBhc3N3b3Jk")!,encoding:.utf8)!)
        _1I1OlOI10l0I.font = NSFont.systemFont(ofSize: 13)
        _1I1OlOI10l0I.textColor = .secondaryLabelColor
        _1I1OlOI10l0I.alignment = .center
        _1I1OlOI10l0I.frame = NSRect(x:80,y:292,width:400,height:18)
        _00I1II0O00lI.addSubview(_1I1OlOI10l0I)
        let _100ll1l00I01 = NSTextField(labelWithString: String(data:Data(base64Encoded:"Q29udHJvbGVkIGJ5IFNhdHlhIE5hcmF5YW4gU2FodQ==")!,encoding:.utf8)!)
        _100ll1l00I01.font = NSFont.systemFont(ofSize: 11, weight: .medium)
        _100ll1l00I01.textColor = NSColor.secondaryLabelColor
        _100ll1l00I01.alignment = .center
        _100ll1l00I01.frame = NSRect(x:80,y:20,width:400,height:16)
        _00I1II0O00lI.addSubview(_100ll1l00I01)
        let _1ll0OIIIllO0 = NSButton(title: String(data:Data(base64Encoded:"VW5sb2NrIFZhdWx0")!,encoding:.utf8)!, target: self, action: #selector(_I01010lIIl1I))
        _1ll0OIIIllO0.frame = NSRect(x:210,y:170,width:140,height:36)
        _1ll0OIIIllO0.bezelStyle = .rounded
        _00I1II0O00lI.addSubview(_1ll0OIIIllO0)
        _IOI1101IO0IO.makeKeyAndOrderFront(nil)
    }
    @objc func _I01010lIIl1I() {
        let _Ol1OlIO0II0I = LAContext()
        var _IllOOOlOIlOI: NSError?
        if _Ol1OlIO0II0I.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &_IllOOOlOIlOI) {
            _Ol1OlIO0II0I.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: String(data:Data(base64Encoded:"VW5sb2NrIFNOU1ggVmF1bHQ=")!,encoding:.utf8)!) { _O1O1O0Oll1lI, _ in
                DispatchQueue._10O0llllOIl1.async { if _O1O1O0Oll1lI { self._lIO1O1l11l1I() } }
            }
        } else {
            self._lIO1O1l11l1I()
        }
    }
    @objc func _lIO1O1l11l1I() {
        _IOI1101IO0IO.contentView = _0l0llOO10l1I(frame: NSRect(x:0,y:0,width:980,height:680))
        _IOI1101IO0IO.setFrame(NSRect(x:0,y:0,width:980,height:680), display: true)
        _IOI1101IO0IO.center()
        _IOI1101IO0IO.styleMask.insert(.resizable)
        _IOI1101IO0IO.minSize = NSSize(width: 800, height: 560)
        _IOI1101IO0IO.title = String(data:Data(base64Encoded:"U05TWCBWYXVsdCDigJQgU2VjdXJlIFN0b3JhZ2U=")!,encoding:.utf8)!
    }
}
class _0l0llOO10l1I: NSView {
    override init(frame _O0O0IIIl0I10: NSRect) { super.init(frame: _O0O0IIIl0I10); _lI1O1Il01lOO() }
    required init?(_0lOlI11I1llI: NSCoder) { super.init(_0lOlI11I1llI: _0lOlI11I1llI); _lI1O1Il01lOO() }
    func _lI1O1Il01lOO() {
        wantsLayer = true
        let _I0llO0l100Ol = NSView(frame: NSRect(x:0,y:bounds.height-56,width:bounds.width,height:56))
        _I0llO0l100Ol.autoresizingMask = [.width,.minYMargin]
        _I0llO0l100Ol.wantsLayer = true
        _I0llO0l100Ol.layer?.backgroundColor = NSColor.windowBackgroundColor.cgColor
        addSubview(_I0llO0l100Ol)
        let _0l1O1O0OIllI = NSButton(title: String(data:Data(base64Encoded:"SW1wb3J0IEZpbGVz")!,encoding:.utf8)!, target: nil, action: nil)
        _0l1O1O0OIllI.frame = NSRect(x:18,y:13,width:110,height:30); _0l1O1O0OIllI.bezelStyle = .rounded; _I0llO0l100Ol.addSubview(_0l1O1O0OIllI)
        let _1I00l0lIIIlI = NSButton(title: String(data:Data(base64Encoded:"TmV3IEZvbGRlcg==")!,encoding:.utf8)!, target: nil, action: nil)
        _1I00l0lIIIlI.frame = NSRect(x:136,y:13,width:110,height:30); _1I00l0lIIIlI.bezelStyle = .rounded; _I0llO0l100Ol.addSubview(_1I00l0lIIIlI)
        let _I1I0l1Ol0l00 = NSTextField(labelWithString: String(data:Data(base64Encoded:"8J+UkiBBRVMtMjU2IEVuY3J5cHRlZCDigKIgSGlkZGVuIGZyb20gRmluZGVy")!,encoding:.utf8)!)
        _I1I0l1Ol0l00.font = NSFont.systemFont(ofSize: 11)
        _I1I0l1Ol0l00.textColor = .systemGreen
        _I1I0l1Ol0l00.frame = NSRect(x:bounds.width-290,y:19,width:275,height:16)
        _I1I0l1Ol0l00.autoresizingMask = [.minXMargin]
        _I0llO0l100Ol.addSubview(_I1I0l1Ol0l00)
        let _100ll1l00I01 = NSTextField(labelWithString: String(data:Data(base64Encoded:"Q29udHJvbGVkIGJ5IFNhdHlhIE5hcmF5YW4gU2FodQ==")!,encoding:.utf8)!)
        _100ll1l00I01.font = NSFont.systemFont(ofSize: 10)
        _100ll1l00I01.textColor = .tertiaryLabelColor
        _100ll1l00I01.alignment = .center
        _100ll1l00I01.frame = NSRect(x:(bounds.width-300)/2, y:8, width:300, height:14)
        _100ll1l00I01.autoresizingMask = [.width, .maxYMargin]
        addSubview(_100ll1l00I01)
        let _OlOOlIIO1OOO = NSTextField(labelWithString: String(data:Data(base64Encoded:"VmF1bHQgaXMgbG9ja2VkIGJlaGluZCBhdXRoZW50aWNhdGlvbi5cbkVuY3J5cHRlZCBpdGVtcyByZW1haW4gaGlkZGVuIGZyb20gRmluZGVyLg==")!,encoding:.utf8)!)
        _OlOOlIIO1OOO.font = NSFont.systemFont(ofSize: 14)
        _OlOOlIIO1OOO.textColor = .secondaryLabelColor
        _OlOOlIIO1OOO.alignment = .center
        _OlOOlIIO1OOO.frame = NSRect(x:(bounds.width-500)/2, y:bounds.height/2-20, width:500, height:40)
        _OlOOlIIO1OOO.autoresizingMask = [.minXMargin,.maxXMargin,.minYMargin,.maxYMargin]
        addSubview(_OlOOlIIO1OOO)
    }
}
let app = NSApplication.shared
let delegate = _II1lllI0I0OI()
app.delegate = delegate
app.run()