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
function _forEachSAN(_der:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_, _callback:(go.GoInt, go.Slice<go.GoUInt8>) -> go.Error):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L356"
        if (!_der.readASN1((go.Go.setRef(_der, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L357"
            return go._internal.errors.Errors_new_.new_(("x509: invalid subject alternative names" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L359"
        while (!_der.empty()) {
            var _san:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            var _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag = ((0 : go.GoUInt8) : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), _tag__pointer__ = go.Go.pointer(_tag);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L362"
            if (!_der.readAnyASN1((go.Go.setRef(_san, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _tag__pointer__)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L363"
                return go._internal.errors.Errors_new_.new_(("x509: invalid subject alternative name" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L365"
            {
                var _err = (_callback(((_tag ^ (128 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag) : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag) : go.GoInt), _san) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L366"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L370"
        return (null : go.Error);
    }
