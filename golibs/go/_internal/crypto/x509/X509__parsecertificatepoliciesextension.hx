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
function _parseCertificatePoliciesExtension(_der:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_):{ var _0 : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>; var _1 : go.Error; } {
        var _oids:go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier> = (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L440"
        if (!_der.readASN1((go.Go.setRef(_der, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L441"
            return { _0 : (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid certificate policies" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L443"
        while (!_der.empty()) {
            var _cp:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L445"
            if (!_der.readASN1((go.Go.setRef(_cp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L446"
                return { _0 : (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid certificate policies" : go.GoString)) };
            };
            var _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L449"
            if (!_cp.readASN1ObjectIdentifier((go.Go.setRef(_oid, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier })) : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L450"
                return { _0 : (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid certificate policies" : go.GoString)) };
            };
            _oids = (_oids.__append__(_oid) : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L455"
        return { _0 : _oids, _1 : (null : go.Error) };
    }
