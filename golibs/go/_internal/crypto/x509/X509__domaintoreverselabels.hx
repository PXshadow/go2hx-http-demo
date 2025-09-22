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
function _domainToReverseLabels(_domain:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : Bool; } {
        var _reverseLabels = (null : go.Slice<go.GoString>), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L362"
        while (((_domain.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L363"
            {
                var _i = (go._internal.strings.Strings_lastindexbyte.lastIndexByte(_domain?.__copy__(), (46 : go.GoUInt8)) : go.GoInt);
                if (_i == ((-1 : go.GoInt))) {
                    _reverseLabels = (_reverseLabels.__append__(_domain?.__copy__()) : go.Slice<go.GoString>);
                    _domain = (go.Go.str() : go.GoString)?.__copy__();
                } else {
                    _reverseLabels = (_reverseLabels.__append__((_domain.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__()) : go.Slice<go.GoString>);
                    _domain = (_domain.__slice__(0, _i) : go.GoString)?.__copy__();
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L372"
        if ((((_reverseLabels.length) > (0 : go.GoInt) : Bool) && (_reverseLabels[(0 : go.GoInt)].length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L374"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : Bool; } = { _0 : (null : go.Slice<go.GoString>), _1 : false };
                _reverseLabels = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L377"
        if (_reverseLabels != null) for (__1 => _label in _reverseLabels) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L378"
            if ((_label.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L380"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : Bool; } = { _0 : (null : go.Slice<go.GoString>), _1 : false };
                    _reverseLabels = __tmp__._0;
                    _ok = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L383"
            if (_label != null) for (__2 => _c in _label) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L384"
                if (((_c < (33 : go.GoInt32) : Bool) || (_c > (126 : go.GoInt32) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L386"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : Bool; } = { _0 : (null : go.Slice<go.GoString>), _1 : false };
                        _reverseLabels = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L391"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : Bool; } = { _0 : _reverseLabels, _1 : true };
            _reverseLabels = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
