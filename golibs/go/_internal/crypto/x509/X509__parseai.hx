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
function _parseAI(_der:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_):{ var _0 : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier; var _1 : go.Error; } {
        var _ai = (new go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier() : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L153"
        if (!_der.readASN1ObjectIdentifier((go.Go.setRef(_ai.algorithm, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier })) : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L154"
            return { _0 : _ai?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("x509: malformed OID" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L156"
        if (_der.empty()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L157"
            return { _0 : _ai?.__copy__(), _1 : (null : go.Error) };
        };
        var _params:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        var _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag = ((0 : go.GoUInt8) : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), _tag__pointer__ = go.Go.pointer(_tag);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L161"
        if (!_der.readAnyASN1Element((go.Go.setRef(_params, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _tag__pointer__)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L162"
            return { _0 : _ai?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("x509: malformed parameters" : go.GoString)) };
        };
        _ai.parameters.tag = (_tag : go.GoInt);
        _ai.parameters.fullBytes = _params;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L166"
        return { _0 : _ai?.__copy__(), _1 : (null : go.Error) };
    }
