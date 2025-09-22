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
function _matchIPConstraint(_ip:go._internal.net.Net_ip.IP, _constraint:go.Ref<go._internal.net.Net_ipnet.IPNet>):{ var _0 : Bool; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L441"
        if ((_ip.length) != (((@:checkr _constraint ?? throw "null pointer dereference").iP.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L442"
            return { _0 : false, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L445"
        if (_ip != null) for (_i => _ in _ip) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L446"
            {
                var _mask = ((@:checkr _constraint ?? throw "null pointer dereference").mask[(_i : go.GoInt)] : go.GoUInt8);
                if ((_ip[(_i : go.GoInt)] & _mask : go.GoUInt8) != (((@:checkr _constraint ?? throw "null pointer dereference").iP[(_i : go.GoInt)] & _mask : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L447"
                    return { _0 : false, _1 : (null : go.Error) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L451"
        return { _0 : true, _1 : (null : go.Error) };
    }
