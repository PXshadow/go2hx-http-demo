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
function parseRevocationList(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.X509_revocationlist.RevocationList>; var _1 : go.Error; } {
        var _rl = (go.Go.setRef((new go._internal.crypto.x509.X509_revocationlist.RevocationList() : go._internal.crypto.x509.X509_revocationlist.RevocationList), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_revocationlistdotrevocationlist.__type__godot_internaldotcryptodotx509dotX509_revocationlistdotRevocationList })) : go.Ref<go._internal.crypto.x509.X509_revocationlist.RevocationList>);
        var _input = (_der : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1023"
        if (!_input.readASN1Element((go.Go.setRef(_input, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1024"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed crl" : go.GoString)) };
        };
        (@:checkr _rl ?? throw "null pointer dereference").raw = _input;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1027"
        if (!_input.readASN1((go.Go.setRef(_input, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1028"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed crl" : go.GoString)) };
        };
        var _tbs:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1034"
        if (!_input.readASN1Element((go.Go.setRef(_tbs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1035"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed tbs crl" : go.GoString)) };
        };
        (@:checkr _rl ?? throw "null pointer dereference").rawTBSRevocationList = _tbs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1038"
        if (!_tbs.readASN1((go.Go.setRef(_tbs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1039"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed tbs crl" : go.GoString)) };
        };
        var _version:go.GoInt = (0 : go.GoInt), _version__pointer__ = go.Go.pointer(_version);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1043"
        if (!_tbs.peekASN1Tag((2 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1044"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: unsupported crl version" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1046"
        if (!_tbs.readASN1Integer(new go.AnyInterface(_version__pointer__, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }))))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1047"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed crl" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1049"
        if (_version != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1050"
            return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: unsupported crl version: %d" : go.GoString), new go.AnyInterface(_version, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))) };
        };
        var _sigAISeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1054"
        if (!_tbs.readASN1((go.Go.setRef(_sigAISeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1055"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed signature algorithm identifier" : go.GoString)) };
        };
        var _outerSigAISeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1061"
        if (!_input.readASN1((go.Go.setRef(_outerSigAISeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1062"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed algorithm identifier" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1064"
        if (!go._internal.bytes.Bytes_equal.equal(_outerSigAISeq, _sigAISeq)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1065"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: inner and outer signature algorithm identifiers don\'t match" : go.GoString)) };
        };
        var __tmp__ = go._internal.crypto.x509.X509__parseai._parseAI(_sigAISeq), _sigAI:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1068"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1069"
            return { _0 : null, _1 : _err };
        };
        (@:checkr _rl ?? throw "null pointer dereference").signatureAlgorithm = go._internal.crypto.x509.X509__getsignaturealgorithmfromai._getSignatureAlgorithmFromAI(_sigAI?.__copy__());
        var _signature:go._internal.encoding.asn1.Asn1_bitstring.BitString = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1074"
        if (!_input.readASN1BitString((go.Go.setRef(_signature, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString })) : go.Ref<go._internal.encoding.asn1.Asn1_bitstring.BitString>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1075"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed signature" : go.GoString)) };
        };
        (@:checkr _rl ?? throw "null pointer dereference").signature = _signature.rightAlign();
        var _issuerSeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1080"
        if (!_tbs.readASN1Element((go.Go.setRef(_issuerSeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1081"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed issuer" : go.GoString)) };
        };
        (@:checkr _rl ?? throw "null pointer dereference").rawIssuer = _issuerSeq;
        var __tmp__ = go._internal.crypto.x509.X509__parsename._parseName(_issuerSeq), _issuerRDNs:go.Ref<go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1085"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1086"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1088"
        (@:checkr _rl ?? throw "null pointer dereference").issuer.fillFromRDNSequence(_issuerRDNs);
        {
            var __tmp__ = go._internal.crypto.x509.X509__parsetime._parseTime((go.Go.setRef(_tbs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>));
            (@:checkr _rl ?? throw "null pointer dereference").thisUpdate = @:tmpset0 __tmp__._0?.__copy__();
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1091"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1092"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1094"
        if ((_tbs.peekASN1Tag((24 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag)) || _tbs.peekASN1Tag((23 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag)) : Bool)) {
            {
                var __tmp__ = go._internal.crypto.x509.X509__parsetime._parseTime((go.Go.setRef(_tbs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>));
                (@:checkr _rl ?? throw "null pointer dereference").nextUpdate = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1096"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1097"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1101"
        if (_tbs.peekASN1Tag((48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            var _revokedSeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1103"
            if (!_tbs.readASN1((go.Go.setRef(_revokedSeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1104"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed crl" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1106"
            while (!_revokedSeq.empty()) {
                var _rce = (new go._internal.crypto.x509.X509_revocationlistentry.RevocationListEntry() : go._internal.crypto.x509.X509_revocationlistentry.RevocationListEntry);
                var _certSeq:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1110"
                if (!_revokedSeq.readASN1Element((go.Go.setRef(_certSeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1111"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed crl" : go.GoString)) };
                };
                _rce.raw = _certSeq;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1114"
                if (!_certSeq.readASN1((go.Go.setRef(_certSeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1115"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed crl" : go.GoString)) };
                };
                _rce.serialNumber = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1119"
                if (!_certSeq.readASN1Integer(new go.AnyInterface(go.Go.asInterface(_rce.serialNumber, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }))))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1120"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed serial number" : go.GoString)) };
                };
                {
                    var __tmp__ = go._internal.crypto.x509.X509__parsetime._parseTime((go.Go.setRef(_certSeq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>));
                    _rce.revocationTime = @:tmpset0 __tmp__._0?.__copy__();
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1123"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1124"
                    return { _0 : null, _1 : _err };
                };
                var _extensions:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                var _present:Bool = false, _present__pointer__ = go.Go.pointer(_present);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1128"
                if (!_certSeq.readOptionalASN1((go.Go.setRef(_extensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _present__pointer__, (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1129"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extensions" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1131"
                if (_present) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1132"
                    while (!_extensions.empty()) {
                        var _extension:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1134"
                        if (!_extensions.readASN1((go.Go.setRef(_extension, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1135"
                            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extension" : go.GoString)) };
                        };
                        var __tmp__ = go._internal.crypto.x509.X509__parseextension._parseExtension(_extension), _ext:go._internal.crypto.x509.pkix.Pkix_extension.Extension = __tmp__._0, _err:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1138"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1139"
                            return { _0 : null, _1 : _err };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1141"
                        if (_ext.id.equal(go._internal.crypto.x509.X509__oidextensionreasoncode._oidExtensionReasonCode)) {
                            var _val = (_ext.value : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1143"
                            if (!_val.readASN1Enum(go.Go.pointer(_rce.reasonCode))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1144"
                                return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: malformed reasonCode extension" : go.GoString)) };
                            };
                        };
                        _rce.extensions = (_rce.extensions.__append__(_ext?.__copy__()) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
                    };
                };
                (@:checkr _rl ?? throw "null pointer dereference").revokedCertificateEntries = ((@:checkr _rl ?? throw "null pointer dereference").revokedCertificateEntries.__append__(_rce?.__copy__()) : go.Slice<go._internal.crypto.x509.X509_revocationlistentry.RevocationListEntry>);
                var _rcDeprecated = ({ serialNumber : _rce.serialNumber, revocationTime : _rce.revocationTime?.__copy__(), extensions : _rce.extensions } : go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate);
                (@:checkr _rl ?? throw "null pointer dereference").revokedCertificates = ((@:checkr _rl ?? throw "null pointer dereference").revokedCertificates.__append__(_rcDeprecated?.__copy__()) : go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>);
            };
        };
        var _extensions:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        var _present:Bool = false, _present__pointer__ = go.Go.pointer(_present);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1163"
        if (!_tbs.readOptionalASN1((go.Go.setRef(_extensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), _present__pointer__, (0 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag).constructed().contextSpecific())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1164"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extensions" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1166"
        if (_present) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1167"
            if (!_extensions.readASN1((go.Go.setRef(_extensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1168"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extensions" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1170"
            while (!_extensions.empty()) {
                var _extension:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1172"
                if (!_extensions.readASN1((go.Go.setRef(_extension, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1173"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed extension" : go.GoString)) };
                };
                var __tmp__ = go._internal.crypto.x509.X509__parseextension._parseExtension(_extension), _ext:go._internal.crypto.x509.pkix.Pkix_extension.Extension = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1176"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1177"
                    return { _0 : null, _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1179"
                if (_ext.id.equal(go._internal.crypto.x509.X509__oidextensionauthoritykeyid._oidExtensionAuthorityKeyId)) {
                    (@:checkr _rl ?? throw "null pointer dereference").authorityKeyId = _ext.value;
                } else if (_ext.id.equal(go._internal.crypto.x509.X509__oidextensioncrlnumber._oidExtensionCRLNumber)) {
                    var _value = (_ext.value : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    (@:checkr _rl ?? throw "null pointer dereference").number = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1184"
                    if (!_value.readASN1Integer(new go.AnyInterface(go.Go.asInterface((@:checkr _rl ?? throw "null pointer dereference").number, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }))))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1185"
                        return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: malformed crl number" : go.GoString)) };
                    };
                };
                (@:checkr _rl ?? throw "null pointer dereference").extensions = ((@:checkr _rl ?? throw "null pointer dereference").extensions.__append__(_ext?.__copy__()) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1192"
        return { _0 : _rl, _1 : (null : go.Error) };
    }
