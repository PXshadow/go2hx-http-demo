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
function createRevocationList(_rand:go._internal.io.Io_reader.Reader, _template:go.Ref<go._internal.crypto.x509.X509_revocationlist.RevocationList>, _issuer:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _priv:go._internal.crypto.Crypto_signer.Signer):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2293"
        if (({
            final value = _template;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2294"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: template can not be nil" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2296"
        if (({
            final value = _issuer;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2297"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: issuer can not be nil" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2299"
        if ((((@:checkr _issuer ?? throw "null pointer dereference").keyUsage & (64 : go._internal.crypto.x509.X509_keyusage.KeyUsage) : go._internal.crypto.x509.X509_keyusage.KeyUsage)) == ((0 : go._internal.crypto.x509.X509_keyusage.KeyUsage))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2300"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: issuer must have the crlSign key usage bit set" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2302"
        if (((@:checkr _issuer ?? throw "null pointer dereference").subjectKeyId.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2303"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: issuer certificate doesn\'t contain a subject key identifier" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2305"
        if ((@:checkr _template ?? throw "null pointer dereference").nextUpdate.before((@:checkr _template ?? throw "null pointer dereference").thisUpdate?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2306"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: template.ThisUpdate is after template.NextUpdate" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2308"
        if (({
            final value = (@:checkr _template ?? throw "null pointer dereference").number;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2309"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: template contains nil Number field" : go.GoString)) };
        };
        var __tmp__ = go._internal.crypto.x509.X509__signingparamsforpublickey._signingParamsForPublicKey(_priv.public_(), (@:checkr _template ?? throw "null pointer dereference").signatureAlgorithm), _hashFunc:go._internal.crypto.Crypto_hash.Hash = __tmp__._0, _signatureAlgorithm:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2313"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2314"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var _revokedCerts:go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2320"
        if (((((@:checkr _template ?? throw "null pointer dereference").revokedCertificates.length) > (0 : go.GoInt) : Bool) && ((@:checkr _template ?? throw "null pointer dereference").revokedCertificateEntries.length == (0 : go.GoInt)) : Bool)) {
            _revokedCerts = (new go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>(((@:checkr _template ?? throw "null pointer dereference").revokedCertificates.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... (((@:checkr _template ?? throw "null pointer dereference").revokedCertificates.length : go.GoInt).toBasic() > 0 ? ((@:checkr _template ?? throw "null pointer dereference").revokedCertificates.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate)]) : go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2323"
            if ((@:checkr _template ?? throw "null pointer dereference").revokedCertificates != null) for (_i => _rc in (@:checkr _template ?? throw "null pointer dereference").revokedCertificates) {
                _rc.revocationTime = _rc.revocationTime.uTC()?.__copy__();
                _revokedCerts[(_i : go.GoInt)] = _rc?.__copy__();
            };
        } else {
            _revokedCerts = (new go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>(((@:checkr _template ?? throw "null pointer dereference").revokedCertificateEntries.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... (((@:checkr _template ?? throw "null pointer dereference").revokedCertificateEntries.length : go.GoInt).toBasic() > 0 ? ((@:checkr _template ?? throw "null pointer dereference").revokedCertificateEntries.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate)]) : go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2331"
            if ((@:checkr _template ?? throw "null pointer dereference").revokedCertificateEntries != null) for (_i => _rce in (@:checkr _template ?? throw "null pointer dereference").revokedCertificateEntries) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2332"
                if (({
                    final value = _rce.serialNumber;
                    (value == null || (value : Dynamic).__nil__);
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2333"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: template contains entry with nil SerialNumber field" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2335"
                if (_rce.revocationTime.isZero()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2336"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: template contains entry with zero RevocationTime field" : go.GoString)) };
                };
                var _rc = ({ serialNumber : _rce.serialNumber, revocationTime : _rce.revocationTime.uTC()?.__copy__() } : go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate);
                var _exts = (new go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>((0 : go.GoInt).toBasic(), (_rce.extraExtensions.length), ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > (_rce.extraExtensions.length) ? (0 : go.GoInt).toBasic() : (_rce.extraExtensions.length) : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_extension.Extension)]) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2347"
                if (_rce.extraExtensions != null) for (__1 => _ext in _rce.extraExtensions) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2348"
                    if (_ext.id.equal(go._internal.crypto.x509.X509__oidextensionreasoncode._oidExtensionReasonCode)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2349"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: template contains entry with ReasonCode ExtraExtension; use ReasonCode field instead" : go.GoString)) };
                    };
                    _exts = (_exts.__append__(_ext?.__copy__()) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2356"
                if (_rce.reasonCode != ((0 : go.GoInt))) {
                    var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface((_rce.reasonCode : go._internal.encoding.asn1.Asn1_enumerated.Enumerated), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_enumerateddotenumerated.__type__godot_internaldotencodingdotasn1dotAsn1_enumerateddotEnumerated))), _reasonBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2358"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2359"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                    };
                    _exts = (_exts.__append__(({ id : go._internal.crypto.x509.X509__oidextensionreasoncode._oidExtensionReasonCode, value : _reasonBytes } : go._internal.crypto.x509.pkix.Pkix_extension.Extension)) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2368"
                if (((_exts.length) > (0 : go.GoInt) : Bool)) {
                    _rc.extensions = _exts;
                };
                _revokedCerts[(_i : go.GoInt)] = _rc?.__copy__();
            };
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(({ id : (@:checkr _issuer ?? throw "null pointer dereference").subjectKeyId } : go._internal.crypto.x509.X509_t_authkeyid.T_authKeyId), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_authkeyiddott_authkeyid.__type__godot_internaldotcryptodotx509dotX509_t_authkeyiddotT_authKeyId), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_authkeyiddott_authkeyid.__type__godot_internaldotcryptodotx509dotX509_t_authkeyiddotT_authKeyId))), _aki:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2376"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2377"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2380"
        {
            var _numBytes = (@:checkr _template ?? throw "null pointer dereference").number.bytes();
            if ((((_numBytes.length) > (20 : go.GoInt) : Bool) || (((_numBytes.length == (20 : go.GoInt)) && ((_numBytes[(0 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) != (0 : go.GoUInt8)) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2381"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: CRL number exceeds 20 octets" : go.GoString)) };
            };
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface((@:checkr _template ?? throw "null pointer dereference").number, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })))), _crlNum:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2384"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2385"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var __tmp__ = go._internal.crypto.x509.X509__subjectbytes._subjectBytes(_issuer), _issuerSubject:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2390"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2391"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var _tbsCertList = ({ version : (1 : go.GoInt), signature : _signatureAlgorithm?.__copy__(), issuer : ({ fullBytes : _issuerSubject } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue), thisUpdate : (@:checkr _template ?? throw "null pointer dereference").thisUpdate.uTC()?.__copy__(), nextUpdate : (@:checkr _template ?? throw "null pointer dereference").nextUpdate.uTC()?.__copy__(), extensions : (new go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>(2, 2, ...[({ id : go._internal.crypto.x509.X509__oidextensionauthoritykeyid._oidExtensionAuthorityKeyId, value : _aki } : go._internal.crypto.x509.pkix.Pkix_extension.Extension), ({ id : go._internal.crypto.x509.X509__oidextensioncrlnumber._oidExtensionCRLNumber, value : _crlNum } : go._internal.crypto.x509.pkix.Pkix_extension.Extension)].concat([for (i in 2 ... (2 > 2 ? 2 : 2 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.pkix.Pkix_extension.Extension)])) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>) } : go._internal.crypto.x509.X509_t_tbscertificatelist.T_tbsCertificateList);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2411"
        if (((_revokedCerts.length) > (0 : go.GoInt) : Bool)) {
            _tbsCertList.revokedCertificates = _revokedCerts;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2415"
        if ((((@:checkr _template ?? throw "null pointer dereference").extraExtensions.length) > (0 : go.GoInt) : Bool)) {
            _tbsCertList.extensions = (_tbsCertList.extensions.__append__(...((@:checkr _template ?? throw "null pointer dereference").extraExtensions : Array<go._internal.crypto.x509.pkix.Pkix_extension.Extension>)) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_tbsCertList, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_tbscertificatelistdott_tbscertificatelist.__type__godot_internaldotcryptodotx509dotX509_t_tbscertificatelistdotT_tbsCertificateList), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_tbscertificatelistdott_tbscertificatelist.__type__godot_internaldotcryptodotx509dotX509_t_tbscertificatelistdotT_tbsCertificateList))), _tbsCertListContents:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2420"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2421"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        _tbsCertList.raw = _tbsCertListContents;
        var _input = _tbsCertListContents;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2429"
        if (_hashFunc != ((0u32 : go._internal.crypto.Crypto_hash.Hash))) {
            var _h = (_hashFunc.new_() : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2431"
            _h.write(_tbsCertListContents);
            _input = _h.sum((null : go.Slice<go.GoUInt8>));
        };
        var _signerOpts:go._internal.crypto.Crypto_signeropts.SignerOpts = go.Go.asInterface(_hashFunc, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2435"
        if ((@:checkr _template ?? throw "null pointer dereference").signatureAlgorithm._isRSAPSS()) {
            _signerOpts = go.Go.asInterface((go.Go.setRef(({ saltLength : (-1 : go.GoInt), hash : _hashFunc } : go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions }));
        };
        var __tmp__ = _priv.sign(_rand, _input, _signerOpts), _signature:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2443"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2444"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2447"
        return go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(({ tBSCertList : _tbsCertList?.__copy__(), signatureAlgorithm : _signatureAlgorithm?.__copy__(), signatureValue : ({ bytes : _signature, bitLength : ((_signature.length) * (8 : go.GoInt) : go.GoInt) } : go._internal.encoding.asn1.Asn1_bitstring.BitString) } : go._internal.crypto.x509.X509_t_certificatelist.T_certificateList), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificatelistdott_certificatelist.__type__godot_internaldotcryptodotx509dotX509_t_certificatelistdotT_certificateList), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificatelistdott_certificatelist.__type__godot_internaldotcryptodotx509dotX509_t_certificatelistdotT_certificateList)));
    }
