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
function _parseCertificateRequest(_in:go.Ref<go._internal.crypto.x509.X509_t_certificaterequest.T_certificateRequest>):{ var _0 : go.Ref<go._internal.crypto.x509.X509_certificaterequest.CertificateRequest>; var _1 : go.Error; } {
        var _out = (go.Go.setRef(({ raw : (@:checkr _in ?? throw "null pointer dereference").raw, rawTBSCertificateRequest : (@:checkr _in ?? throw "null pointer dereference").tBSCSR.raw, rawSubjectPublicKeyInfo : (@:checkr _in ?? throw "null pointer dereference").tBSCSR.publicKey.raw, rawSubject : (@:checkr _in ?? throw "null pointer dereference").tBSCSR.subject.fullBytes, signature : (@:checkr _in ?? throw "null pointer dereference").signatureValue.rightAlign(), signatureAlgorithm : go._internal.crypto.x509.X509__getsignaturealgorithmfromai._getSignatureAlgorithmFromAI((@:checkr _in ?? throw "null pointer dereference").signatureAlgorithm?.__copy__()), publicKeyAlgorithm : go._internal.crypto.x509.X509__getpublickeyalgorithmfromoid._getPublicKeyAlgorithmFromOID((@:checkr _in ?? throw "null pointer dereference").tBSCSR.publicKey.algorithm.algorithm), version : (@:checkr _in ?? throw "null pointer dereference").tBSCSR.version, attributes : go._internal.crypto.x509.X509__parserawattributes._parseRawAttributes((@:checkr _in ?? throw "null pointer dereference").tBSCSR.rawAttributes) } : go._internal.crypto.x509.X509_certificaterequest.CertificateRequest), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificaterequestdotcertificaterequest.__type__godot_internaldotcryptodotx509dotX509_certificaterequestdotCertificateRequest })) : go.Ref<go._internal.crypto.x509.X509_certificaterequest.CertificateRequest>);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2120"
        if ((@:checkr _out ?? throw "null pointer dereference").publicKeyAlgorithm != ((0 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
            {
                var __tmp__ = go._internal.crypto.x509.X509__parsepublickey._parsePublicKey((go.Go.setRef((@:checkr _in ?? throw "null pointer dereference").tBSCSR.publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo })) : go.Ref<go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo>));
                (@:checkr _out ?? throw "null pointer dereference").publicKey = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2122"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2123"
                return { _0 : null, _1 : _err };
            };
        };
        var _subject:go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence = (new go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence(0, 0) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2128"
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal((@:checkr _in ?? throw "null pointer dereference").tBSCSR.subject.fullBytes, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_subject, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_rdnsequencedotrdnsequence.__type__godot_internaldotcryptodotx509dotpkixdotPkix_rdnsequencedotRDNSequence })) : go.Ref<go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_rdnsequencedotrdnsequence.__type__godot_internaldotcryptodotx509dotpkixdotPkix_rdnsequencedotRDNSequence), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_rdnsequencedotrdnsequence.__type__godot_internaldotcryptodotx509dotpkixdotPkix_rdnsequencedotRDNSequence })))), _rest:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2129"
                return { _0 : null, _1 : _err };
            } else if ((_rest.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2131"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: trailing data after X.509 Subject" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2134"
        (@:checkr _out ?? throw "null pointer dereference").subject.fillFromRDNSequence((go.Go.setRef(_subject, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_rdnsequencedotrdnsequence.__type__godot_internaldotcryptodotx509dotpkixdotPkix_rdnsequencedotRDNSequence })) : go.Ref<go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2136"
        {
            {
                var __tmp__ = go._internal.crypto.x509.X509__parsecsrextensions._parseCSRExtensions((@:checkr _in ?? throw "null pointer dereference").tBSCSR.rawAttributes);
                (@:checkr _out ?? throw "null pointer dereference").extensions = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2137"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2140"
        if ((@:checkr _out ?? throw "null pointer dereference").extensions != null) for (__1 => _extension in (@:checkr _out ?? throw "null pointer dereference").extensions) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2141"
            if (_extension.id.equal(go._internal.crypto.x509.X509__oidextensionsubjectaltname._oidExtensionSubjectAltName)) {
                {
                    var __tmp__ = go._internal.crypto.x509.X509__parsesanextension._parseSANExtension(_extension.value);
                    (@:checkr _out ?? throw "null pointer dereference").dNSNames = @:tmpset0 __tmp__._0;
                    (@:checkr _out ?? throw "null pointer dereference").emailAddresses = @:tmpset0 __tmp__._1;
                    (@:checkr _out ?? throw "null pointer dereference").iPAddresses = @:tmpset0 __tmp__._2;
                    (@:checkr _out ?? throw "null pointer dereference").uRIs = @:tmpset0 __tmp__._3;
                    _err = @:tmpset0 __tmp__._4;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2144"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2145"
                    return { _0 : null, _1 : _err };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2150"
        return { _0 : _out, _1 : (null : go.Error) };
    }
