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
function _parseCertificate(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; } {
        var _cert = (go.Go.setRef((new go._internal.crypto.x509.X509_certificate.Certificate() : go._internal.crypto.x509.X509_certificate.Certificate), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate })) : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>);
        var _input = (_der : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L807"
        if (!_input.readASN1Element((go.Go.setRef(_input, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L808"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed certificate" : go.GoString)) };
        };
        (@:checkr _cert ?? throw "null pointer dereference").raw = _input;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L811"
        if (!_input.readASN1((go.Go.setRef(_input, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L812"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed certificate" : go.GoString)) };
        };
        var _tbs:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L818"
        if (!_input.readASN1Element((go.Go.setRef(_tbs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L819"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed tbs certificate" : go.GoString)) };
        };
        (@:checkr _cert ?? throw "null pointer dereference").rawTBSCertificate = _tbs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L822"
        if (!_tbs.readASN1((go.Go.setRef(_tbs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L823"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed tbs certificate" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L826"
        if (!_tbs.readOptionalASN1Integer(new go.AnyInterface(go.Go.pointer((@:checkr _cert ?? throw "null pointer dereference").version), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }))), (0 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).constructed().contextSpecific(), new go.AnyInterface((0 : go.GoInt), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L827"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed version" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L829"
        if (((@:checkr _cert ?? throw "null pointer dereference").version < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L830"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed version" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L834"
        (@:checkr _cert ?? throw "null pointer dereference").version++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L835"
        if (((@:checkr _cert ?? throw "null pointer dereference").version > (3 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L836"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: invalid version" : go.GoString)) };
        };
        var _serial = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L840"
        if (!_tbs.readASN1Integer(new go.AnyInterface(go.Go.asInterface(_serial, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }))))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L841"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed serial number" : go.GoString)) };
        };
        (@:checkr _cert ?? throw "null pointer dereference").serialNumber = _serial;
        var _sigAISeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L851"
        if (!_tbs.readASN1((go.Go.setRef(_sigAISeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L852"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed signature algorithm identifier" : go.GoString)) };
        };
        var _outerSigAISeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L858"
        if (!_input.readASN1((go.Go.setRef(_outerSigAISeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L859"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed algorithm identifier" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L861"
        if (!go._internal.bytes.Bytes_equal.equal(_outerSigAISeq, _sigAISeq)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L862"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: inner and outer signature algorithm identifiers don\'t match" : go.GoString)) };
        };
        var __tmp__ = go._internal.crypto.x509.X509__parseai._parseAI(_sigAISeq), _sigAI:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L865"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L866"
            return { _0 : null, _1 : _err };
        };
        (@:checkr _cert ?? throw "null pointer dereference").signatureAlgorithm = go._internal.crypto.x509.X509__getsignaturealgorithmfromai._getSignatureAlgorithmFromAI(_sigAI?.__copy__());
        var _issuerSeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L871"
        if (!_tbs.readASN1Element((go.Go.setRef(_issuerSeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L872"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed issuer" : go.GoString)) };
        };
        (@:checkr _cert ?? throw "null pointer dereference").rawIssuer = _issuerSeq;
        var __tmp__ = go._internal.crypto.x509.X509__parsename._parseName(_issuerSeq), _issuerRDNs:go.Ref<go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L876"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L877"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L879"
        (@:checkr _cert ?? throw "null pointer dereference").issuer.fillFromRDNSequence(_issuerRDNs);
        var _validity:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L882"
        if (!_tbs.readASN1((go.Go.setRef(_validity, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L883"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed validity" : go.GoString)) };
        };
        {
            var __tmp__ = go._internal.crypto.x509.X509__parsevalidity._parseValidity(_validity);
            (@:checkr _cert ?? throw "null pointer dereference").notBefore = @:tmpset0 __tmp__._0?.__copy__();
            (@:checkr _cert ?? throw "null pointer dereference").notAfter = @:tmpset0 __tmp__._1?.__copy__();
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L886"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L887"
            return { _0 : null, _1 : _err };
        };
        var _subjectSeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L891"
        if (!_tbs.readASN1Element((go.Go.setRef(_subjectSeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L892"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed issuer" : go.GoString)) };
        };
        (@:checkr _cert ?? throw "null pointer dereference").rawSubject = _subjectSeq;
        var __tmp__ = go._internal.crypto.x509.X509__parsename._parseName(_subjectSeq), _subjectRDNs:go.Ref<go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L896"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L897"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L899"
        (@:checkr _cert ?? throw "null pointer dereference").subject.fillFromRDNSequence(_subjectRDNs);
        var _spki:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L902"
        if (!_tbs.readASN1Element((go.Go.setRef(_spki, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L903"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed spki" : go.GoString)) };
        };
        (@:checkr _cert ?? throw "null pointer dereference").rawSubjectPublicKeyInfo = _spki;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L906"
        if (!_spki.readASN1((go.Go.setRef(_spki, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L907"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed spki" : go.GoString)) };
        };
        var _pkAISeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L910"
        if (!_spki.readASN1((go.Go.setRef(_pkAISeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L911"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed public key algorithm identifier" : go.GoString)) };
        };
        var __tmp__ = go._internal.crypto.x509.X509__parseai._parseAI(_pkAISeq), _pkAI:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L914"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L915"
            return { _0 : null, _1 : _err };
        };
        (@:checkr _cert ?? throw "null pointer dereference").publicKeyAlgorithm = go._internal.crypto.x509.X509__getpublickeyalgorithmfromoid._getPublicKeyAlgorithmFromOID(_pkAI.algorithm);
        var _spk:go._internal.encoding.asn1.Asn1_bitstring.BitString = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L919"
        if (!_spki.readASN1BitString((go.Go.setRef(_spk, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString })) : go.Ref<go._internal.encoding.asn1.Asn1_bitstring.BitString>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L920"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed subjectPublicKey" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L922"
        if ((@:checkr _cert ?? throw "null pointer dereference").publicKeyAlgorithm != ((0 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
            {
                var __tmp__ = go._internal.crypto.x509.X509__parsepublickey._parsePublicKey((go.Go.setRef(({ algorithm : _pkAI?.__copy__(), publicKey : _spk?.__copy__() } : go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo })) : go.Ref<go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo>));
                (@:checkr _cert ?? throw "null pointer dereference").publicKey = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L927"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L928"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L932"
        if (((@:checkr _cert ?? throw "null pointer dereference").version > (1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L933"
            if (!_tbs.skipOptionalASN1((1 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L934"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed issuerUniqueID" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L936"
            if (!_tbs.skipOptionalASN1((2 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).contextSpecific())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L937"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed subjectUniqueID" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L939"
            if ((@:checkr _cert ?? throw "null pointer dereference").version == ((3 : go.GoInt))) {
                var _extensions:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                var _present:Bool = false, _present__pointer__ = go.Go.pointer(_present);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L942"
                if (!_tbs.readOptionalASN1((go.Go.setRef(_extensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _present__pointer__, (3 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).constructed().contextSpecific())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L943"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extensions" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L945"
                if (_present) {
                    var _seenExts = (({
                        final x = new go.GoMap.GoStringMap<Bool>();
                        x.__defaultValue__ = () -> false;
                        {};
                        x;
                    } : go.GoMap<go.GoString, Bool>) : go.GoMap<go.GoString, Bool>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L947"
                    if (!_extensions.readASN1((go.Go.setRef(_extensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L948"
                        return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extensions" : go.GoString)) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L950"
                    while (!_extensions.empty()) {
                        var _extension:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L952"
                        if (!_extensions.readASN1((go.Go.setRef(_extension, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L953"
                            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extension" : go.GoString)) };
                        };
                        var __tmp__ = go._internal.crypto.x509.X509__parseextension._parseExtension(_extension), _ext:go._internal.crypto.x509.pkix.Pkix_extension.Extension = __tmp__._0, _err:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L956"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L957"
                            return { _0 : null, _1 : _err };
                        };
                        var _oidStr = ((_ext.id.string() : go.GoString)?.__copy__() : go.GoString);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L960"
                        if ((_seenExts[_oidStr] ?? false)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L961"
                            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: certificate contains duplicate extensions" : go.GoString)) };
                        };
                        _seenExts[_oidStr] = true;
                        (@:checkr _cert ?? throw "null pointer dereference").extensions = ((@:checkr _cert ?? throw "null pointer dereference").extensions.__append__(_ext?.__copy__()) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
                    };
                    _err = go._internal.crypto.x509.X509__processextensions._processExtensions(_cert);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L967"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L968"
                        return { _0 : null, _1 : _err };
                    };
                };
            };
        };
        var _signature:go._internal.encoding.asn1.Asn1_bitstring.BitString = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L975"
        if (!_input.readASN1BitString((go.Go.setRef(_signature, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString })) : go.Ref<go._internal.encoding.asn1.Asn1_bitstring.BitString>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L976"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed signature" : go.GoString)) };
        };
        (@:checkr _cert ?? throw "null pointer dereference").signature = _signature.rightAlign();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L980"
        return { _0 : _cert, _1 : (null : go.Error) };
    }
