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
function _parseName(_raw:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_):{ var _0 : go.Ref<go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L112"
        if (!_raw.readASN1((go.Go.setRef(_raw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L113"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: invalid RDNSequence" : go.GoString)) };
        };
        var _rdnSeq:go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence = (new go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence(0, 0) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L117"
        while (!_raw.empty()) {
            var _rdnSet:go._internal.crypto.x509.pkix.Pkix_relativedistinguishednameset.RelativeDistinguishedNameSET = (new go._internal.crypto.x509.pkix.Pkix_relativedistinguishednameset.RelativeDistinguishedNameSET(0, 0) : go._internal.crypto.x509.pkix.Pkix_relativedistinguishednameset.RelativeDistinguishedNameSET);
            var _set:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L120"
            if (!_raw.readASN1((go.Go.setRef(_set, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (49 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L121"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: invalid RDNSequence" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L123"
            while (!_set.empty()) {
                var _atav:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L125"
                if (!_set.readASN1((go.Go.setRef(_atav, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L126"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: invalid RDNSequence: invalid attribute" : go.GoString)) };
                };
                var _attr:go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue = ({} : go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L129"
                if (!_atav.readASN1ObjectIdentifier((go.Go.setRef(_attr.type, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier })) : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L130"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: invalid RDNSequence: invalid attribute type" : go.GoString)) };
                };
                var _rawValue:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                var _valueTag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag = ((0 : go.GoUInt8) : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), _valueTag__pointer__ = go.Go.pointer(_valueTag);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L134"
                if (!_atav.readAnyASN1((go.Go.setRef(_rawValue, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _valueTag__pointer__)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L135"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: invalid RDNSequence: invalid attribute value" : go.GoString)) };
                };
                var _err:go.Error = (null : go.Error);
                {
                    var __tmp__ = go._internal.crypto.x509.X509__parseasn1string._parseASN1String(_valueTag, _rawValue);
                    _attr.value = new go.AnyInterface(@:tmpset0 __tmp__._0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L139"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L140"
                    return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: invalid RDNSequence: invalid attribute value: %s" : go.GoString), ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })) };
                };
                _rdnSet = (_rdnSet.__append__(_attr?.__copy__()) : go._internal.crypto.x509.pkix.Pkix_relativedistinguishednameset.RelativeDistinguishedNameSET);
            };
            _rdnSeq = (_rdnSeq.__append__(_rdnSet) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L148"
        return { _0 : (go.Go.setRef(_rdnSeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_rdnsequencedotrdnsequence.__type__godot_internaldotcryptodotx509dotpkixdotPkix_rdnsequencedotRDNSequence })) : go.Ref<go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence>), _1 : (null : go.Error) };
    }
