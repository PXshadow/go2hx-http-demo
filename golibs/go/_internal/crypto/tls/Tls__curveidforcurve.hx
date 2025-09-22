package go._internal.crypto.tls;
import go._internal.internal.cpu.Cpu;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.fmt.Fmt;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.crypto.rsa.Rsa;
import go._internal.io.Io;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.rc4.Rc4;
import go._internal.crypto.des.Des;
import go._internal.crypto.cipher.Cipher;
import go._internal.crypto.aes.Aes;
import go._internal.crypto.sha1.Sha1;
import go._internal.crypto.hmac.Hmac;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.internal.boring.Boring;
import _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305;
import go._internal.container.list.List;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.bytes.Bytes;
import go._internal.crypto.md5.Md5;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.crypto.sha512.Sha512;
import go._internal.context.Context;
import go._internal.os.Os;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.x509.X509;
import go._internal.runtime.Runtime;
import _internal.golangdotorg.x.crypto.hkdf.Hkdf;
import go._internal.crypto.rand.Rand;
import go._internal.time.Time;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte;
function _curveIDForCurve(_curve:go._internal.crypto.ecdh.Ecdh_curve.Curve):{ var _0 : go._internal.crypto.tls.Tls_curveid.CurveID; var _1 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L147"
        {
            final __value__ = _curve;
            if (({
                final __t__ = __value__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.crypto.ecdh.Ecdh_x25519.x25519();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L149"
                return { _0 : (29 : go._internal.crypto.tls.Tls_curveid.CurveID), _1 : true };
            } else if (({
                final __t__ = __value__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.crypto.ecdh.Ecdh_p256.p256();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L151"
                return { _0 : (23 : go._internal.crypto.tls.Tls_curveid.CurveID), _1 : true };
            } else if (({
                final __t__ = __value__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.crypto.ecdh.Ecdh_p384.p384();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L153"
                return { _0 : (24 : go._internal.crypto.tls.Tls_curveid.CurveID), _1 : true };
            } else if (({
                final __t__ = __value__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.crypto.ecdh.Ecdh_p521.p521();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L155"
                return { _0 : (25 : go._internal.crypto.tls.Tls_curveid.CurveID), _1 : true };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L157"
                return { _0 : (0 : go._internal.crypto.tls.Tls_curveid.CurveID), _1 : false };
            };
        };
    }
