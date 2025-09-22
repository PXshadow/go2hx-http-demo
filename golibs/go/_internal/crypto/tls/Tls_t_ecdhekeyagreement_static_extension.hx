package go._internal.crypto.tls;
import go._internal.internal.cpu.Cpu;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.fmt.Fmt;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.crypto.rsa.Rsa;
import go._internal.io.Io;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.rc4.Rc4;
import go._internal.crypto.des.Des;
import go._internal.crypto.cipher.Cipher;
import go._internal.crypto.aes.Aes;
import go._internal.crypto.sha1.Sha1;
import go._internal.crypto.hmac.Hmac;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.internal.boring.Boring;
import _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305;
import go._internal.container.list.List;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.bytes.Bytes;
import go._internal.crypto.md5.Md5;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.crypto.sha512.Sha512;
import go._internal.context.Context;
import go._internal.os.Os;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.x509.X509;
import go._internal.runtime.Runtime;
import _internal.golangdotorg.x.crypto.hkdf.Hkdf;
import go._internal.crypto.rand.Rand;
import go._internal.time.Time;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte;
@:keep @:allow(go._internal.crypto.tls.Tls.T_ecdheKeyAgreement_asInterface) class T_ecdheKeyAgreement_static_extension {
    @:keep
    @:tdfield
    static public function _generateClientKeyExchange( _ka:go.Ref<go._internal.crypto.tls.Tls_t_ecdhekeyagreement.T_ecdheKeyAgreement>, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>; var _2 : go.Error; } {
        @:recv var _ka:go.Ref<go._internal.crypto.tls.Tls_t_ecdhekeyagreement.T_ecdheKeyAgreement> = _ka;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L361"
        if (({
            final value = (@:checkr _ka ?? throw "null pointer dereference")._ckx;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L362"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : null, _2 : go._internal.errors.Errors_new_.new_(("tls: missing ServerKeyExchange message" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L365"
        return { _0 : (@:checkr _ka ?? throw "null pointer dereference")._preMasterSecret, _1 : (@:checkr _ka ?? throw "null pointer dereference")._ckx, _2 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _processServerKeyExchange( _ka:go.Ref<go._internal.crypto.tls.Tls_t_ecdhekeyagreement.T_ecdheKeyAgreement>, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _serverHello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>, _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _skx:go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>):go.Error {
        @:recv var _ka:go.Ref<go._internal.crypto.tls.Tls_t_ecdhekeyagreement.T_ecdheKeyAgreement> = _ka;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L276"
        if ((((@:checkr _skx ?? throw "null pointer dereference")._key.length) < (4 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L277"
            return go._internal.crypto.tls.Tls__errserverkeyexchange._errServerKeyExchange;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L279"
        if ((@:checkr _skx ?? throw "null pointer dereference")._key[(0 : go.GoInt)] != ((3 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L280"
            return go._internal.errors.Errors_new_.new_(("tls: server selected unsupported curve" : go.GoString));
        };
        var _curveID = ((((@:checkr _skx ?? throw "null pointer dereference")._key[(1 : go.GoInt)] : go._internal.crypto.tls.Tls_curveid.CurveID) << (8i64 : go.GoUInt64) : go._internal.crypto.tls.Tls_curveid.CurveID) | ((@:checkr _skx ?? throw "null pointer dereference")._key[(2 : go.GoInt)] : go._internal.crypto.tls.Tls_curveid.CurveID) : go._internal.crypto.tls.Tls_curveid.CurveID);
        var _publicLen = ((@:checkr _skx ?? throw "null pointer dereference")._key[(3 : go.GoInt)] : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L285"
        if (((_publicLen + (4 : go.GoInt) : go.GoInt) > ((@:checkr _skx ?? throw "null pointer dereference")._key.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L286"
            return go._internal.crypto.tls.Tls__errserverkeyexchange._errServerKeyExchange;
        };
        var _serverECDHEParams = ((@:checkr _skx ?? throw "null pointer dereference")._key.__slice__(0, ((4 : go.GoInt) + _publicLen : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _publicKey = (_serverECDHEParams.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _sig = ((@:checkr _skx ?? throw "null pointer dereference")._key.__slice__(((4 : go.GoInt) + _publicLen : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L292"
        if (((_sig.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L293"
            return go._internal.crypto.tls.Tls__errserverkeyexchange._errServerKeyExchange;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L296"
        {
            var __tmp__ = go._internal.crypto.tls.Tls__curveforcurveid._curveForCurveID(_curveID), __3:go._internal.crypto.ecdh.Ecdh_curve.Curve = __tmp__._0, _ok:Bool = __tmp__._1;
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L297"
                return go._internal.errors.Errors_new_.new_(("tls: server selected unsupported curve" : go.GoString));
            };
        };
        var __tmp__ = go._internal.crypto.tls.Tls__generateecdhekey._generateECDHEKey(_config._rand(), _curveID), _key:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L301"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L302"
            return _err;
        };
        (@:checkr _ka ?? throw "null pointer dereference")._key = _key;
        var __tmp__ = _key.curve().newPublicKey(_publicKey), _peerKey:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L307"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L308"
            return go._internal.crypto.tls.Tls__errserverkeyexchange._errServerKeyExchange;
        };
        {
            var __tmp__ = _key.eCDH(_peerKey);
            (@:checkr _ka ?? throw "null pointer dereference")._preMasterSecret = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L311"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L312"
            return go._internal.crypto.tls.Tls__errserverkeyexchange._errServerKeyExchange;
        };
        var _ourPublicKey = _key.publicKey().bytes();
        (@:checkr _ka ?? throw "null pointer dereference")._ckx = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clientkeyexchangemsgdott_clientkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_clientkeyexchangemsgdotT_clientKeyExchangeMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>);
        (@:checkr (@:checkr _ka ?? throw "null pointer dereference")._ckx ?? throw "null pointer dereference")._ciphertext = (new go.Slice<go.GoUInt8>(((1 : go.GoInt) + (_ourPublicKey.length) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        (@:checkr (@:checkr _ka ?? throw "null pointer dereference")._ckx ?? throw "null pointer dereference")._ciphertext[(0 : go.GoInt)] = (_ourPublicKey.length : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L319"
        ((@:checkr (@:checkr _ka ?? throw "null pointer dereference")._ckx ?? throw "null pointer dereference")._ciphertext.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_ourPublicKey);
        var _sigType:go.GoUInt8 = (0 : go.GoUInt8);
        var _sigHash:go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L323"
        if (((@:checkr _ka ?? throw "null pointer dereference")._version >= (771 : go.GoUInt16) : Bool)) {
            var _signatureAlgorithm = (((_sig[(0 : go.GoInt)] : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) << (8i64 : go.GoUInt64) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) | (_sig[(1 : go.GoInt)] : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme);
            _sig = (_sig.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L326"
            if (((_sig.length) < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L327"
                return go._internal.crypto.tls.Tls__errserverkeyexchange._errServerKeyExchange;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L330"
            if (!go._internal.crypto.tls.Tls__issupportedsignaturealgorithm._isSupportedSignatureAlgorithm(_signatureAlgorithm, (@:checkr _clientHello ?? throw "null pointer dereference")._supportedSignatureAlgorithms)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L331"
                return go._internal.errors.Errors_new_.new_(("tls: certificate used with invalid signature algorithm" : go.GoString));
            };
            {
                var __tmp__ = go._internal.crypto.tls.Tls__typeandhashfromsignaturescheme._typeAndHashFromSignatureScheme(_signatureAlgorithm);
                _sigType = @:tmpset0 __tmp__._0;
                _sigHash = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L334"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L335"
                return _err;
            };
        } else {
            {
                var __tmp__ = go._internal.crypto.tls.Tls__legacytypeandhashfrompublickey._legacyTypeAndHashFromPublicKey((@:checkr _cert ?? throw "null pointer dereference").publicKey);
                _sigType = @:tmpset0 __tmp__._0;
                _sigHash = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L339"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L340"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L343"
        if ((((_sigType == (225 : go.GoUInt8)) || (_sigType == (226 : go.GoUInt8)) : Bool)) != ((@:checkr _ka ?? throw "null pointer dereference")._isRSA)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L344"
            return go._internal.crypto.tls.Tls__errserverkeyexchange._errServerKeyExchange;
        };
        var _sigLen = (((_sig[(0 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) | (_sig[(1 : go.GoInt)] : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L348"
        if ((_sigLen + (2 : go.GoInt) : go.GoInt) != ((_sig.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L349"
            return go._internal.crypto.tls.Tls__errserverkeyexchange._errServerKeyExchange;
        };
        _sig = (_sig.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _signed = go._internal.crypto.tls.Tls__hashforserverkeyexchange._hashForServerKeyExchange(_sigType, _sigHash, (@:checkr _ka ?? throw "null pointer dereference")._version, (@:checkr _clientHello ?? throw "null pointer dereference")._random, (@:checkr _serverHello ?? throw "null pointer dereference")._random, _serverECDHEParams);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L354"
        {
            var _err = (go._internal.crypto.tls.Tls__verifyhandshakesignature._verifyHandshakeSignature(_sigType, (@:checkr _cert ?? throw "null pointer dereference").publicKey, _sigHash, _signed, _sig) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L355"
                return go._internal.errors.Errors_new_.new_((("tls: invalid signature by the server certificate: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L357"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _processClientKeyExchange( _ka:go.Ref<go._internal.crypto.tls.Tls_t_ecdhekeyagreement.T_ecdheKeyAgreement>, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>, _ckx:go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>, _version:go.GoUInt16):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _ka:go.Ref<go._internal.crypto.tls.Tls_t_ecdhekeyagreement.T_ecdheKeyAgreement> = _ka;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L259"
        if ((((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext.length == (0 : go.GoInt)) || (((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext[(0 : go.GoInt)] : go.GoInt) != (((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext.length) - (1 : go.GoInt) : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L260"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.tls.Tls__errclientkeyexchange._errClientKeyExchange };
        };
        var __tmp__ = (@:checkr _ka ?? throw "null pointer dereference")._key.curve().newPublicKey(((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>)), _peerKey:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L264"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L265"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.tls.Tls__errclientkeyexchange._errClientKeyExchange };
        };
        var __tmp__ = (@:checkr _ka ?? throw "null pointer dereference")._key.eCDH(_peerKey), _preMasterSecret:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L268"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L269"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.tls.Tls__errclientkeyexchange._errClientKeyExchange };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L272"
        return { _0 : _preMasterSecret, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _generateServerKeyExchange( _ka:go.Ref<go._internal.crypto.tls.Tls_t_ecdhekeyagreement.T_ecdheKeyAgreement>, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _hello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>; var _1 : go.Error; } {
        @:recv var _ka:go.Ref<go._internal.crypto.tls.Tls_t_ecdhekeyagreement.T_ecdheKeyAgreement> = _ka;
        var _curveID:go._internal.crypto.tls.Tls_curveid.CurveID = ((0 : go.GoUInt16) : go._internal.crypto.tls.Tls_curveid.CurveID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L171"
        if ((@:checkr _clientHello ?? throw "null pointer dereference")._supportedCurves != null) for (__3 => _c in (@:checkr _clientHello ?? throw "null pointer dereference")._supportedCurves) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L172"
            if (_config._supportsCurve(_c)) {
                _curveID = _c;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L174"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L178"
        if (_curveID == ((0 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L179"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: no supported elliptic curves offered" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L181"
        {
            var __tmp__ = go._internal.crypto.tls.Tls__curveforcurveid._curveForCurveID(_curveID), __4:go._internal.crypto.ecdh.Ecdh_curve.Curve = __tmp__._0, _ok:Bool = __tmp__._1;
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L182"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: CurvePreferences includes unsupported curve" : go.GoString)) };
            };
        };
        var __tmp__ = go._internal.crypto.tls.Tls__generateecdhekey._generateECDHEKey(_config._rand(), _curveID), _key:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L186"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L187"
            return { _0 : null, _1 : _err };
        };
        (@:checkr _ka ?? throw "null pointer dereference")._key = _key;
        var _ecdhePublic = _key.publicKey().bytes();
        var _serverECDHEParams = (new go.Slice<go.GoUInt8>(((4 : go.GoInt) + (_ecdhePublic.length) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _serverECDHEParams[(0 : go.GoInt)] = (3 : go.GoUInt8);
        _serverECDHEParams[(1 : go.GoInt)] = ((_curveID >> (8i64 : go.GoUInt64) : go._internal.crypto.tls.Tls_curveid.CurveID) : go.GoUInt8);
        _serverECDHEParams[(2 : go.GoInt)] = (_curveID : go.GoUInt8);
        _serverECDHEParams[(3 : go.GoInt)] = (_ecdhePublic.length : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L198"
        (_serverECDHEParams.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_ecdhePublic);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert((@:checkr _cert ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.Crypto_signer.Signer), _1 : false };
        }, _priv = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L201"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L202"
            return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("tls: certificate private key of type %T does not implement crypto.Signer" : go.GoString), (@:checkr _cert ?? throw "null pointer dereference").privateKey) };
        };
        var _signatureAlgorithm:go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme = ((0 : go.GoUInt16) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme);
        var _sigType:go.GoUInt8 = (0 : go.GoUInt8);
        var _sigHash:go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L208"
        if (((@:checkr _ka ?? throw "null pointer dereference")._version >= (771 : go.GoUInt16) : Bool)) {
            {
                var __tmp__ = go._internal.crypto.tls.Tls__selectsignaturescheme._selectSignatureScheme((@:checkr _ka ?? throw "null pointer dereference")._version, _cert, (@:checkr _clientHello ?? throw "null pointer dereference")._supportedSignatureAlgorithms);
                _signatureAlgorithm = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L210"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L211"
                return { _0 : null, _1 : _err };
            };
            {
                var __tmp__ = go._internal.crypto.tls.Tls__typeandhashfromsignaturescheme._typeAndHashFromSignatureScheme(_signatureAlgorithm);
                _sigType = @:tmpset0 __tmp__._0;
                _sigHash = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L214"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L215"
                return { _0 : null, _1 : _err };
            };
        } else {
            {
                var __tmp__ = go._internal.crypto.tls.Tls__legacytypeandhashfrompublickey._legacyTypeAndHashFromPublicKey(_priv.public_());
                _sigType = @:tmpset0 __tmp__._0;
                _sigHash = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L219"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L220"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L223"
        if ((((_sigType == (225 : go.GoUInt8)) || (_sigType == (226 : go.GoUInt8)) : Bool)) != ((@:checkr _ka ?? throw "null pointer dereference")._isRSA)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L224"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("tls: certificate cannot be used with the selected cipher suite" : go.GoString)) };
        };
        var _signed = go._internal.crypto.tls.Tls__hashforserverkeyexchange._hashForServerKeyExchange(_sigType, _sigHash, (@:checkr _ka ?? throw "null pointer dereference")._version, (@:checkr _clientHello ?? throw "null pointer dereference")._random, (@:checkr _hello ?? throw "null pointer dereference")._random, _serverECDHEParams);
        var _signOpts = (go.Go.asInterface(_sigHash, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash) : go._internal.crypto.Crypto_signeropts.SignerOpts);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L230"
        if (_sigType == ((226 : go.GoUInt8))) {
            _signOpts = go.Go.asInterface((go.Go.setRef(({ saltLength : (-1 : go.GoInt), hash : _sigHash } : go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions }));
        };
        var __tmp__ = _priv.sign(_config._rand(), _signed, _signOpts), _sig:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L234"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L235"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_((("tls: failed to sign ECDHE parameters: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
        };
        var _skx = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverkeyexchangemsgdott_serverkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverkeyexchangemsgdotT_serverKeyExchangeMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>);
        var _sigAndHashLen = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L240"
        if (((@:checkr _ka ?? throw "null pointer dereference")._version >= (771 : go.GoUInt16) : Bool)) {
            _sigAndHashLen = (2 : go.GoInt);
        };
        (@:checkr _skx ?? throw "null pointer dereference")._key = (new go.Slice<go.GoUInt8>(((((_serverECDHEParams.length) + _sigAndHashLen : go.GoInt) + (2 : go.GoInt) : go.GoInt) + (_sig.length) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L244"
        (@:checkr _skx ?? throw "null pointer dereference")._key.__copyTo__(_serverECDHEParams);
        var _k = ((@:checkr _skx ?? throw "null pointer dereference")._key.__slice__((_serverECDHEParams.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L246"
        if (((@:checkr _ka ?? throw "null pointer dereference")._version >= (771 : go.GoUInt16) : Bool)) {
            _k[(0 : go.GoInt)] = ((_signatureAlgorithm >> (8i64 : go.GoUInt64) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) : go.GoUInt8);
            _k[(1 : go.GoInt)] = (_signatureAlgorithm : go.GoUInt8);
            _k = (_k.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        _k[(0 : go.GoInt)] = (((_sig.length) >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _k[(1 : go.GoInt)] = (_sig.length : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L253"
        (_k.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_sig);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L255"
        return { _0 : _skx, _1 : (null : go.Error) };
    }
}
