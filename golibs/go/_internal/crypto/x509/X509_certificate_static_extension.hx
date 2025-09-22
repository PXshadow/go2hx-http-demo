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
@:keep @:allow(go._internal.crypto.x509.X509.Certificate_asInterface) class Certificate_static_extension {
    @:keep
    @:tdfield
    static public function createCRL( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _rand:go._internal.io.Io_reader.Reader, _priv:go.AnyInterface, _revokedCerts:go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>, _now:go._internal.time.Time_time.Time, _expiry:go._internal.time.Time_time.Time):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        var _crlBytes = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_priv, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.Crypto_signer.Signer), _1 : false };
        }, _key = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1713"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1714"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: certificate private key does not implement crypto.Signer" : go.GoString)) };
                _crlBytes = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.crypto.x509.X509__signingparamsforpublickey._signingParamsForPublicKey(_key.public_(), (0 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm)), _hashFunc:go._internal.crypto.Crypto_hash.Hash = __tmp__._0, _signatureAlgorithm:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1718"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1719"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                _crlBytes = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _revokedCertsUTC = (new go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>((_revokedCerts.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_revokedCerts.length : go.GoInt).toBasic() > 0 ? (_revokedCerts.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate)]) : go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1724"
        if (_revokedCerts != null) for (_i => _rc in _revokedCerts) {
            _rc.revocationTime = _rc.revocationTime.uTC()?.__copy__();
            _revokedCertsUTC[(_i : go.GoInt)] = _rc?.__copy__();
        };
        var _tbsCertList = ({ version : (1 : go.GoInt), signature : _signatureAlgorithm?.__copy__(), issuer : (@:checkr _c ?? throw "null pointer dereference").subject.toRDNSequence(), thisUpdate : _now.uTC()?.__copy__(), nextUpdate : _expiry.uTC()?.__copy__(), revokedCertificates : _revokedCertsUTC } : go._internal.crypto.x509.pkix.Pkix_tbscertificatelist.TBSCertificateList);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1739"
        if ((((@:checkr _c ?? throw "null pointer dereference").subjectKeyId.length) > (0 : go.GoInt) : Bool)) {
            var _aki:go._internal.crypto.x509.pkix.Pkix_extension.Extension = ({} : go._internal.crypto.x509.pkix.Pkix_extension.Extension);
            _aki.id = go._internal.crypto.x509.X509__oidextensionauthoritykeyid._oidExtensionAuthorityKeyId;
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(({ id : (@:checkr _c ?? throw "null pointer dereference").subjectKeyId } : go._internal.crypto.x509.X509_t_authkeyid.T_authKeyId), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_authkeyiddott_authkeyid.__type__godot_internaldotcryptodotx509dotX509_t_authkeyiddotT_authKeyId), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_authkeyiddott_authkeyid.__type__godot_internaldotcryptodotx509dotX509_t_authkeyiddotT_authKeyId)));
                _aki.value = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1743"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1744"
                return { _0 : _crlBytes, _1 : _err };
            };
            _tbsCertList.extensions = (_tbsCertList.extensions.__append__(_aki?.__copy__()) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_tbsCertList, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_tbscertificatelistdottbscertificatelist.__type__godot_internaldotcryptodotx509dotpkixdotPkix_tbscertificatelistdotTBSCertificateList), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_tbscertificatelistdottbscertificatelist.__type__godot_internaldotcryptodotx509dotpkixdotPkix_tbscertificatelistdotTBSCertificateList))), _tbsCertListContents:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1750"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1751"
            return { _0 : _crlBytes, _1 : _err };
        };
        var _signed = _tbsCertListContents;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1755"
        if (_hashFunc != ((0u32 : go._internal.crypto.Crypto_hash.Hash))) {
            var _h = (_hashFunc.new_() : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1757"
            _h.write(_signed);
            _signed = _h.sum((null : go.Slice<go.GoUInt8>));
        };
        var _signature:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = _key.sign(_rand, _signed, go.Go.asInterface(_hashFunc, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash));
            _signature = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1763"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1764"
            return { _0 : _crlBytes, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1767"
        return ({
            @:explicitConversion final __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(({ tBSCertList : _tbsCertList?.__copy__(), signatureAlgorithm : _signatureAlgorithm?.__copy__(), signatureValue : ({ bytes : _signature, bitLength : ((_signature.length) * (8 : go.GoInt) : go.GoInt) } : go._internal.encoding.asn1.Asn1_bitstring.BitString) } : go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_certificatelistdotcertificatelist.__type__godot_internaldotcryptodotx509dotpkixdotPkix_certificatelistdotCertificateList), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_certificatelistdotcertificatelist.__type__godot_internaldotcryptodotx509dotpkixdotPkix_certificatelistdotCertificateList)));
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function checkCRLSignature( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _crl:go.Ref<go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        var _algo = (go._internal.crypto.x509.X509__getsignaturealgorithmfromai._getSignatureAlgorithmFromAI((@:checkr _crl ?? throw "null pointer dereference").signatureAlgorithm?.__copy__()) : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L947"
        return _c.checkSignature(_algo, (@:checkr _crl ?? throw "null pointer dereference").tBSCertList.raw, (@:checkr _crl ?? throw "null pointer dereference").signatureValue.rightAlign());
    }
    @:keep
    @:tdfield
    static public function _getSANExtension( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L860"
        if ((@:checkr _c ?? throw "null pointer dereference").extensions != null) for (__1 => _e in (@:checkr _c ?? throw "null pointer dereference").extensions) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L861"
            if (_e.id.equal(go._internal.crypto.x509.X509__oidextensionsubjectaltname._oidExtensionSubjectAltName)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L862"
                return _e.value;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L865"
        return (null : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _hasNameConstraints( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):Bool {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L856"
        return go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionnameconstraints._oidExtensionNameConstraints, (@:checkr _c ?? throw "null pointer dereference").extensions);
    }
    @:keep
    @:tdfield
    static public function checkSignature( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _algo:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm, _signed:go.Slice<go.GoUInt8>, _signature:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L852"
        return go._internal.crypto.x509.X509__checksignature._checkSignature(_algo, _signed, _signature, (@:checkr _c ?? throw "null pointer dereference").publicKey, true);
    }
    @:keep
    @:tdfield
    static public function checkSignatureFrom( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _parent:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L828"
        if ((((@:checkr _parent ?? throw "null pointer dereference").version == ((3 : go.GoInt)) && !(@:checkr _parent ?? throw "null pointer dereference").basicConstraintsValid : Bool) || ((@:checkr _parent ?? throw "null pointer dereference").basicConstraintsValid && !(@:checkr _parent ?? throw "null pointer dereference").isCA : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L830"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_constraintviolationerror.ConstraintViolationError() : go._internal.crypto.x509.X509_constraintviolationerror.ConstraintViolationError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_constraintviolationerrordotconstraintviolationerror.__type__godot_internaldotcryptodotx509dotX509_constraintviolationerrordotConstraintViolationError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L833"
        if ((((@:checkr _parent ?? throw "null pointer dereference").keyUsage != (0 : go._internal.crypto.x509.X509_keyusage.KeyUsage)) && (((@:checkr _parent ?? throw "null pointer dereference").keyUsage & (32 : go._internal.crypto.x509.X509_keyusage.KeyUsage) : go._internal.crypto.x509.X509_keyusage.KeyUsage) == (0 : go._internal.crypto.x509.X509_keyusage.KeyUsage)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L834"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_constraintviolationerror.ConstraintViolationError() : go._internal.crypto.x509.X509_constraintviolationerror.ConstraintViolationError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_constraintviolationerrordotconstraintviolationerror.__type__godot_internaldotcryptodotx509dotX509_constraintviolationerrordotConstraintViolationError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L837"
        if ((@:checkr _parent ?? throw "null pointer dereference").publicKeyAlgorithm == ((0 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L838"
            return go._internal.crypto.x509.X509_errunsupportedalgorithm.errUnsupportedAlgorithm;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L841"
        return go._internal.crypto.x509.X509__checksignature._checkSignature((@:checkr _c ?? throw "null pointer dereference").signatureAlgorithm, (@:checkr _c ?? throw "null pointer dereference").rawTBSCertificate, (@:checkr _c ?? throw "null pointer dereference").signature, (@:checkr _parent ?? throw "null pointer dereference").publicKey, false);
    }
    @:keep
    @:tdfield
    static public function _hasSANExtension( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):Bool {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L815"
        return go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionsubjectaltname._oidExtensionSubjectAltName, (@:checkr _c ?? throw "null pointer dereference").extensions);
    }
    @:keep
    @:tdfield
    static public function equal( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _other:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):Bool {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L808"
        if ((({
            final value = _c;
            (value == null || (value : Dynamic).__nil__);
        }) || ({
            final value = _other;
            (value == null || (value : Dynamic).__nil__);
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L809"
            return _c == (_other);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L811"
        return go._internal.bytes.Bytes_equal.equal((@:checkr _c ?? throw "null pointer dereference").raw, (@:checkr _other ?? throw "null pointer dereference").raw);
    }
    @:keep
    @:tdfield
    static public function verifyHostname( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _h:go.GoString):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        var _candidateIP = (_h?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1087"
        if (((((_h.length) >= (3 : go.GoInt) : Bool) && _h[(0 : go.GoInt)] == ((91 : go.GoUInt8)) : Bool) && (_h[((_h.length) - (1 : go.GoInt) : go.GoInt)] == (93 : go.GoUInt8)) : Bool)) {
            _candidateIP = (_h.__slice__((1 : go.GoInt), ((_h.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1090"
        {
            var _ip = (go._internal.net.Net_parseip.parseIP(_candidateIP?.__copy__()) : go._internal.net.Net_ip.IP);
            if (_ip != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1093"
                if ((@:checkr _c ?? throw "null pointer dereference").iPAddresses != null) for (__1 => _candidate in (@:checkr _c ?? throw "null pointer dereference").iPAddresses) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1094"
                    if (_ip.equal(_candidate)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1095"
                        return (null : go.Error);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1098"
                return go.Go.asInterface((new go._internal.crypto.x509.X509_hostnameerror.HostnameError(_c, _candidateIP?.__copy__()) : go._internal.crypto.x509.X509_hostnameerror.HostnameError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_hostnameerrordothostnameerror.__type__godot_internaldotcryptodotx509dotX509_hostnameerrordotHostnameError);
            };
        };
        var _candidateName = (go._internal.crypto.x509.X509__tolowercaseascii._toLowerCaseASCII(_h?.__copy__())?.__copy__() : go.GoString);
        var _validCandidateName = (go._internal.crypto.x509.X509__validhostnameinput._validHostnameInput(_candidateName?.__copy__()) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1104"
        if ((@:checkr _c ?? throw "null pointer dereference").dNSNames != null) for (__1 => _match in (@:checkr _c ?? throw "null pointer dereference").dNSNames) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1110"
            if ((_validCandidateName && go._internal.crypto.x509.X509__validhostnamepattern._validHostnamePattern(_match?.__copy__()) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1111"
                if (go._internal.crypto.x509.X509__matchhostnames._matchHostnames(_match?.__copy__(), _candidateName?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1112"
                    return (null : go.Error);
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1115"
                if (go._internal.crypto.x509.X509__matchexactly._matchExactly(_match?.__copy__(), _candidateName?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1116"
                    return (null : go.Error);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1121"
        return go.Go.asInterface((new go._internal.crypto.x509.X509_hostnameerror.HostnameError(_c, _h?.__copy__()) : go._internal.crypto.x509.X509_hostnameerror.HostnameError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_hostnameerrordothostnameerror.__type__godot_internaldotcryptodotx509dotX509_hostnameerrordotHostnameError);
    }
    @:keep
    @:tdfield
    static public function _buildChains( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _currentChain:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>, _sigChecks:go.Pointer<go.GoInt>, _opts:go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>):{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        var _chains = (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _err = (null : go.Error);
        var _hintErr:go.Error = (null : go.Error), _hintCert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = (null : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>);
        var _considerCandidate = function(_certType:go.GoInt, _candidate:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L902"
            if (go._internal.crypto.x509.X509__alreadyinchain._alreadyInChain(_candidate, _currentChain)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L903"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L906"
            if (_sigChecks == null) {
                _sigChecks = go.Go.pointer((0 : go.GoInt));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L909"
            _sigChecks.value++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L910"
            if ((_sigChecks.value > (100 : go.GoInt) : Bool)) {
                _err = go._internal.errors.Errors_new_.new_(("x509: signature check attempts limit reached while verifying certificate chain" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L912"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L915"
            {
                var _err = (_c.checkSignatureFrom(_candidate) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L916"
                    if (_hintErr == null) {
                        _hintErr = _err;
                        _hintCert = _candidate;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L920"
                    return;
                };
            };
            _err = _candidate._isValid(_certType, _currentChain, _opts);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L924"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L925"
                if (_hintErr == null) {
                    _hintErr = _err;
                    _hintCert = _candidate;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L929"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L932"
            {
                final __value__ = _certType;
                if (__value__ == ((2 : go.GoInt))) {
                    _chains = (_chains.__append__(go._internal.crypto.x509.X509__appendtofreshchain._appendToFreshChain(_currentChain, _candidate)) : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
                } else if (__value__ == ((1 : go.GoInt))) {
                    var _childChains:go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>> = (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
                    {
                        var __tmp__ = _candidate._buildChains(go._internal.crypto.x509.X509__appendtofreshchain._appendToFreshChain(_currentChain, _candidate), _sigChecks, _opts);
                        _childChains = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    _chains = (_chains.__append__(...(_childChains : Array<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>)) : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L942"
        if ((@:checkr _opts ?? throw "null pointer dereference").roots._findPotentialParents(_c) != null) for (__1 => _root in (@:checkr _opts ?? throw "null pointer dereference").roots._findPotentialParents(_c)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L943"
            _considerCandidate((2 : go.GoInt), _root);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L945"
        if ((@:checkr _opts ?? throw "null pointer dereference").intermediates._findPotentialParents(_c) != null) for (__2 => _intermediate in (@:checkr _opts ?? throw "null pointer dereference").intermediates._findPotentialParents(_c)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L946"
            _considerCandidate((1 : go.GoInt), _intermediate);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L949"
        if (((_chains.length) > (0 : go.GoInt) : Bool)) {
            _err = (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L952"
        if (((_chains.length == (0 : go.GoInt)) && (_err == null) : Bool)) {
            _err = go.Go.asInterface((new go._internal.crypto.x509.X509_unknownauthorityerror.UnknownAuthorityError(_c, _hintErr, _hintCert) : go._internal.crypto.x509.X509_unknownauthorityerror.UnknownAuthorityError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_unknownauthorityerrordotunknownauthorityerror.__type__godot_internaldotcryptodotx509dotX509_unknownauthorityerrordotUnknownAuthorityError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L956"
        return { _0 : _chains, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function verify( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _opts:go._internal.crypto.x509.X509_verifyoptions.VerifyOptions):{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        var _chains = (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L751"
        if (((@:checkr _c ?? throw "null pointer dereference").raw.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L752"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _1 : go._internal.crypto.x509.X509__errnotparsed._errNotParsed };
                _chains = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L754"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _opts.intermediates._len() : Bool)) {
                var __tmp__ = _opts.intermediates._cert(_i), _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L756"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L757"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _1 : go._internal.fmt.Fmt_errorf.errorf(("crypto/x509: error fetching intermediate: %w" : go.GoString), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })) };
                        _chains = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L759"
                if (((@:checkr _c ?? throw "null pointer dereference").raw.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L760"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _1 : go._internal.crypto.x509.X509__errnotparsed._errNotParsed };
                        _chains = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L765"
        if (false) {
            var _systemPool = go._internal.crypto.x509.X509__systemrootspool._systemRootsPool();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L769"
            if ((({
                final value = _opts.roots;
                (value == null || (value : Dynamic).__nil__);
            }) && ((({
                final value = _systemPool;
                (value == null || (value : Dynamic).__nil__);
            }) || (@:checkr _systemPool ?? throw "null pointer dereference")._systemPool : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L770"
                return _c._systemVerify((go.Go.setRef(_opts, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_verifyoptionsdotverifyoptions.__type__godot_internaldotcryptodotx509dotX509_verifyoptionsdotVerifyOptions })) : go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L772"
            if ((({
                final value = _opts.roots;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (@:checkr _opts.roots ?? throw "null pointer dereference")._systemPool : Bool)) {
                var __tmp__ = _c._systemVerify((go.Go.setRef(_opts, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_verifyoptionsdotverifyoptions.__type__godot_internaldotcryptodotx509dotX509_verifyoptionsdotVerifyOptions })) : go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>)), _platformChains:go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L777"
                if (((_err == null) || (_opts.roots._len() == (0 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L778"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : _platformChains, _1 : _err };
                        _chains = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L783"
        if (({
            final value = _opts.roots;
            (value == null || (value : Dynamic).__nil__);
        })) {
            _opts.roots = go._internal.crypto.x509.X509__systemrootspool._systemRootsPool();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L785"
            if (({
                final value = _opts.roots;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L786"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _1 : go.Go.asInterface((new go._internal.crypto.x509.X509_systemrootserror.SystemRootsError(go._internal.crypto.x509.X509__systemrootserr._systemRootsErr) : go._internal.crypto.x509.X509_systemrootserror.SystemRootsError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_systemrootserrordotsystemrootserror.__type__godot_internaldotcryptodotx509dotX509_systemrootserrordotSystemRootsError) };
                    _chains = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        _err = _c._isValid((0 : go.GoInt), (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>), (go.Go.setRef(_opts, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_verifyoptionsdotverifyoptions.__type__godot_internaldotcryptodotx509dotX509_verifyoptionsdotVerifyOptions })) : go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L791"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L792"
            return { _0 : _chains, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L795"
        if (((_opts.dNSName.length) > (0 : go.GoInt) : Bool)) {
            _err = _c.verifyHostname(_opts.dNSName?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L797"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L798"
                return { _0 : _chains, _1 : _err };
            };
        };
        var _candidateChains:go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>> = (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L803"
        if (_opts.roots._contains(_c)) {
            _candidateChains = (new go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>(1, 1, ...[(new go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>(1, 1, ...[_c]) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>)]) : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
        } else {
            {
                var __tmp__ = _c._buildChains((new go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>(1, 1, ...[_c]) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>), (null : go.Pointer<go.GoInt>), (go.Go.setRef(_opts, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_verifyoptionsdotverifyoptions.__type__godot_internaldotcryptodotx509dotX509_verifyoptionsdotVerifyOptions })) : go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>));
                _candidateChains = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L807"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L808"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _1 : _err };
                    _chains = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L812"
        if ((_opts.keyUsages.length) == ((0 : go.GoInt))) {
            _opts.keyUsages = (new go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>(1, 1, ...[(1 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage)]).__setNumber32__() : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L816"
        if (_opts.keyUsages != null) for (__1 => _eku in _opts.keyUsages) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L817"
            if (_eku == ((0 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L820"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : _candidateChains, _1 : (null : go.Error) };
                    _chains = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        _chains = (new go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>((0 : go.GoInt).toBasic(), (_candidateChains.length)) : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L825"
        if (_candidateChains != null) for (__2 => _candidate in _candidateChains) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L826"
            if (go._internal.crypto.x509.X509__checkchainforkeyusage._checkChainForKeyUsage(_candidate, _opts.keyUsages)) {
                _chains = (_chains.__append__(_candidate) : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L831"
        if ((_chains.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L832"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _1 : go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (4 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError) };
                _chains = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L835"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : _chains, _1 : (null : go.Error) };
            _chains = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _isValid( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _certType:go.GoInt, _currentChain:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>, _opts:go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L559"
        if ((((@:checkr _c ?? throw "null pointer dereference").unhandledCriticalExtensions.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L560"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_unhandledcriticalextension.UnhandledCriticalExtension() : go._internal.crypto.x509.X509_unhandledcriticalextension.UnhandledCriticalExtension), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_unhandledcriticalextensiondotunhandledcriticalextension.__type__godot_internaldotcryptodotx509dotX509_unhandledcriticalextensiondotUnhandledCriticalExtension);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L563"
        if (((_currentChain.length) > (0 : go.GoInt) : Bool)) {
            var _child = _currentChain[((_currentChain.length) - (1 : go.GoInt) : go.GoInt)];
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L565"
            if (!go._internal.bytes.Bytes_equal.equal((@:checkr _child ?? throw "null pointer dereference").rawIssuer, (@:checkr _c ?? throw "null pointer dereference").rawSubject)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L566"
                return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (5 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
            };
        };
        var _now = ((@:checkr _opts ?? throw "null pointer dereference").currentTime?.__copy__() : go._internal.time.Time_time.Time);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L571"
        if (_now.isZero()) {
            _now = go._internal.time.Time_now.now()?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L574"
        if (_now.before((@:checkr _c ?? throw "null pointer dereference").notBefore?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L575"
            return go.Go.asInterface(({ cert : _c, reason : (1 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), detail : go._internal.fmt.Fmt_sprintf.sprintf(("current time %s is before %s" : go.GoString), new go.AnyInterface(_now.format(("2006-01-02T15:04:05Z07:00" : go.GoString)), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").notBefore.format(("2006-01-02T15:04:05Z07:00" : go.GoString)), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__() } : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
        } else if (_now.after((@:checkr _c ?? throw "null pointer dereference").notAfter?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L581"
            return go.Go.asInterface(({ cert : _c, reason : (1 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), detail : go._internal.fmt.Fmt_sprintf.sprintf(("current time %s is after %s" : go.GoString), new go.AnyInterface(_now.format(("2006-01-02T15:04:05Z07:00" : go.GoString)), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").notAfter.format(("2006-01-02T15:04:05Z07:00" : go.GoString)), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__() } : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
        };
        var _maxConstraintComparisons = ((@:checkr _opts ?? throw "null pointer dereference").maxConstraintComparisions : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L589"
        if (_maxConstraintComparisons == ((0 : go.GoInt))) {
            _maxConstraintComparisons = (250000 : go.GoInt);
        };
        var _comparisonCount = (0 : go.GoInt);
        var _comparisonCount__pointer__ = go.Go.pointer(_comparisonCount);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L594"
        if (((_certType == (1 : go.GoInt)) || (_certType == (2 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L595"
            if ((_currentChain.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L596"
                return go._internal.errors.Errors_new_.new_(("x509: internal error: empty chain when appending CA cert" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L600"
        if (((((_certType == (1 : go.GoInt)) || (_certType == (2 : go.GoInt)) : Bool)) && _c._hasNameConstraints() : Bool)) {
            var _toCheck = (new go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>(0, 0, ...[]) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L603"
            if (_currentChain != null) for (__1 => _c in _currentChain) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L604"
                if (_c._hasSANExtension()) {
                    _toCheck = (_toCheck.__append__(_c) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L608"
            if (_toCheck != null) for (__2 => _sanCert in _toCheck) {
                var _err = (go._internal.crypto.x509.X509__foreachsan._forEachSAN(_sanCert._getSANExtension(), function(_tag:go.GoInt, _data:go.Slice<go.GoUInt8>):go.Error {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L610"
                    {
                        final __value__ = _tag;
                        if (__value__ == ((1 : go.GoInt))) {
                            var _name = ((_data : go.GoString)?.__copy__() : go.GoString);
                            var __tmp__ = go._internal.crypto.x509.X509__parserfc2821mailbox._parseRFC2821Mailbox(_name?.__copy__()), _mailbox:go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox = __tmp__._0, _ok:Bool = __tmp__._1;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L614"
                            if (!_ok) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L615"
                                return go._internal.fmt.Fmt_errorf.errorf(("x509: cannot parse rfc822Name %q" : go.GoString), new go.AnyInterface(go.Go.asInterface(_mailbox, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_rfc2821mailboxdott_rfc2821mailbox.__type__godot_internaldotcryptodotx509dotX509_t_rfc2821mailboxdotT_rfc2821Mailbox), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_rfc2821mailboxdott_rfc2821mailbox.__type__godot_internaldotcryptodotx509dotX509_t_rfc2821mailboxdotT_rfc2821Mailbox)));
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L618"
                            {
                                var _err = (_c._checkNameConstraints(_comparisonCount__pointer__, _maxConstraintComparisons, ("email address" : go.GoString), _name?.__copy__(), new go.AnyInterface(go.Go.asInterface(_mailbox, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_rfc2821mailboxdott_rfc2821mailbox.__type__godot_internaldotcryptodotx509dotX509_t_rfc2821mailboxdotT_rfc2821Mailbox), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_rfc2821mailboxdott_rfc2821mailbox.__type__godot_internaldotcryptodotx509dotX509_t_rfc2821mailboxdotT_rfc2821Mailbox)), function(_parsedName:go.AnyInterface, _constraint:go.AnyInterface):{ var _0 : Bool; var _1 : go.Error; } {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L620"
                                    return go._internal.crypto.x509.X509__matchemailconstraint._matchEmailConstraint((go.Go.typeAssert(_parsedName, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_rfc2821mailboxdott_rfc2821mailbox.__type__godot_internaldotcryptodotx509dotX509_t_rfc2821mailboxdotT_rfc2821Mailbox) : go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox)?.__copy__(), (go.Go.typeAssert(_constraint, go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString)?.__copy__());
                                }, new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").permittedEmailAddresses, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").excludedEmailAddresses, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })))) : go.Error);
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L622"
                                    return _err;
                                };
                            };
                        } else if (__value__ == ((2 : go.GoInt))) {
                            var _name = ((_data : go.GoString)?.__copy__() : go.GoString);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L627"
                            {
                                var __tmp__ = go._internal.crypto.x509.X509__domaintoreverselabels._domainToReverseLabels(_name?.__copy__()), __3:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                                if (!_ok) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L628"
                                    return go._internal.fmt.Fmt_errorf.errorf(("x509: cannot parse dnsName %q" : go.GoString), new go.AnyInterface(_name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L631"
                            {
                                var _err = (_c._checkNameConstraints(_comparisonCount__pointer__, _maxConstraintComparisons, ("DNS name" : go.GoString), _name?.__copy__(), new go.AnyInterface(_name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), function(_parsedName:go.AnyInterface, _constraint:go.AnyInterface):{ var _0 : Bool; var _1 : go.Error; } {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L633"
                                    return go._internal.crypto.x509.X509__matchdomainconstraint._matchDomainConstraint((go.Go.typeAssert(_parsedName, go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString)?.__copy__(), (go.Go.typeAssert(_constraint, go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString)?.__copy__());
                                }, new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").permittedDNSDomains, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").excludedDNSDomains, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })))) : go.Error);
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L635"
                                    return _err;
                                };
                            };
                        } else if (__value__ == ((6 : go.GoInt))) {
                            var _name = ((_data : go.GoString)?.__copy__() : go.GoString);
                            var __tmp__ = go._internal.net.url.Url_parse.parse(_name?.__copy__()), _uri:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L641"
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L642"
                                return go._internal.fmt.Fmt_errorf.errorf(("x509: internal error: URI SAN %q failed to parse" : go.GoString), new go.AnyInterface(_name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L645"
                            {
                                var _err = (_c._checkNameConstraints(_comparisonCount__pointer__, _maxConstraintComparisons, ("URI" : go.GoString), _name?.__copy__(), new go.AnyInterface(go.Go.asInterface(_uri, _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL }))), function(_parsedName:go.AnyInterface, _constraint:go.AnyInterface):{ var _0 : Bool; var _1 : go.Error; } {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L647"
                                    return go._internal.crypto.x509.X509__matchuriconstraint._matchURIConstraint((go.Go.typeAssert(_parsedName, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>), (go.Go.typeAssert(_constraint, go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString)?.__copy__());
                                }, new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").permittedURIDomains, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").excludedURIDomains, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })))) : go.Error);
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L649"
                                    return _err;
                                };
                            };
                        } else if (__value__ == ((7 : go.GoInt))) {
                            var _ip = (_data : go._internal.net.Net_ip.IP);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L654"
                            {
                                var _l = (_ip.length : go.GoInt);
                                if (((_l != (4 : go.GoInt)) && (_l != (16 : go.GoInt)) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L655"
                                    return go._internal.fmt.Fmt_errorf.errorf(("x509: internal error: IP SAN %x failed to parse" : go.GoString), new go.AnyInterface(_data, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L658"
                            {
                                var _err = (_c._checkNameConstraints(_comparisonCount__pointer__, _maxConstraintComparisons, ("IP address" : go.GoString), (_ip.string() : go.GoString)?.__copy__(), new go.AnyInterface(go.Go.asInterface(_ip, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipdotip.__type__godot_internaldotnetdotNet_ipdotIP), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipdotip.__type__godot_internaldotnetdotNet_ipdotIP)), function(_parsedName:go.AnyInterface, _constraint:go.AnyInterface):{ var _0 : Bool; var _1 : go.Error; } {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L660"
                                    return go._internal.crypto.x509.X509__matchipconstraint._matchIPConstraint((go.Go.typeAssert(_parsedName, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipdotip.__type__godot_internaldotnetdotNet_ipdotIP) : go._internal.net.Net_ip.IP), (go.Go.typeAssert(_constraint, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipnetdotipnet.__type__godot_internaldotnetdotNet_ipnetdotIPNet })) : go.Ref<go._internal.net.Net_ipnet.IPNet>));
                                }, new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").permittedIPRanges, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipnetdotipnet.__type__godot_internaldotnetdotNet_ipnetdotIPNet }) }))), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").excludedIPRanges, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipnetdotipnet.__type__godot_internaldotnetdotNet_ipnetdotIPNet }) })))) : go.Error);
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L662"
                                    return _err;
                                };
                            };
                        } else {};
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L669"
                    return (null : go.Error);
                }) : go.Error);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L672"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L673"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L695"
        if (((_certType == (1 : go.GoInt)) && ((!(@:checkr _c ?? throw "null pointer dereference").basicConstraintsValid || !(@:checkr _c ?? throw "null pointer dereference").isCA : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L696"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (0 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L699"
        if (((@:checkr _c ?? throw "null pointer dereference").basicConstraintsValid && ((@:checkr _c ?? throw "null pointer dereference").maxPathLen >= (0 : go.GoInt) : Bool) : Bool)) {
            var _numIntermediates = ((_currentChain.length) - (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L701"
            if ((_numIntermediates > (@:checkr _c ?? throw "null pointer dereference").maxPathLen : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L702"
                return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (3 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L706"
        if (!go._internal.crypto.x509.X509__boringallowcert._boringAllowCert(_c)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L710"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (4 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L713"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _checkNameConstraints( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _count:go.Pointer<go.GoInt>, _maxConstraintComparisons:go.GoInt, _nameType:go.GoString, _name:go.GoString, _parsedName:go.AnyInterface, _match:(go.AnyInterface, go.AnyInterface) -> { var _0 : Bool; var _1 : go.Error; }, _permitted:go.AnyInterface, _excluded:go.AnyInterface):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        var _excludedValue = (go._internal.reflect.Reflect_valueof.valueOf(_excluded)?.__copy__() : go._internal.reflect.Reflect_value.Value);
        _count.value = (_count.value + (_excludedValue.len()) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L512"
        if ((_count.value > _maxConstraintComparisons : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L513"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (8 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L516"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _excludedValue.len() : Bool)) {
                var _constraint = (_excludedValue.index(_i).interface_() : go.AnyInterface);
var __tmp__ = _match(_parsedName, _constraint), _match:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L519"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L520"
                    return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (2 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), _err.error().__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L523"
                if (_match) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L524"
                    return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (2 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), go._internal.fmt.Fmt_sprintf.sprintf(("%s %q is excluded by constraint %q" : go.GoString), new go.AnyInterface(_nameType, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), _constraint).__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
                };
                _i++;
            };
        };
        var _permittedValue = (go._internal.reflect.Reflect_valueof.valueOf(_permitted)?.__copy__() : go._internal.reflect.Reflect_value.Value);
        _count.value = (_count.value + (_permittedValue.len()) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L531"
        if ((_count.value > _maxConstraintComparisons : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L532"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (8 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
        };
        var _ok = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L536"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _permittedValue.len() : Bool)) {
                var _constraint = (_permittedValue.index(_i).interface_() : go.AnyInterface);
var _err:go.Error = (null : go.Error);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L540"
                {
                    {
                        var __tmp__ = _match(_parsedName, _constraint);
                        _ok = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L541"
                        return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (2 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), _err.error().__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L544"
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L545"
                    break;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L549"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L550"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError(_c, (2 : go._internal.crypto.x509.X509_invalidreason.InvalidReason), go._internal.fmt.Fmt_sprintf.sprintf(("%s %q is not permitted by any constraint" : go.GoString), new go.AnyInterface(_nameType, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__()) : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L553"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _systemVerify( _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _opts:go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>):{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = _c;
        var _chains = (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/root_unix.go#L29"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>), _1 : (null : go.Error) };
            _chains = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
