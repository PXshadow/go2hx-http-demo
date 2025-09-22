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
function _getSignatureAlgorithmFromAI(_ai:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier):go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L407"
        if (_ai.algorithm.equal(go._internal.crypto.x509.X509__oidsignatureed25519._oidSignatureEd25519)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L410"
            if ((_ai.parameters.fullBytes.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L411"
                return (0 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L415"
        if (!_ai.algorithm.equal(go._internal.crypto.x509.X509__oidsignaturersapss._oidSignatureRSAPSS)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L416"
            if (go._internal.crypto.x509.X509__signaturealgorithmdetails._signatureAlgorithmDetails != null) for (__1 => _details in go._internal.crypto.x509.X509__signaturealgorithmdetails._signatureAlgorithmDetails) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L417"
                if (_ai.algorithm.equal(_details._oid)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L418"
                    return _details._algo;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L421"
            return (0 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
        };
        var _params:go._internal.crypto.x509.X509_t_pssparameters.T_pssParameters = ({} : go._internal.crypto.x509.X509_t_pssparameters.T_pssParameters);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L428"
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_ai.parameters.fullBytes, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_params, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pssparametersdott_pssparameters.__type__godot_internaldotcryptodotx509dotX509_t_pssparametersdotT_pssParameters })) : go.Ref<go._internal.crypto.x509.X509_t_pssparameters.T_pssParameters>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pssparametersdott_pssparameters.__type__godot_internaldotcryptodotx509dotX509_t_pssparametersdotT_pssParameters), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pssparametersdott_pssparameters.__type__godot_internaldotcryptodotx509dotX509_t_pssparametersdotT_pssParameters })))), __1:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L429"
                return (0 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
            };
        };
        var _mgf1HashFunc:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L433"
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_params.mGF.parameters.fullBytes, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_mgf1HashFunc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_algorithmidentifierdotalgorithmidentifier.__type__godot_internaldotcryptodotx509dotpkixdotPkix_algorithmidentifierdotAlgorithmIdentifier })) : go.Ref<go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_algorithmidentifierdotalgorithmidentifier.__type__godot_internaldotcryptodotx509dotpkixdotPkix_algorithmidentifierdotAlgorithmIdentifier), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_algorithmidentifierdotalgorithmidentifier.__type__godot_internaldotcryptodotx509dotpkixdotPkix_algorithmidentifierdotAlgorithmIdentifier })))), __2:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L434"
                return (0 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L442"
        if ((((((((_params.hash.parameters.fullBytes.length != (0 : go.GoInt)) && !go._internal.bytes.Bytes_equal.equal(_params.hash.parameters.fullBytes, go._internal.encoding.asn1.Asn1_nullbytes.nullBytes) : Bool)) || !_params.mGF.algorithm.equal(go._internal.crypto.x509.X509__oidmgf1._oidMGF1) : Bool) || !_mgf1HashFunc.algorithm.equal(_params.hash.algorithm) : Bool) || (((_mgf1HashFunc.parameters.fullBytes.length != (0 : go.GoInt)) && !go._internal.bytes.Bytes_equal.equal(_mgf1HashFunc.parameters.fullBytes, go._internal.encoding.asn1.Asn1_nullbytes.nullBytes) : Bool)) : Bool) || (_params.trailerField != (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L447"
            return (0 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L450"
        if ((_params.hash.algorithm.equal(go._internal.crypto.x509.X509__oidsha256._oidSHA256) && (_params.saltLength == (32 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L452"
            return (13 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
        } else if ((_params.hash.algorithm.equal(go._internal.crypto.x509.X509__oidsha384._oidSHA384) && (_params.saltLength == (48 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L454"
            return (14 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
        } else if ((_params.hash.algorithm.equal(go._internal.crypto.x509.X509__oidsha512._oidSHA512) && (_params.saltLength == (64 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L456"
            return (15 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L459"
        return (0 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
    }
