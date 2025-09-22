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
function _parseBasicConstraintsExtension(_der:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_):{ var _0 : Bool; var _1 : go.GoInt; var _2 : go.Error; } {
        var _isCA:Bool = false, _isCA__pointer__ = go.Go.pointer(_isCA);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L336"
        if (!_der.readASN1((go.Go.setRef(_der, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L337"
            return { _0 : false, _1 : (0 : go.GoInt), _2 : go._internal.errors.Errors_new_.new_(("x509: invalid basic constraints" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L339"
        if (_der.peekASN1Tag((1 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L340"
            if (!_der.readASN1Boolean(_isCA__pointer__)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L341"
                return { _0 : false, _1 : (0 : go.GoInt), _2 : go._internal.errors.Errors_new_.new_(("x509: invalid basic constraints" : go.GoString)) };
            };
        };
        var _maxPathLen = (-1 : go.GoInt);
        var _maxPathLen__pointer__ = go.Go.pointer(_maxPathLen);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L345"
        if (_der.peekASN1Tag((2 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L346"
            if (!_der.readASN1Integer(new go.AnyInterface(_maxPathLen__pointer__, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }))))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L347"
                return { _0 : false, _1 : (0 : go.GoInt), _2 : go._internal.errors.Errors_new_.new_(("x509: invalid basic constraints" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L352"
        return { _0 : _isCA, _1 : _maxPathLen, _2 : (null : go.Error) };
    }
