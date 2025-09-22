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
function _quicError(_err:go.Error):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L301"
        if (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L302"
            return (null : go.Error);
        };
        var _ae:go._internal.crypto.tls.Tls_alerterror.AlertError = ((0 : go.GoUInt8) : go._internal.crypto.tls.Tls_alerterror.AlertError), _ae__pointer__ = go.Go.pointer(_ae);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L305"
        if (go._internal.errors.Errors_as.as(_err, new go.AnyInterface(_ae__pointer__, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_alerterrordotalerterror.__type__godot_internaldotcryptodottlsdotTls_alerterrordotAlertError }))))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L306"
            return _err;
        };
        var _a:go._internal.crypto.tls.Tls_t_alert.T_alert = ((0 : go.GoUInt8) : go._internal.crypto.tls.Tls_t_alert.T_alert), _a__pointer__ = go.Go.pointer(_a);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L309"
        if (!go._internal.errors.Errors_as.as(_err, new go.AnyInterface(_a__pointer__, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert }))))) {
            _a = (80 : go._internal.crypto.tls.Tls_t_alert.T_alert);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L314"
        return go._internal.fmt.Fmt_errorf.errorf(("%w%.0w" : go.GoString), ({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), new go.AnyInterface(go.Go.asInterface((_a : go._internal.crypto.tls.Tls_alerterror.AlertError), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_alerterrordotalerterror.__type__godot_internaldotcryptodottlsdotTls_alerterrordotAlertError), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_alerterrordotalerterror.__type__godot_internaldotcryptodottlsdotTls_alerterrordotAlertError)));
    }
