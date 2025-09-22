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
function _oidFromExtKeyUsage(_eku:go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage):{ var _0 : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier; var _1 : Bool; } {
        var _oid = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L668"
        if (go._internal.crypto.x509.X509__extkeyusageoids._extKeyUsageOIDs != null) for (__1 => _pair in go._internal.crypto.x509.X509__extkeyusageoids._extKeyUsageOIDs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L669"
            if (_eku == (_pair._extKeyUsage)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L670"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier; var _1 : Bool; } = { _0 : _pair._oid, _1 : true };
                    _oid = __tmp__._0;
                    _ok = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L673"
        return { _0 : _oid, _1 : _ok };
    }
