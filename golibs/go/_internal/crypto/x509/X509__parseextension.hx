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
function _parseExtension(_der:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_):{ var _0 : go._internal.crypto.x509.pkix.Pkix_extension.Extension; var _1 : go.Error; } {
        var _ext:go._internal.crypto.x509.pkix.Pkix_extension.Extension = ({} : go._internal.crypto.x509.pkix.Pkix_extension.Extension);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L201"
        if (!_der.readASN1ObjectIdentifier((go.Go.setRef(_ext.id, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier })) : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L202"
            return { _0 : _ext?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extension OID field" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L204"
        if (_der.peekASN1Tag((1 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L205"
            if (!_der.readASN1Boolean(go.Go.pointer(_ext.critical))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L206"
                return { _0 : _ext?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extension critical field" : go.GoString)) };
            };
        };
        var _val:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L210"
        if (!_der.readASN1((go.Go.setRef(_val, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (4 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L211"
            return { _0 : _ext?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extension value field" : go.GoString)) };
        };
        _ext.value = _val;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L214"
        return { _0 : _ext?.__copy__(), _1 : (null : go.Error) };
    }
