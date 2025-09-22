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
function _parseExtKeyUsageExtension(_der:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_):{ var _0 : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>; var _1 : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>; var _2 : go.Error; } {
        var _extKeyUsages:go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage> = (null : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>);
        var _unknownUsages:go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier> = (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L421"
        if (!_der.readASN1((go.Go.setRef(_der, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L422"
            return { _0 : (null : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>), _1 : (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>), _2 : go._internal.errors.Errors_new_.new_(("x509: invalid extended key usages" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L424"
        while (!_der.empty()) {
            var _eku:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L426"
            if (!_der.readASN1ObjectIdentifier((go.Go.setRef(_eku, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier })) : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L427"
                return { _0 : (null : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>), _1 : (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>), _2 : go._internal.errors.Errors_new_.new_(("x509: invalid extended key usages" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L429"
            {
                var __tmp__ = go._internal.crypto.x509.X509__extkeyusagefromoid._extKeyUsageFromOID(_eku), _extKeyUsage:go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    _extKeyUsages = (_extKeyUsages.__append__(_extKeyUsage) : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>);
                } else {
                    _unknownUsages = (_unknownUsages.__append__(_eku) : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L435"
        return { _0 : _extKeyUsages, _1 : _unknownUsages, _2 : (null : go.Error) };
    }
