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
@:keep @:allow(go._internal.crypto.x509.X509.UnknownAuthorityError_asInterface) class UnknownAuthorityError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.crypto.x509.X509_unknownauthorityerror.UnknownAuthorityError):go.GoString {
        @:recv var _e:go._internal.crypto.x509.X509_unknownauthorityerror.UnknownAuthorityError = _e?.__copy__();
        var _s = (("x509: certificate signed by unknown authority" : go.GoString) : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L142"
        if (_e._hintErr != null) {
            var _certName = ((@:checkr _e._hintCert ?? throw "null pointer dereference").subject.commonName?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L144"
            if ((_certName.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L145"
                if ((((@:checkr _e._hintCert ?? throw "null pointer dereference").subject.organization.length) > (0 : go.GoInt) : Bool)) {
                    _certName = (@:checkr _e._hintCert ?? throw "null pointer dereference").subject.organization[(0 : go.GoInt)]?.__copy__();
                } else {
                    _certName = (("serial:" : go.GoString) + ((@:checkr _e._hintCert ?? throw "null pointer dereference").serialNumber.string() : go.GoString)?.__copy__() : go.GoString)?.__copy__();
                };
            };
            _s = (_s + (go._internal.fmt.Fmt_sprintf.sprintf(((" (possibly because of %q while trying to verify candidate authority certificate %q)" : go.GoString) : go.GoString), ({
                final __t__ = _e._hintErr;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), new go.AnyInterface(_certName, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L153"
        return _s?.__copy__();
    }
}
