package go._internal.crypto.x509;
import go._internal.crypto.des.Des;
import go._internal.crypto.aes.Aes;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.utf16.Utf16;
import go._internal.fmt.Fmt;
import go._internal.bytes.Bytes;
import go._internal.encoding.asn1.Asn1;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.net.url.Url;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.encoding.hex.Hex;
import go._internal.crypto.cipher.Cipher;
import go._internal.io.Io;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.crypto.rsa.Rsa;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.sha1.Sha1;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.md5.Md5;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
function _oidFromNamedCurve(_curve:go._internal.crypto.elliptic.Elliptic_curve.Curve):{ var _0 : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier; var _1 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L542"
        {
            final __value__ = _curve;
            if (({
                final __t__ = __value__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.crypto.elliptic.Elliptic_p224.p224();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L544"
                return { _0 : go._internal.crypto.x509.X509__oidnamedcurvep224._oidNamedCurveP224, _1 : true };
            } else if (({
                final __t__ = __value__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.crypto.elliptic.Elliptic_p256.p256();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L546"
                return { _0 : go._internal.crypto.x509.X509__oidnamedcurvep256._oidNamedCurveP256, _1 : true };
            } else if (({
                final __t__ = __value__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.crypto.elliptic.Elliptic_p384.p384();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L548"
                return { _0 : go._internal.crypto.x509.X509__oidnamedcurvep384._oidNamedCurveP384, _1 : true };
            } else if (({
                final __t__ = __value__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.crypto.elliptic.Elliptic_p521.p521();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L550"
                return { _0 : go._internal.crypto.x509.X509__oidnamedcurvep521._oidNamedCurveP521, _1 : true };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L553"
        return { _0 : null, _1 : false };
    }
