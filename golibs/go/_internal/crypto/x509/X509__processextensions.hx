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
function _processExtensions(_out:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):go.Error {
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L645"
        if ((@:checkr _out ?? throw "null pointer dereference").extensions != null) for (__1 => _e in (@:checkr _out ?? throw "null pointer dereference").extensions) {
            var _unhandled = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L648"
            if (((((_e.id.length) == ((4 : go.GoInt)) && _e.id[(0 : go.GoInt)] == ((2 : go.GoInt)) : Bool) && _e.id[(1 : go.GoInt)] == ((5 : go.GoInt)) : Bool) && (_e.id[(2 : go.GoInt)] == (29 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L649"
                {
                    var __switchIndex__ = -1;
                    var __run__ = true;
                    while (__run__) {
                        __run__ = false;
                        {
                            final __value__ = _e.id[(3 : go.GoInt)];
                            if (__value__ == ((15 : go.GoInt))) {
                                {
                                    var __tmp__ = go._internal.crypto.x509.X509__parsekeyusageextension._parseKeyUsageExtension(_e.value);
                                    (@:checkr _out ?? throw "null pointer dereference").keyUsage = @:tmpset0 __tmp__._0;
                                    _err = @:tmpset0 __tmp__._1;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L652"
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L653"
                                    return _err;
                                };
                                break;
                            } else if (__value__ == ((19 : go.GoInt))) {
                                {
                                    var __tmp__ = go._internal.crypto.x509.X509__parsebasicconstraintsextension._parseBasicConstraintsExtension(_e.value);
                                    (@:checkr _out ?? throw "null pointer dereference").isCA = @:tmpset0 __tmp__._0;
                                    (@:checkr _out ?? throw "null pointer dereference").maxPathLen = @:tmpset0 __tmp__._1;
                                    _err = @:tmpset0 __tmp__._2;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L657"
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L658"
                                    return _err;
                                };
                                (@:checkr _out ?? throw "null pointer dereference").basicConstraintsValid = true;
                                (@:checkr _out ?? throw "null pointer dereference").maxPathLenZero = (@:checkr _out ?? throw "null pointer dereference").maxPathLen == ((0 : go.GoInt));
                                break;
                            } else if (__value__ == ((17 : go.GoInt))) {
                                {
                                    var __tmp__ = go._internal.crypto.x509.X509__parsesanextension._parseSANExtension(_e.value);
                                    (@:checkr _out ?? throw "null pointer dereference").dNSNames = @:tmpset0 __tmp__._0;
                                    (@:checkr _out ?? throw "null pointer dereference").emailAddresses = @:tmpset0 __tmp__._1;
                                    (@:checkr _out ?? throw "null pointer dereference").iPAddresses = @:tmpset0 __tmp__._2;
                                    (@:checkr _out ?? throw "null pointer dereference").uRIs = @:tmpset0 __tmp__._3;
                                    _err = @:tmpset0 __tmp__._4;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L664"
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L665"
                                    return _err;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L668"
                                if ((((((@:checkr _out ?? throw "null pointer dereference").dNSNames.length) == ((0 : go.GoInt)) && ((@:checkr _out ?? throw "null pointer dereference").emailAddresses.length) == ((0 : go.GoInt)) : Bool) && ((@:checkr _out ?? throw "null pointer dereference").iPAddresses.length) == ((0 : go.GoInt)) : Bool) && ((@:checkr _out ?? throw "null pointer dereference").uRIs.length == (0 : go.GoInt)) : Bool)) {
                                    _unhandled = true;
                                };
                                break;
                            } else if (__value__ == ((30 : go.GoInt))) {
                                {
                                    var __tmp__ = go._internal.crypto.x509.X509__parsenameconstraintsextension._parseNameConstraintsExtension(_out, _e?.__copy__());
                                    _unhandled = @:tmpset0 __tmp__._0;
                                    _err = @:tmpset0 __tmp__._1;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L675"
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L676"
                                    return _err;
                                };
                                break;
                            } else if (__value__ == ((31 : go.GoInt))) {
                                var _val = (_e.value : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L693"
                                if (!_val.readASN1((go.Go.setRef(_val, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L694"
                                    return go._internal.errors.Errors_new_.new_(("x509: invalid CRL distribution points" : go.GoString));
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L696"
                                while (!_val.empty()) {
                                    var _dpDER:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L698"
                                    if (!_val.readASN1((go.Go.setRef(_dpDER, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L699"
                                        return go._internal.errors.Errors_new_.new_(("x509: invalid CRL distribution point" : go.GoString));
                                    };
                                    var _dpNameDER:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                    var _dpNamePresent:Bool = false, _dpNamePresent__pointer__ = go.Go.pointer(_dpNamePresent);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L703"
                                    if (!_dpDER.readOptionalASN1((go.Go.setRef(_dpNameDER, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _dpNamePresent__pointer__, (0 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).constructed().contextSpecific())) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L704"
                                        return go._internal.errors.Errors_new_.new_(("x509: invalid CRL distribution point" : go.GoString));
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L706"
                                    if (!_dpNamePresent) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L707"
                                        continue;
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L709"
                                    if (!_dpNameDER.readASN1((go.Go.setRef(_dpNameDER, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (0 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).constructed().contextSpecific())) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L710"
                                        return go._internal.errors.Errors_new_.new_(("x509: invalid CRL distribution point" : go.GoString));
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L712"
                                    while (!_dpNameDER.empty()) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L713"
                                        if (!_dpNameDER.peekASN1Tag((6 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific())) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L714"
                                            break;
                                        };
                                        var _uri:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L717"
                                        if (!_dpNameDER.readASN1((go.Go.setRef(_uri, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (6 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific())) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L718"
                                            return go._internal.errors.Errors_new_.new_(("x509: invalid CRL distribution point" : go.GoString));
                                        };
                                        (@:checkr _out ?? throw "null pointer dereference").cRLDistributionPoints = ((@:checkr _out ?? throw "null pointer dereference").cRLDistributionPoints.__append__((_uri : go.GoString)?.__copy__()) : go.Slice<go.GoString>);
                                    };
                                };
                                break;
                            } else if (__value__ == ((35 : go.GoInt))) {
                                var _val = (_e.value : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                var _akid:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L728"
                                if (!_val.readASN1((go.Go.setRef(_akid, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L729"
                                    return go._internal.errors.Errors_new_.new_(("x509: invalid authority key identifier" : go.GoString));
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L731"
                                if (_akid.peekASN1Tag((0 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific())) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L732"
                                    if (!_akid.readASN1((go.Go.setRef(_akid, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (0 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific())) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L733"
                                        return go._internal.errors.Errors_new_.new_(("x509: invalid authority key identifier" : go.GoString));
                                    };
                                    (@:checkr _out ?? throw "null pointer dereference").authorityKeyId = _akid;
                                };
                                break;
                            } else if (__value__ == ((37 : go.GoInt))) {
                                {
                                    var __tmp__ = go._internal.crypto.x509.X509__parseextkeyusageextension._parseExtKeyUsageExtension(_e.value);
                                    (@:checkr _out ?? throw "null pointer dereference").extKeyUsage = @:tmpset0 __tmp__._0;
                                    (@:checkr _out ?? throw "null pointer dereference").unknownExtKeyUsage = @:tmpset0 __tmp__._1;
                                    _err = @:tmpset0 __tmp__._2;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L739"
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L740"
                                    return _err;
                                };
                                break;
                            } else if (__value__ == ((14 : go.GoInt))) {
                                var _val = (_e.value : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                var _skid:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L746"
                                if (!_val.readASN1((go.Go.setRef(_skid, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (4 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L747"
                                    return go._internal.errors.Errors_new_.new_(("x509: invalid subject key identifier" : go.GoString));
                                };
                                (@:checkr _out ?? throw "null pointer dereference").subjectKeyId = _skid;
                                break;
                            } else if (__value__ == ((32 : go.GoInt))) {
                                {
                                    var __tmp__ = go._internal.crypto.x509.X509__parsecertificatepoliciesextension._parseCertificatePoliciesExtension(_e.value);
                                    (@:checkr _out ?? throw "null pointer dereference").policyIdentifiers = @:tmpset0 __tmp__._0;
                                    _err = @:tmpset0 __tmp__._1;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L752"
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L753"
                                    return _err;
                                };
                                break;
                            } else {
                                _unhandled = true;
                            };
                        };
                        break;
                    };
                };
            } else if (_e.id.equal(go._internal.crypto.x509.X509__oidextensionauthorityinfoaccess._oidExtensionAuthorityInfoAccess)) {
                var _val = (_e.value : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L762"
                if (!_val.readASN1((go.Go.setRef(_val, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L763"
                    return go._internal.errors.Errors_new_.new_(("x509: invalid authority info access" : go.GoString));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L765"
                while (!_val.empty()) {
                    var _aiaDER:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L767"
                    if (!_val.readASN1((go.Go.setRef(_aiaDER, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L768"
                        return go._internal.errors.Errors_new_.new_(("x509: invalid authority info access" : go.GoString));
                    };
                    var _method:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L771"
                    if (!_aiaDER.readASN1ObjectIdentifier((go.Go.setRef(_method, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier })) : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L772"
                        return go._internal.errors.Errors_new_.new_(("x509: invalid authority info access" : go.GoString));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L774"
                    if (!_aiaDER.peekASN1Tag((6 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific())) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L775"
                        continue;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L777"
                    if (!_aiaDER.readASN1((go.Go.setRef(_aiaDER, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (6 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific())) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L778"
                        return go._internal.errors.Errors_new_.new_(("x509: invalid authority info access" : go.GoString));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L780"
                    if (_method.equal(go._internal.crypto.x509.X509__oidauthorityinfoaccessocsp._oidAuthorityInfoAccessOcsp)) {
                        (@:checkr _out ?? throw "null pointer dereference").oCSPServer = ((@:checkr _out ?? throw "null pointer dereference").oCSPServer.__append__((_aiaDER : go.GoString)?.__copy__()) : go.Slice<go.GoString>);
                    } else if (_method.equal(go._internal.crypto.x509.X509__oidauthorityinfoaccessissuers._oidAuthorityInfoAccessIssuers)) {
                        (@:checkr _out ?? throw "null pointer dereference").issuingCertificateURL = ((@:checkr _out ?? throw "null pointer dereference").issuingCertificateURL.__append__((_aiaDER : go.GoString)?.__copy__()) : go.Slice<go.GoString>);
                    };
                };
            } else {
                _unhandled = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L792"
            if ((_e.critical && _unhandled : Bool)) {
                (@:checkr _out ?? throw "null pointer dereference").unhandledCriticalExtensions = ((@:checkr _out ?? throw "null pointer dereference").unhandledCriticalExtensions.__append__(_e.id) : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L797"
        return (null : go.Error);
    }
