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
function _matchDomainConstraint(_domain:go.GoString, _constraint:go.GoString):{ var _0 : Bool; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L457"
        if ((_constraint.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L458"
            return { _0 : true, _1 : (null : go.Error) };
        };
        var __tmp__ = go._internal.crypto.x509.X509__domaintoreverselabels._domainToReverseLabels(_domain?.__copy__()), _domainLabels:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L462"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L463"
            return { _0 : false, _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: internal error: cannot parse domain %q" : go.GoString), new go.AnyInterface(_domain, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
        };
        var _mustHaveSubdomains = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L472"
        if (_constraint[(0 : go.GoInt)] == ((46 : go.GoUInt8))) {
            _mustHaveSubdomains = true;
            _constraint = (_constraint.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        var __tmp__ = go._internal.crypto.x509.X509__domaintoreverselabels._domainToReverseLabels(_constraint?.__copy__()), _constraintLabels:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L478"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L479"
            return { _0 : false, _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: internal error: cannot parse domain %q" : go.GoString), new go.AnyInterface(_constraint, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L482"
        if ((((_domainLabels.length) < (_constraintLabels.length) : Bool) || ((_mustHaveSubdomains && (_domainLabels.length == (_constraintLabels.length)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L484"
            return { _0 : false, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L487"
        if (_constraintLabels != null) for (_i => _constraintLabel in _constraintLabels) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L488"
            if (!go._internal.strings.Strings_equalfold.equalFold(_constraintLabel?.__copy__(), _domainLabels[(_i : go.GoInt)]?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L489"
                return { _0 : false, _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L493"
        return { _0 : true, _1 : (null : go.Error) };
    }
