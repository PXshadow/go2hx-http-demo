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
function createCertificateRequest(_rand:go._internal.io.Io_reader.Reader, _template:go.Ref<go._internal.crypto.x509.X509_certificaterequest.CertificateRequest>, _priv:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _csr = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_priv, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.Crypto_signer.Signer), _1 : false };
        }, _key = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1933"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1934"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: certificate private key does not implement crypto.Signer" : go.GoString)) };
                _csr = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _hashFunc:go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
        var _sigAlgo:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
        {
            var __tmp__ = go._internal.crypto.x509.X509__signingparamsforpublickey._signingParamsForPublicKey(_key.public_(), (@:checkr _template ?? throw "null pointer dereference").signatureAlgorithm);
            _hashFunc = @:tmpset0 __tmp__._0;
            _sigAlgo = @:tmpset0 __tmp__._1?.__copy__();
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1940"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1941"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                _csr = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _publicKeyBytes:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _publicKeyAlgorithm:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
        {
            var __tmp__ = go._internal.crypto.x509.X509__marshalpublickey._marshalPublicKey(_key.public_());
            _publicKeyBytes = @:tmpset0 __tmp__._0;
            _publicKeyAlgorithm = @:tmpset0 __tmp__._1?.__copy__();
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1947"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1948"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                _csr = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.crypto.x509.X509__buildcsrextensions._buildCSRExtensions(_template), _extensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1952"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1953"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                _csr = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _attributes = (new go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET>((0 : go.GoInt).toBasic(), ((@:checkr _template ?? throw "null pointer dereference").attributes.length), ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > ((@:checkr _template ?? throw "null pointer dereference").attributes.length) ? (0 : go.GoInt).toBasic() : ((@:checkr _template ?? throw "null pointer dereference").attributes.length) : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET)]) : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1958"
        if ((@:checkr _template ?? throw "null pointer dereference").attributes != null) for (__1 => _attr in (@:checkr _template ?? throw "null pointer dereference").attributes) {
            var _values = (new go.Slice<go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>>((_attr.value.length : go.GoInt).toBasic(), 0) : go.Slice<go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1960"
            _values.__copyTo__(_attr.value);
            _attributes = (_attributes.__append__(({ type : _attr.type, value : _values } : go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET)) : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET>);
        };
        var _extensionsAppended = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1968"
        if (((_extensions.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1970"
            if (_attributes != null) for (__2 => _atvSet in _attributes) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1971"
                if ((!_atvSet.type.equal(go._internal.crypto.x509.X509__oidextensionrequest._oidExtensionRequest) || (_atvSet.value.length == (0 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1972"
                    continue;
                };
                var _specifiedExtensions = (({
                    final x = new go.GoMap.GoStringMap<Bool>();
                    x.__defaultValue__ = () -> false;
                    {};
                    x;
                } : go.GoMap<go.GoString, Bool>) : go.GoMap<go.GoString, Bool>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1979"
                if (_atvSet.value != null) for (__3 => _atvs in _atvSet.value) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1980"
                    if (_atvs != null) for (__4 => _atv in _atvs) {
                        _specifiedExtensions[(_atv.type.string() : go.GoString)] = true;
                    };
                };
                var _newValue = (new go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>((0 : go.GoInt).toBasic(), ((_atvSet.value[(0 : go.GoInt)].length) + (_extensions.length) : go.GoInt), ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > ((_atvSet.value[(0 : go.GoInt)].length) + (_extensions.length) : go.GoInt) ? (0 : go.GoInt).toBasic() : ((_atvSet.value[(0 : go.GoInt)].length) + (_extensions.length) : go.GoInt) : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue)]) : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>);
                _newValue = (_newValue.__append__(...(_atvSet.value[(0 : go.GoInt)] : Array<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>)) : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1988"
                if (_extensions != null) for (__4 => _e in _extensions) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1989"
                    if ((_specifiedExtensions[(_e.id.string() : go.GoString)] ?? false)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1992"
                        continue;
                    };
                    _newValue = (_newValue.__append__(({ type : _e.id, value : new go.AnyInterface(_e.value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))) } : go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue)) : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>);
                };
                _atvSet.value[(0 : go.GoInt)] = _newValue;
                _extensionsAppended = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2005"
                break;
            };
        };
        var __tmp__ = go._internal.crypto.x509.X509__newrawattributes._newRawAttributes(_attributes), _rawAttributes:go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2010"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2011"
            return { _0 : _csr, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2016"
        if ((((_extensions.length) > (0 : go.GoInt) : Bool) && !_extensionsAppended : Bool)) {
            var _attr = ({ type : go._internal.crypto.x509.X509__oidextensionrequest._oidExtensionRequest, value : (new go.Slice<go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>>(1, 1, ...[_extensions]) : go.Slice<go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>>) } : go._internal.crypto.x509.X509_t__struct_30.T__struct_30);
            var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_attr, go._internal.internal.reflect.GoType.structType([{ name : "type", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }, optional : false }, { name : "value", embedded : false, tag : "`asn1:\"set\"`", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }) }, optional : false }])), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "type", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }, optional : false }, { name : "value", embedded : false, tag : "`asn1:\"set\"`", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }) }, optional : false }])))), _b:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2026"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2027"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("x509: failed to serialise extensions attribute: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                    _csr = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            var _rawValue:go._internal.encoding.asn1.Asn1_rawvalue.RawValue = ({} : go._internal.encoding.asn1.Asn1_rawvalue.RawValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2031"
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_b, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_rawValue, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue })) : go.Ref<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue })))), __2:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2032"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                        _csr = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            _rawAttributes = (_rawAttributes.__append__(_rawValue?.__copy__()) : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
        };
        var _asn1Subject = (@:checkr _template ?? throw "null pointer dereference").rawSubject;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2039"
        if ((_asn1Subject.length) == ((0 : go.GoInt))) {
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface((@:checkr _template ?? throw "null pointer dereference").subject.toRDNSequence(), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_rdnsequencedotrdnsequence.__type__godot_internaldotcryptodotx509dotpkixdotPkix_rdnsequencedotRDNSequence), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_rdnsequencedotrdnsequence.__type__godot_internaldotcryptodotx509dotpkixdotPkix_rdnsequencedotRDNSequence)));
                _asn1Subject = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2041"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2042"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                    _csr = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        var _tbsCSR = ({ version : (0 : go.GoInt), subject : ({ fullBytes : _asn1Subject } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue), publicKey : ({ algorithm : _publicKeyAlgorithm?.__copy__(), publicKey : ({ bytes : _publicKeyBytes, bitLength : ((_publicKeyBytes.length) * (8 : go.GoInt) : go.GoInt) } : go._internal.encoding.asn1.Asn1_bitstring.BitString) } : go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo), rawAttributes : _rawAttributes } : go._internal.crypto.x509.X509_t_tbscertificaterequest.T_tbsCertificateRequest);
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_tbsCSR, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_tbscertificaterequestdott_tbscertificaterequest.__type__godot_internaldotcryptodotx509dotX509_t_tbscertificaterequestdotT_tbsCertificateRequest), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_tbscertificaterequestdott_tbscertificaterequest.__type__godot_internaldotcryptodotx509dotX509_t_tbscertificaterequestdotT_tbsCertificateRequest))), _tbsCSRContents:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2060"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2061"
            return { _0 : _csr, _1 : _err };
        };
        _tbsCSR.raw = _tbsCSRContents;
        var _signed = _tbsCSRContents;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2066"
        if (_hashFunc != ((0u32 : go._internal.crypto.Crypto_hash.Hash))) {
            var _h = (_hashFunc.new_() : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2068"
            _h.write(_signed);
            _signed = _h.sum((null : go.Slice<go.GoUInt8>));
        };
        var _signature:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = _key.sign(_rand, _signed, go.Go.asInterface(_hashFunc, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash));
            _signature = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2074"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2075"
            return { _0 : _csr, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2078"
        return ({
            @:explicitConversion final __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(({ tBSCSR : _tbsCSR?.__copy__(), signatureAlgorithm : _sigAlgo?.__copy__(), signatureValue : ({ bytes : _signature, bitLength : ((_signature.length) * (8 : go.GoInt) : go.GoInt) } : go._internal.encoding.asn1.Asn1_bitstring.BitString) } : go._internal.crypto.x509.X509_t_certificaterequest.T_certificateRequest), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificaterequestdott_certificaterequest.__type__godot_internaldotcryptodotx509dotX509_t_certificaterequestdotT_certificateRequest), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificaterequestdott_certificaterequest.__type__godot_internaldotcryptodotx509dotX509_t_certificaterequestdotT_certificateRequest)));
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
