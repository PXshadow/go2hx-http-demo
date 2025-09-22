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
@:keep @:allow(go._internal.crypto.tls.Tls.T_clientHandshakeStateTLS13_asInterface) class T_clientHandshakeStateTLS13_static_extension {
    @:keep
    @:tdfield
    static public function _sendClientFinished( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var _finished = (go.Go.setRef(({ _verifyData : (@:checkr _hs ?? throw "null pointer dereference")._suite._finishedHash((@:checkr _c ?? throw "null pointer dereference")._out._trafficSecret, (@:checkr _hs ?? throw "null pointer dereference")._transcript) } : go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L701"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_finished, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L702"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L705"
        (@:checkr _c ?? throw "null pointer dereference")._out._setTrafficSecret((@:checkr _hs ?? throw "null pointer dereference")._suite, (3 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr _hs ?? throw "null pointer dereference")._trafficSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L707"
        if ((!(@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").sessionTicketsDisabled && ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientSessionCache != null) : Bool)) {
            (@:checkr _c ?? throw "null pointer dereference")._resumptionSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._masterSecret, ("res master" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L712"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L713"
            if ((@:checkr _c ?? throw "null pointer dereference")._hand.len() != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L714"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L716"
            _c._quicSetWriteSecret((3 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id, (@:checkr _hs ?? throw "null pointer dereference")._trafficSecret);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L719"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _sendClientCertificate( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L630"
        if (({
            final value = (@:checkr _hs ?? throw "null pointer dereference")._certReq;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L631"
            return (null : go.Error);
        };
        var __tmp__ = _c._getClientCertificate((go.Go.setRef(({ acceptableCAs : (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._certReq ?? throw "null pointer dereference")._certificateAuthorities, signatureSchemes : (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._certReq ?? throw "null pointer dereference")._supportedSignatureAlgorithms, version : (@:checkr _c ?? throw "null pointer dereference")._vers, _ctx : (@:checkr _hs ?? throw "null pointer dereference")._ctx } : go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificaterequestinfodotcertificaterequestinfo.__type__godot_internaldotcryptodottlsdotTls_certificaterequestinfodotCertificateRequestInfo })) : go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo>)), _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L640"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L641"
            return _err;
        };
        var _certMsg = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13>);
        (@:checkr _certMsg ?? throw "null pointer dereference")._certificate = (_cert : go._internal.crypto.tls.Tls_certificate.Certificate)?.__copy__();
        (@:checkr _certMsg ?? throw "null pointer dereference")._scts = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._certReq ?? throw "null pointer dereference")._scts && (((@:checkr _cert ?? throw "null pointer dereference").signedCertificateTimestamps.length) > (0 : go.GoInt) : Bool) : Bool);
        (@:checkr _certMsg ?? throw "null pointer dereference")._ocspStapling = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._certReq ?? throw "null pointer dereference")._ocspStapling && (((@:checkr _cert ?? throw "null pointer dereference").oCSPStaple.length) > (0 : go.GoInt) : Bool) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L650"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certMsg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L651"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L655"
        if (((@:checkr _cert ?? throw "null pointer dereference").certificate.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L656"
            return (null : go.Error);
        };
        var _certVerifyMsg = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>);
        (@:checkr _certVerifyMsg ?? throw "null pointer dereference")._hasSignatureAlgorithm = true;
        {
            var __tmp__ = go._internal.crypto.tls.Tls__selectsignaturescheme._selectSignatureScheme((@:checkr _c ?? throw "null pointer dereference")._vers, _cert, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._certReq ?? throw "null pointer dereference")._supportedSignatureAlgorithms);
            (@:checkr _certVerifyMsg ?? throw "null pointer dereference")._signatureAlgorithm = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L663"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L666"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L667"
            return _err;
        };
        var __tmp__ = go._internal.crypto.tls.Tls__typeandhashfromsignaturescheme._typeAndHashFromSignatureScheme((@:checkr _certVerifyMsg ?? throw "null pointer dereference")._signatureAlgorithm), _sigType:go.GoUInt8 = __tmp__._0, _sigHash:go._internal.crypto.Crypto_hash.Hash = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L671"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L672"
            return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
        };
        var _signed = go._internal.crypto.tls.Tls__signedmessage._signedMessage(_sigHash, (go.Go.str("TLS 1.3, client CertificateVerify", 0) : go.GoString)?.__copy__(), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        var _signOpts = (go.Go.asInterface(_sigHash, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash) : go._internal.crypto.Crypto_signeropts.SignerOpts);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L677"
        if (_sigType == ((226 : go.GoUInt8))) {
            _signOpts = go.Go.asInterface((go.Go.setRef(({ saltLength : (-1 : go.GoInt), hash : _sigHash } : go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions }));
        };
        var __tmp__ = (go.Go.typeAssert((@:checkr _cert ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer).sign((@:checkr _c ?? throw "null pointer dereference")._config._rand(), _signed, _signOpts), _sig:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L681"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L682"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L683"
            return go._internal.errors.Errors_new_.new_((("tls: failed to sign handshake: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__());
        };
        (@:checkr _certVerifyMsg ?? throw "null pointer dereference")._signature = _sig;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L687"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certVerifyMsg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __4:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L688"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L691"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readServerFinished( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L583"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L584"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>), _1 : false };
        }, _finished = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L588"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L589"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L590"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_finished, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg }))), _msg);
        };
        var _expectedMAC = (@:checkr _hs ?? throw "null pointer dereference")._suite._finishedHash((@:checkr _c ?? throw "null pointer dereference")._in._trafficSecret, (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L594"
        if (!go._internal.crypto.hmac.Hmac_equal.equal(_expectedMAC, (@:checkr _finished ?? throw "null pointer dereference")._verifyData)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L595"
            _c._sendAlert((51 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L596"
            return go._internal.errors.Errors_new_.new_(("tls: invalid server finished hash" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L599"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface(_finished, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L600"
                return _err;
            };
        };
        (@:checkr _hs ?? throw "null pointer dereference")._trafficSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._masterSecret, ("c ap traffic" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        var _serverSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._masterSecret, ("s ap traffic" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L609"
        (@:checkr _c ?? throw "null pointer dereference")._in._setTrafficSecret((@:checkr _hs ?? throw "null pointer dereference")._suite, (3 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), _serverSecret);
        _err = (@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("CLIENT_TRAFFIC_SECRET_0" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random, (@:checkr _hs ?? throw "null pointer dereference")._trafficSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L612"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L613"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L614"
            return _err;
        };
        _err = (@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("SERVER_TRAFFIC_SECRET_0" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random, _serverSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L617"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L618"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L619"
            return _err;
        };
        (@:checkr _c ?? throw "null pointer dereference")._ekm = (@:checkr _hs ?? throw "null pointer dereference")._suite._exportKeyingMaterial((@:checkr _hs ?? throw "null pointer dereference")._masterSecret, (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L624"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readServerCertificate( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L490"
        if ((@:checkr _hs ?? throw "null pointer dereference")._usingPSK) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L494"
            if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L495"
                {
                    var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection(_c._connectionStateLocked()?.__copy__()) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L496"
                        _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L497"
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L500"
            return (null : go.Error);
        };
        var __tmp__ = _c._readHandshake((@:checkr _hs ?? throw "null pointer dereference")._transcript), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L504"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L505"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgtls13dott_certificaterequestmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgtls13dotT_certificateRequestMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13>), _1 : false };
        }, _certReq = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L509"
        if (_ok) {
            (@:checkr _hs ?? throw "null pointer dereference")._certReq = _certReq;
            {
                var __tmp__ = _c._readHandshake((@:checkr _hs ?? throw "null pointer dereference")._transcript);
                _msg = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L513"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L514"
                return _err;
            };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13>), _1 : false };
        }, _certMsg = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L519"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L520"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L521"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_certMsg, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 }))), _msg);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L523"
        if (((@:checkr _certMsg ?? throw "null pointer dereference")._certificate.certificate.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L524"
            _c._sendAlert((50 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L525"
            return go._internal.errors.Errors_new_.new_(("tls: received empty certificates message" : go.GoString));
        };
        (@:checkr _c ?? throw "null pointer dereference")._scts = (@:checkr _certMsg ?? throw "null pointer dereference")._certificate.signedCertificateTimestamps;
        (@:checkr _c ?? throw "null pointer dereference")._ocspResponse = (@:checkr _certMsg ?? throw "null pointer dereference")._certificate.oCSPStaple;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L531"
        {
            var _err = (_c._verifyServerCertificate((@:checkr _certMsg ?? throw "null pointer dereference")._certificate.certificate) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L532"
                return _err;
            };
        };
        {
            var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash));
            _msg = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L539"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L540"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>), _1 : false };
        }, _certVerify = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L544"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L545"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L546"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_certVerify, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg }))), _msg);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L550"
        if (!go._internal.crypto.tls.Tls__issupportedsignaturealgorithm._isSupportedSignatureAlgorithm((@:checkr _certVerify ?? throw "null pointer dereference")._signatureAlgorithm, go._internal.crypto.tls.Tls__supportedsignaturealgorithms._supportedSignatureAlgorithms())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L551"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L552"
            return go._internal.errors.Errors_new_.new_(("tls: certificate used with invalid signature algorithm" : go.GoString));
        };
        var __tmp__ = go._internal.crypto.tls.Tls__typeandhashfromsignaturescheme._typeAndHashFromSignatureScheme((@:checkr _certVerify ?? throw "null pointer dereference")._signatureAlgorithm), _sigType:go.GoUInt8 = __tmp__._0, _sigHash:go._internal.crypto.Crypto_hash.Hash = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L555"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L556"
            return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L558"
        if (((_sigType == (225 : go.GoUInt8)) || (_sigHash == (3u32 : go._internal.crypto.Crypto_hash.Hash)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L559"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L560"
            return go._internal.errors.Errors_new_.new_(("tls: certificate used with invalid signature algorithm" : go.GoString));
        };
        var _signed = go._internal.crypto.tls.Tls__signedmessage._signedMessage(_sigHash, (go.Go.str("TLS 1.3, server CertificateVerify", 0) : go.GoString)?.__copy__(), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L563"
        {
            var _err = (go._internal.crypto.tls.Tls__verifyhandshakesignature._verifyHandshakeSignature(_sigType, (@:checkr (@:checkr _c ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)] ?? throw "null pointer dereference").publicKey, _sigHash, _signed, (@:checkr _certVerify ?? throw "null pointer dereference")._signature) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L565"
                _c._sendAlert((51 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L566"
                return go._internal.errors.Errors_new_.new_((("tls: invalid signature by the server certificate: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L569"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface(_certVerify, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L570"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L573"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readServerParameters( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var __tmp__ = _c._readHandshake((@:checkr _hs ?? throw "null pointer dereference")._transcript), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L430"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L431"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_encryptedextensionsmsgdott_encryptedextensionsmsg.__type__godot_internaldotcryptodottlsdotTls_t_encryptedextensionsmsgdotT_encryptedExtensionsMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg>), _1 : false };
        }, _encryptedExtensions = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L435"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L436"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L437"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_encryptedExtensions, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_encryptedextensionsmsgdott_encryptedextensionsmsg.__type__godot_internaldotcryptodottlsdotTls_t_encryptedextensionsmsgdotT_encryptedExtensionsMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_encryptedextensionsmsgdott_encryptedextensionsmsg.__type__godot_internaldotcryptodottlsdotTls_t_encryptedextensionsmsgdotT_encryptedExtensionsMsg }))), _msg);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L440"
        {
            var _err = (go._internal.crypto.tls.Tls__checkalpn._checkALPN((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._alpnProtocols, (@:checkr _encryptedExtensions ?? throw "null pointer dereference")._alpnProtocol?.__copy__(), ({
                final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L445"
                _c._sendAlert((120 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L446"
                return _err;
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._clientProtocol = (@:checkr _encryptedExtensions ?? throw "null pointer dereference")._alpnProtocol?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L450"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L451"
            if ((@:checkr _encryptedExtensions ?? throw "null pointer dereference")._quicTransportParameters == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L453"
                _c._sendAlert((109 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L454"
                return go._internal.errors.Errors_new_.new_(("tls: server did not send a quic_transport_parameters extension" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L456"
            _c._quicSetTransportParameters((@:checkr _encryptedExtensions ?? throw "null pointer dereference")._quicTransportParameters);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L458"
            if ((@:checkr _encryptedExtensions ?? throw "null pointer dereference")._quicTransportParameters != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L459"
                _c._sendAlert((110 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L460"
                return go._internal.errors.Errors_new_.new_(("tls: server sent an unexpected quic_transport_parameters extension" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L464"
        if ((!(@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._earlyData && (@:checkr _encryptedExtensions ?? throw "null pointer dereference")._earlyData : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L465"
            _c._sendAlert((110 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L466"
            return go._internal.errors.Errors_new_.new_(("tls: server sent an unexpected early_data extension" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L468"
        if (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._earlyData && !(@:checkr _encryptedExtensions ?? throw "null pointer dereference")._earlyData : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L469"
            _c._quicRejectedEarlyData();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L471"
        if ((@:checkr _encryptedExtensions ?? throw "null pointer dereference")._earlyData) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L472"
            if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._cipherSuite != ((@:checkr _c ?? throw "null pointer dereference")._cipherSuite)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L473"
                _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L474"
                return go._internal.errors.Errors_new_.new_(("tls: server accepted 0-RTT with the wrong cipher suite" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L476"
            if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._alpnProtocol != ((@:checkr _c ?? throw "null pointer dereference")._clientProtocol)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L477"
                _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L478"
                return go._internal.errors.Errors_new_.new_(("tls: server accepted 0-RTT with the wrong ALPN" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L482"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _establishHandshakeKeys( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._ecdheKey.curve().newPublicKey((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._serverShare._data), _peerKey:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L376"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L377"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L378"
            return go._internal.errors.Errors_new_.new_(("tls: invalid server key share" : go.GoString));
        };
        var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._ecdheKey.eCDH(_peerKey), _sharedKey:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L381"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L382"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L383"
            return go._internal.errors.Errors_new_.new_(("tls: invalid server key share" : go.GoString));
        };
        var _earlySecret = (@:checkr _hs ?? throw "null pointer dereference")._earlySecret;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L387"
        if (!(@:checkr _hs ?? throw "null pointer dereference")._usingPSK) {
            _earlySecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._extract((null : go.Slice<go.GoUInt8>), (null : go.Slice<go.GoUInt8>));
        };
        var _handshakeSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._extract(_sharedKey, (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret(_earlySecret, ("derived" : go.GoString), (null : go._internal.hash.Hash_hash.Hash)));
        var _clientSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret(_handshakeSecret, ("c hs traffic" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L396"
        (@:checkr _c ?? throw "null pointer dereference")._out._setTrafficSecret((@:checkr _hs ?? throw "null pointer dereference")._suite, (2 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), _clientSecret);
        var _serverSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret(_handshakeSecret, ("s hs traffic" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L399"
        (@:checkr _c ?? throw "null pointer dereference")._in._setTrafficSecret((@:checkr _hs ?? throw "null pointer dereference")._suite, (2 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), _serverSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L401"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L402"
            if ((@:checkr _c ?? throw "null pointer dereference")._hand.len() != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L403"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L405"
            _c._quicSetWriteSecret((2 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id, _clientSecret);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L406"
            _c._quicSetReadSecret((2 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id, _serverSecret);
        };
        _err = (@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("CLIENT_HANDSHAKE_TRAFFIC_SECRET" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random, _clientSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L410"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L411"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L412"
            return _err;
        };
        _err = (@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("SERVER_HANDSHAKE_TRAFFIC_SECRET" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random, _serverSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L415"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L416"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L417"
            return _err;
        };
        (@:checkr _hs ?? throw "null pointer dereference")._masterSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._extract((null : go.Slice<go.GoUInt8>), (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret(_handshakeSecret, ("derived" : go.GoString), (null : go._internal.hash.Hash_hash.Hash)));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L423"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _processServerHello( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L317"
        if (go._internal.bytes.Bytes_equal.equal((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._random, go._internal.crypto.tls.Tls__helloretryrequestrandom._helloRetryRequestRandom)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L318"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L319"
            return go._internal.errors.Errors_new_.new_(("tls: server sent two HelloRetryRequest messages" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L322"
        if (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._cookie.length) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L323"
            _c._sendAlert((110 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L324"
            return go._internal.errors.Errors_new_.new_(("tls: server sent a cookie in a normal ServerHello" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L327"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._selectedGroup != ((0 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L328"
            _c._sendAlert((50 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L329"
            return go._internal.errors.Errors_new_.new_(("tls: malformed key_share extension" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L332"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._serverShare._group == ((0 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L333"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L334"
            return go._internal.errors.Errors_new_.new_(("tls: server did not send a key share" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L336"
        {
            var __tmp__ = go._internal.crypto.tls.Tls__curveidforcurve._curveIDForCurve((@:checkr _hs ?? throw "null pointer dereference")._ecdheKey.curve()), _sentID:go._internal.crypto.tls.Tls_curveid.CurveID = __tmp__._0, __3:Bool = __tmp__._1;
            if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._serverShare._group != (_sentID)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L337"
                _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L338"
                return go._internal.errors.Errors_new_.new_(("tls: server selected unsupported group" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L341"
        if (!(@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._selectedIdentityPresent) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L342"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L345"
        if ((((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._selectedIdentity : go.GoInt) >= ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._pskIdentities.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L346"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L347"
            return go._internal.errors.Errors_new_.new_(("tls: server selected an invalid PSK" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L350"
        if ((((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._pskIdentities.length != (1 : go.GoInt)) || ({
            final value = (@:checkr _hs ?? throw "null pointer dereference")._session;
            (value == null || (value : Dynamic).__nil__);
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L351"
            return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
        };
        var _pskSuite = go._internal.crypto.tls.Tls__ciphersuitetls13byid._cipherSuiteTLS13ByID((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._cipherSuite);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L354"
        if (({
            final value = _pskSuite;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L355"
            return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L357"
        if ((@:checkr _pskSuite ?? throw "null pointer dereference")._hash != ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._hash)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L358"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L359"
            return go._internal.errors.Errors_new_.new_(("tls: server selected an invalid PSK and cipher suite pair" : go.GoString));
        };
        (@:checkr _hs ?? throw "null pointer dereference")._usingPSK = true;
        (@:checkr _c ?? throw "null pointer dereference")._didResume = true;
        (@:checkr _c ?? throw "null pointer dereference")._peerCertificates = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._peerCertificates;
        (@:checkr _c ?? throw "null pointer dereference")._activeCertHandles = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._activeCertHandles;
        (@:checkr _c ?? throw "null pointer dereference")._verifiedChains = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._verifiedChains;
        (@:checkr _c ?? throw "null pointer dereference")._ocspResponse = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._ocspResponse;
        (@:checkr _c ?? throw "null pointer dereference")._scts = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._scts;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L369"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _processHelloRetryRequest( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var _chHash = (@:checkr _hs ?? throw "null pointer dereference")._transcript.sum((null : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L196"
        (@:checkr _hs ?? throw "null pointer dereference")._transcript.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L197"
        (@:checkr _hs ?? throw "null pointer dereference")._transcript.write((new go.Slice<go.GoUInt8>(4, 4, ...[(254 : go.GoUInt8), (0 : go.GoUInt8), (0 : go.GoUInt8), (_chHash.length : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L198"
        (@:checkr _hs ?? throw "null pointer dereference")._transcript.write(_chHash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L199"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._serverHello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L200"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L206"
        if ((((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._selectedGroup == (0 : go._internal.crypto.tls.Tls_curveid.CurveID)) && ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._cookie == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L207"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L208"
            return go._internal.errors.Errors_new_.new_(("tls: server sent an unnecessary HelloRetryRequest message" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L211"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._cookie != null) {
            (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._cookie = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._cookie;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L215"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._serverShare._group != ((0 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L216"
            _c._sendAlert((50 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L217"
            return go._internal.errors.Errors_new_.new_(("tls: received malformed key_share extension" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L223"
        {
            var _curveID = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._selectedGroup : go._internal.crypto.tls.Tls_curveid.CurveID);
            if (_curveID != ((0 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
                var _curveOK = (false : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L225"
                if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._supportedCurves != null) for (__3 => _id in (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._supportedCurves) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L226"
                    if (_id == (_curveID)) {
                        _curveOK = true;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L228"
                        break;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L231"
                if (!_curveOK) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L232"
                    _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L233"
                    return go._internal.errors.Errors_new_.new_(("tls: server selected unsupported group" : go.GoString));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L235"
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__curveidforcurve._curveIDForCurve((@:checkr _hs ?? throw "null pointer dereference")._ecdheKey.curve()), _sentID:go._internal.crypto.tls.Tls_curveid.CurveID = __tmp__._0, __4:Bool = __tmp__._1;
                    if (_sentID == (_curveID)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L236"
                        _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L237"
                        return go._internal.errors.Errors_new_.new_(("tls: server sent an unnecessary HelloRetryRequest key_share" : go.GoString));
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L239"
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__curveforcurveid._curveForCurveID(_curveID), __5:go._internal.crypto.ecdh.Ecdh_curve.Curve = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L240"
                        _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L241"
                        return go._internal.errors.Errors_new_.new_(("tls: CurvePreferences includes unsupported curve" : go.GoString));
                    };
                };
                var __tmp__ = go._internal.crypto.tls.Tls__generateecdhekey._generateECDHEKey((@:checkr _c ?? throw "null pointer dereference")._config._rand(), _curveID), _key:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L244"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L245"
                    _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L246"
                    return _err;
                };
                (@:checkr _hs ?? throw "null pointer dereference")._ecdheKey = _key;
                (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._keyShares = (new go.Slice<go._internal.crypto.tls.Tls_t_keyshare.T_keyShare>(1, 1, ...[({ _group : _curveID, _data : _key.publicKey().bytes() } : go._internal.crypto.tls.Tls_t_keyshare.T_keyShare)].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.crypto.tls.Tls_t_keyshare.T_keyShare)])) : go.Slice<go._internal.crypto.tls.Tls_t_keyshare.T_keyShare>);
            };
        };
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._raw = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L253"
        if ((((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._pskIdentities.length) > (0 : go.GoInt) : Bool)) {
            var _pskSuite = go._internal.crypto.tls.Tls__ciphersuitetls13byid._cipherSuiteTLS13ByID((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._cipherSuite);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L255"
            if (({
                final value = _pskSuite;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L256"
                return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L258"
            if ((@:checkr _pskSuite ?? throw "null pointer dereference")._hash == ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._hash)) {
                var _ticketAge = ((@:checkr _c ?? throw "null pointer dereference")._config._time().sub(go._internal.time.Time_unix.unix(((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._createdAt : go.GoInt64), (0i64 : go.GoInt64))?.__copy__()) : go._internal.time.Time_duration.Duration);
                (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._pskIdentities[(0 : go.GoInt)]._obfuscatedTicketAge = (((_ticketAge / (1000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration) : go.GoUInt32) + (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._ageAdd : go.GoUInt32);
                var _transcript = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._hash.new_() : go._internal.hash.Hash_hash.Hash);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L264"
                _transcript.write((new go.Slice<go.GoUInt8>(4, 4, ...[(254 : go.GoUInt8), (0 : go.GoUInt8), (0 : go.GoUInt8), (_chHash.length : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L265"
                _transcript.write(_chHash);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L266"
                {
                    var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._serverHello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })), _transcript) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L267"
                        return _err;
                    };
                };
                var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._hello._marshalWithoutBinders(), _helloBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L270"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L271"
                    return _err;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L273"
                _transcript.write(_helloBytes);
                var _pskBinders = (new go.Slice<go.Slice<go.GoUInt8>>(1, 1, ...[(@:checkr _hs ?? throw "null pointer dereference")._suite._finishedHash((@:checkr _hs ?? throw "null pointer dereference")._binderKey, _transcript)]) : go.Slice<go.Slice<go.GoUInt8>>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L275"
                {
                    var _err = ((@:checkr _hs ?? throw "null pointer dereference")._hello._updateBinders(_pskBinders) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L276"
                        return _err;
                    };
                };
            } else {
                (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._pskIdentities = (null : go.Slice<go._internal.crypto.tls.Tls_t_pskidentity.T_pskIdentity>);
                (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._pskBinders = (null : go.Slice<go.Slice<go.GoUInt8>>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L285"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._earlyData) {
            (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._earlyData = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L287"
            _c._quicRejectedEarlyData();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L290"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._hello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L291"
                return _err;
            };
        };
        var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L296"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L297"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>), _1 : false };
        }, _serverHello = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L301"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L302"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L303"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_serverHello, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg }))), _msg);
        };
        (@:checkr _hs ?? throw "null pointer dereference")._serverHello = _serverHello;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L307"
        {
            var _err = (_hs._checkServerHelloOrHRR() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L308"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L311"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _sendDummyChangeCipherSpec( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L176"
        if (({
            final value = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L177"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L179"
        if ((@:checkr _hs ?? throw "null pointer dereference")._sentDummyCCS) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L180"
            return (null : go.Error);
        };
        (@:checkr _hs ?? throw "null pointer dereference")._sentDummyCCS = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L184"
        return (@:checkr _hs ?? throw "null pointer dereference")._c._writeChangeCipherRecord();
    }
    @:keep
    @:tdfield
    static public function _checkServerHelloOrHRR( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L122"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._supportedVersion == ((0 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L123"
            _c._sendAlert((109 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L124"
            return go._internal.errors.Errors_new_.new_(("tls: server selected TLS 1.3 using the legacy version field" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L127"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._supportedVersion != ((772 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L128"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L129"
            return go._internal.errors.Errors_new_.new_(("tls: server selected an invalid version after a HelloRetryRequest" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L132"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._vers != ((771 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L133"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L134"
            return go._internal.errors.Errors_new_.new_(("tls: server sent an incorrect legacy version" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L137"
        if ((((((((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._ocspStapling || (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._ticketSupported : Bool) || (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._extendedMasterSecret : Bool) || (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._secureRenegotiationSupported : Bool) || ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._secureRenegotiation.length) != ((0 : go.GoInt)) : Bool) || ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._alpnProtocol.length) != ((0 : go.GoInt)) : Bool) || ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._scts.length != (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L144"
            _c._sendAlert((110 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L145"
            return go._internal.errors.Errors_new_.new_(("tls: server sent a ServerHello extension forbidden in TLS 1.3" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L148"
        if (!go._internal.bytes.Bytes_equal.equal((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._sessionId, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._sessionId)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L149"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L150"
            return go._internal.errors.Errors_new_.new_(("tls: server did not echo the legacy session ID" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L153"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._compressionMethod != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L154"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L155"
            return go._internal.errors.Errors_new_.new_(("tls: server selected unsupported compression format" : go.GoString));
        };
        var _selectedSuite = go._internal.crypto.tls.Tls__mutualciphersuitetls13._mutualCipherSuiteTLS13((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._cipherSuites, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._cipherSuite);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L159"
        if ((({
            final value = (@:checkr _hs ?? throw "null pointer dereference")._suite;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && (_selectedSuite != (@:checkr _hs ?? throw "null pointer dereference")._suite) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L160"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L161"
            return go._internal.errors.Errors_new_.new_(("tls: server changed cipher suite after a HelloRetryRequest" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L163"
        if (({
            final value = _selectedSuite;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L164"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L165"
            return go._internal.errors.Errors_new_.new_(("tls: server chose an unconfigured cipher suite" : go.GoString));
        };
        (@:checkr _hs ?? throw "null pointer dereference")._suite = _selectedSuite;
        (@:checkr _c ?? throw "null pointer dereference")._cipherSuite = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L170"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _handshake( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L44"
        if (go._internal.crypto.tls.Tls__needfips._needFIPS()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L45"
            return go._internal.errors.Errors_new_.new_(("tls: internal error: TLS 1.3 reached in FIPS mode" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L50"
        if (((@:checkr _c ?? throw "null pointer dereference")._handshakes > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L51"
            _c._sendAlert((70 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L52"
            return go._internal.errors.Errors_new_.new_(("tls: server selected TLS 1.3 in a renegotiation" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L56"
        if ((({
            final value = (@:checkr _hs ?? throw "null pointer dereference")._ecdheKey;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._keyShares.length != (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L57"
            return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L60"
        {
            var _err = (_hs._checkServerHelloOrHRR() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L61"
                return _err;
            };
        };
        (@:checkr _hs ?? throw "null pointer dereference")._transcript = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._hash.new_();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L66"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._hello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L67"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L70"
        if (go._internal.bytes.Bytes_equal.equal((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._random, go._internal.crypto.tls.Tls__helloretryrequestrandom._helloRetryRequestRandom)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L71"
            {
                var _err = (_hs._sendDummyChangeCipherSpec() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L72"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L74"
            {
                var _err = (_hs._processHelloRetryRequest() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L75"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L79"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._serverHello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L80"
                return _err;
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._buffering = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L84"
        {
            var _err = (_hs._processServerHello() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L85"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L87"
        {
            var _err = (_hs._sendDummyChangeCipherSpec() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L88"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L90"
        {
            var _err = (_hs._establishHandshakeKeys() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L91"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L93"
        {
            var _err = (_hs._readServerParameters() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L94"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L96"
        {
            var _err = (_hs._readServerCertificate() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L97"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L99"
        {
            var _err = (_hs._readServerFinished() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L100"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L102"
        {
            var _err = (_hs._sendClientCertificate() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L103"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L105"
        {
            var _err = (_hs._sendClientFinished() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L106"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L108"
        {
            var __tmp__ = _c._flush(), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L109"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L112"
        (@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.store(true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L114"
        return (null : go.Error);
    }
}
