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
function createCertificate(_rand:go._internal.io.Io_reader.Reader, _template:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _parent:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _pub:go.AnyInterface, _priv:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_priv, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.Crypto_signer.Signer), _1 : false };
        }, _key = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1540"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1541"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: certificate private key does not implement crypto.Signer" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1544"
        if (({
            final value = (@:checkr _template ?? throw "null pointer dereference").serialNumber;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1545"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: no SerialNumber given" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1553"
        if ((@:checkr _template ?? throw "null pointer dereference").serialNumber.sign() == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1554"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: serial number must be positive" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1557"
        if (((((@:checkr _template ?? throw "null pointer dereference").basicConstraintsValid && !(@:checkr _template ?? throw "null pointer dereference").isCA : Bool) && (@:checkr _template ?? throw "null pointer dereference").maxPathLen != ((-1 : go.GoInt)) : Bool) && ((((@:checkr _template ?? throw "null pointer dereference").maxPathLen != (0 : go.GoInt)) || (@:checkr _template ?? throw "null pointer dereference").maxPathLenZero : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1558"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: only CAs are allowed to specify MaxPathLen" : go.GoString)) };
        };
        var __tmp__ = go._internal.crypto.x509.X509__signingparamsforpublickey._signingParamsForPublicKey(_key.public_(), (@:checkr _template ?? throw "null pointer dereference").signatureAlgorithm), _hashFunc:go._internal.crypto.Crypto_hash.Hash = __tmp__._0, _signatureAlgorithm:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1562"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1563"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var __tmp__ = go._internal.crypto.x509.X509__marshalpublickey._marshalPublicKey(_pub), _publicKeyBytes:go.Slice<go.GoUInt8> = __tmp__._0, _publicKeyAlgorithm:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1567"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1568"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1570"
        if (go._internal.crypto.x509.X509__getpublickeyalgorithmfromoid._getPublicKeyAlgorithmFromOID(_publicKeyAlgorithm.algorithm) == ((0 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1571"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: unsupported public key type: %T" : go.GoString), _pub) };
        };
        var __tmp__ = go._internal.crypto.x509.X509__subjectbytes._subjectBytes(_parent), _asn1Issuer:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1575"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1576"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var __tmp__ = go._internal.crypto.x509.X509__subjectbytes._subjectBytes(_template), _asn1Subject:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1580"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1581"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var _authorityKeyId = (@:checkr _template ?? throw "null pointer dereference").authorityKeyId;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1585"
        if ((!go._internal.bytes.Bytes_equal.equal(_asn1Issuer, _asn1Subject) && (((@:checkr _parent ?? throw "null pointer dereference").subjectKeyId.length) > (0 : go.GoInt) : Bool) : Bool)) {
            _authorityKeyId = (@:checkr _parent ?? throw "null pointer dereference").subjectKeyId;
        };
        var _subjectKeyId = (@:checkr _template ?? throw "null pointer dereference").subjectKeyId;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1590"
        if (((_subjectKeyId.length == (0 : go.GoInt)) && (@:checkr _template ?? throw "null pointer dereference").isCA : Bool)) {
            var _h = go._internal.crypto.sha1.Sha1_sum.sum(_publicKeyBytes)?.__copy__();
            _subjectKeyId = (_h.__slice__(0) : go.Slice<go.GoUInt8>);
        };
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1603"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_key.public_(), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_createcertificate___localname___privatekey_54152dott_createcertificate___localname___privatekey_54152.__type__godot_internaldotcryptodotx509dotX509_t_createcertificate___localname___privatekey_54152dotT_createCertificate___localname___privateKey_54152) : go._internal.crypto.x509.X509_t_createcertificate___localname___privatekey_54152.T_createCertificate___localname___privateKey_54152), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.crypto.x509.X509_t_createcertificate___localname___privatekey_54152.T_createCertificate___localname___privateKey_54152), _1 : false };
            }, _privPub = __tmp__._0, _ok = __tmp__._1;
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1604"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: internal error: supported public key does not implement Equal" : go.GoString)) };
            } else if ((({
                final value = (@:checkr _parent ?? throw "null pointer dereference").publicKey;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && !_privPub.equal((@:checkr _parent ?? throw "null pointer dereference").publicKey) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1606"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: provided PrivateKey doesn\'t match parent\'s PublicKey" : go.GoString)) };
            };
        };
        var __tmp__ = go._internal.crypto.x509.X509__buildcertextensions._buildCertExtensions(_template, go._internal.bytes.Bytes_equal.equal(_asn1Subject, go._internal.crypto.x509.X509__emptyasn1subject._emptyASN1Subject), _authorityKeyId, _subjectKeyId), _extensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1610"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1611"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var _encodedPublicKey = ({ bitLength : ((_publicKeyBytes.length) * (8 : go.GoInt) : go.GoInt), bytes : _publicKeyBytes } : go._internal.encoding.asn1.Asn1_bitstring.BitString);
        var _c = ({ version : (2 : go.GoInt), serialNumber : (@:checkr _template ?? throw "null pointer dereference").serialNumber, signatureAlgorithm : _signatureAlgorithm?.__copy__(), issuer : ({ fullBytes : _asn1Issuer } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue), validity : (new go._internal.crypto.x509.X509_t_validity.T_validity((@:checkr _template ?? throw "null pointer dereference").notBefore.uTC()?.__copy__(), (@:checkr _template ?? throw "null pointer dereference").notAfter.uTC()?.__copy__()) : go._internal.crypto.x509.X509_t_validity.T_validity), subject : ({ fullBytes : _asn1Subject } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue), publicKey : (new go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo(null, _publicKeyAlgorithm?.__copy__(), _encodedPublicKey?.__copy__()) : go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo), extensions : _extensions } : go._internal.crypto.x509.X509_t_tbscertificate.T_tbsCertificate);
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_c, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_tbscertificatedott_tbscertificate.__type__godot_internaldotcryptodotx509dotX509_t_tbscertificatedotT_tbsCertificate), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_tbscertificatedott_tbscertificate.__type__godot_internaldotcryptodotx509dotX509_t_tbscertificatedotT_tbsCertificate))), _tbsCertContents:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1627"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1628"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        _c.raw = _tbsCertContents;
        var _signed = _tbsCertContents;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1633"
        if (_hashFunc != ((0u32 : go._internal.crypto.Crypto_hash.Hash))) {
            var _h = (_hashFunc.new_() : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1635"
            _h.write(_signed);
            _signed = _h.sum((null : go.Slice<go.GoUInt8>));
        };
        var _signerOpts:go._internal.crypto.Crypto_signeropts.SignerOpts = go.Go.asInterface(_hashFunc, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1640"
        if ((((@:checkr _template ?? throw "null pointer dereference").signatureAlgorithm != (0 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm)) && (@:checkr _template ?? throw "null pointer dereference").signatureAlgorithm._isRSAPSS() : Bool)) {
            _signerOpts = go.Go.asInterface((go.Go.setRef(({ saltLength : (-1 : go.GoInt), hash : _hashFunc } : go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions }));
        };
        var _signature:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = _key.sign(_rand, _signed, _signerOpts);
            _signature = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1649"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1650"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface((new go._internal.crypto.x509.X509_t_certificate.T_certificate(_c?.__copy__(), _signatureAlgorithm?.__copy__(), ({ bytes : _signature, bitLength : ((_signature.length) * (8 : go.GoInt) : go.GoInt) } : go._internal.encoding.asn1.Asn1_bitstring.BitString)) : go._internal.crypto.x509.X509_t_certificate.T_certificate), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificatedott_certificate.__type__godot_internaldotcryptodotx509dotX509_t_certificatedotT_certificate), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificatedott_certificate.__type__godot_internaldotcryptodotx509dotX509_t_certificatedotT_certificate))), _signedCert:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1658"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1659"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1663"
        {
            var _err = (go._internal.crypto.x509.X509__checksignature._checkSignature(go._internal.crypto.x509.X509__getsignaturealgorithmfromai._getSignatureAlgorithmFromAI(_signatureAlgorithm?.__copy__()), _c.raw, _signature, _key.public_(), true) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1664"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: signature over certificate returned by signer is invalid: %w" : go.GoString), ({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1667"
        return { _0 : _signedCert, _1 : (null : go.Error) };
    }
