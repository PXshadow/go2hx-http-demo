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
@:keep @:allow(go._internal.crypto.tls.Tls.T_serverHandshakeStateTLS13_asInterface) class T_serverHandshakeStateTLS13_static_extension {
    @:keep
    @:tdfield
    static public function _readClientFinished( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L973"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L974"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>), _1 : false };
        }, _finished = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L978"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L979"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L980"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_finished, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg }))), _msg);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L983"
        if (!go._internal.crypto.hmac.Hmac_equal.equal((@:checkr _hs ?? throw "null pointer dereference")._clientFinished, (@:checkr _finished ?? throw "null pointer dereference")._verifyData)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L984"
            _c._sendAlert((51 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L985"
            return go._internal.errors.Errors_new_.new_(("tls: invalid client finished hash" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L988"
        (@:checkr _c ?? throw "null pointer dereference")._in._setTrafficSecret((@:checkr _hs ?? throw "null pointer dereference")._suite, (3 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr _hs ?? throw "null pointer dereference")._trafficSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L990"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readClientCertificate( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L882"
        if (!_hs._requestClientCert()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L885"
            if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L886"
                {
                    var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection(_c._connectionStateLocked()?.__copy__()) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L887"
                        _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L888"
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L891"
            return (null : go.Error);
        };
        var __tmp__ = _c._readHandshake((@:checkr _hs ?? throw "null pointer dereference")._transcript), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L898"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L899"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13>), _1 : false };
        }, _certMsg = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L903"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L904"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L905"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_certMsg, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 }))), _msg);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L908"
        {
            var _err = (_c._processCertsFromClient((@:checkr _certMsg ?? throw "null pointer dereference")._certificate?.__copy__()) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L909"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L912"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L913"
            {
                var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection(_c._connectionStateLocked()?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L914"
                    _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L915"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L919"
        if (((@:checkr _certMsg ?? throw "null pointer dereference")._certificate.certificate.length) != ((0 : go.GoInt))) {
            {
                var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash));
                _msg = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L924"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L925"
                return _err;
            };
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>), _1 : false };
            }, _certVerify = __tmp__._0, _ok = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L929"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L930"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L931"
                return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_certVerify, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg }))), _msg);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L935"
            if (!go._internal.crypto.tls.Tls__issupportedsignaturealgorithm._isSupportedSignatureAlgorithm((@:checkr _certVerify ?? throw "null pointer dereference")._signatureAlgorithm, go._internal.crypto.tls.Tls__supportedsignaturealgorithms._supportedSignatureAlgorithms())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L936"
                _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L937"
                return go._internal.errors.Errors_new_.new_(("tls: client certificate used with invalid signature algorithm" : go.GoString));
            };
            var __tmp__ = go._internal.crypto.tls.Tls__typeandhashfromsignaturescheme._typeAndHashFromSignatureScheme((@:checkr _certVerify ?? throw "null pointer dereference")._signatureAlgorithm), _sigType:go.GoUInt8 = __tmp__._0, _sigHash:go._internal.crypto.Crypto_hash.Hash = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L940"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L941"
                return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L943"
            if (((_sigType == (225 : go.GoUInt8)) || (_sigHash == (3u32 : go._internal.crypto.Crypto_hash.Hash)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L944"
                _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L945"
                return go._internal.errors.Errors_new_.new_(("tls: client certificate used with invalid signature algorithm" : go.GoString));
            };
            var _signed = go._internal.crypto.tls.Tls__signedmessage._signedMessage(_sigHash, (go.Go.str("TLS 1.3, client CertificateVerify", 0) : go.GoString)?.__copy__(), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L948"
            {
                var _err = (go._internal.crypto.tls.Tls__verifyhandshakesignature._verifyHandshakeSignature(_sigType, (@:checkr (@:checkr _c ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)] ?? throw "null pointer dereference").publicKey, _sigHash, _signed, (@:checkr _certVerify ?? throw "null pointer dereference")._signature) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L950"
                    _c._sendAlert((51 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L951"
                    return go._internal.errors.Errors_new_.new_((("tls: invalid signature by the client certificate: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L954"
            {
                var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface(_certVerify, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L955"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L961"
        {
            var _err = (_hs._sendSessionTickets() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L962"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L965"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _sendSessionTickets( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        (@:checkr _hs ?? throw "null pointer dereference")._clientFinished = (@:checkr _hs ?? throw "null pointer dereference")._suite._finishedHash((@:checkr _c ?? throw "null pointer dereference")._in._trafficSecret, (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        var _finishedMsg = (go.Go.setRef(({ _verifyData : (@:checkr _hs ?? throw "null pointer dereference")._clientFinished } : go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L808"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface(_finishedMsg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L809"
                return _err;
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._resumptionSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._masterSecret, ("res master" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L815"
        if (!_hs._shouldSendSessionTickets()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L816"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L818"
        return _c._sendSessionTicket(false);
    }
    @:keep
    @:tdfield
    static public function _shouldSendSessionTickets( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):Bool {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L783"
        if ((@:checkr (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").sessionTicketsDisabled) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L784"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L788"
        if (({
            final value = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L789"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L793"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskModes != null) for (__3 => _pskMode in (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskModes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L794"
            if (_pskMode == ((1 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L795"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L798"
        return false;
    }
    @:keep
    @:tdfield
    static public function _sendServerFinished( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var _finished = (go.Go.setRef(({ _verifyData : (@:checkr _hs ?? throw "null pointer dereference")._suite._finishedHash((@:checkr _c ?? throw "null pointer dereference")._out._trafficSecret, (@:checkr _hs ?? throw "null pointer dereference")._transcript) } : go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L734"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_finished, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L735"
                return _err;
            };
        };
        (@:checkr _hs ?? throw "null pointer dereference")._masterSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._extract((null : go.Slice<go.GoUInt8>), (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._handshakeSecret, ("derived" : go.GoString), (null : go._internal.hash.Hash_hash.Hash)));
        (@:checkr _hs ?? throw "null pointer dereference")._trafficSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._masterSecret, ("c ap traffic" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        var _serverSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._masterSecret, ("s ap traffic" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L747"
        (@:checkr _c ?? throw "null pointer dereference")._out._setTrafficSecret((@:checkr _hs ?? throw "null pointer dereference")._suite, (3 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), _serverSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L749"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L750"
            if ((@:checkr _c ?? throw "null pointer dereference")._hand.len() != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L752"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L754"
            _c._quicSetWriteSecret((3 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id, _serverSecret);
        };
        var _err = ((@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("CLIENT_TRAFFIC_SECRET_0" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._random, (@:checkr _hs ?? throw "null pointer dereference")._trafficSecret) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L758"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L759"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L760"
            return _err;
        };
        _err = (@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("SERVER_TRAFFIC_SECRET_0" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._random, _serverSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L763"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L764"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L765"
            return _err;
        };
        (@:checkr _c ?? throw "null pointer dereference")._ekm = (@:checkr _hs ?? throw "null pointer dereference")._suite._exportKeyingMaterial((@:checkr _hs ?? throw "null pointer dereference")._masterSecret, (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L773"
        if (!_hs._requestClientCert()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L774"
            {
                var _err = (_hs._sendSessionTickets() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L775"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L779"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _sendServerCertificate( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L664"
        if ((@:checkr _hs ?? throw "null pointer dereference")._usingPSK) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L665"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L668"
        if (_hs._requestClientCert()) {
            var _certReq = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgtls13dott_certificaterequestmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgtls13dotT_certificateRequestMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13>);
            (@:checkr _certReq ?? throw "null pointer dereference")._ocspStapling = true;
            (@:checkr _certReq ?? throw "null pointer dereference")._scts = true;
            (@:checkr _certReq ?? throw "null pointer dereference")._supportedSignatureAlgorithms = go._internal.crypto.tls.Tls__supportedsignaturealgorithms._supportedSignatureAlgorithms();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L674"
            if (({
                final value = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientCAs;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                (@:checkr _certReq ?? throw "null pointer dereference")._certificateAuthorities = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientCAs.subjects();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L678"
            {
                var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certReq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgtls13dott_certificaterequestmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgtls13dotT_certificateRequestMsgTLS13 })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L679"
                    return _err;
                };
            };
        };
        var _certMsg = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13>);
        (@:checkr _certMsg ?? throw "null pointer dereference")._certificate = ((@:checkr _hs ?? throw "null pointer dereference")._cert : go._internal.crypto.tls.Tls_certificate.Certificate)?.__copy__();
        (@:checkr _certMsg ?? throw "null pointer dereference")._scts = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._scts && (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").signedCertificateTimestamps.length) > (0 : go.GoInt) : Bool) : Bool);
        (@:checkr _certMsg ?? throw "null pointer dereference")._ocspStapling = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._ocspStapling && (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").oCSPStaple.length) > (0 : go.GoInt) : Bool) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L689"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certMsg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L690"
                return _err;
            };
        };
        var _certVerifyMsg = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>);
        (@:checkr _certVerifyMsg ?? throw "null pointer dereference")._hasSignatureAlgorithm = true;
        (@:checkr _certVerifyMsg ?? throw "null pointer dereference")._signatureAlgorithm = (@:checkr _hs ?? throw "null pointer dereference")._sigAlg;
        var __tmp__ = go._internal.crypto.tls.Tls__typeandhashfromsignaturescheme._typeAndHashFromSignatureScheme((@:checkr _hs ?? throw "null pointer dereference")._sigAlg), _sigType:go.GoUInt8 = __tmp__._0, _sigHash:go._internal.crypto.Crypto_hash.Hash = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L698"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L699"
            return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
        };
        var _signed = go._internal.crypto.tls.Tls__signedmessage._signedMessage(_sigHash, (go.Go.str("TLS 1.3, server CertificateVerify", 0) : go.GoString)?.__copy__(), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        var _signOpts = (go.Go.asInterface(_sigHash, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash) : go._internal.crypto.Crypto_signeropts.SignerOpts);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L704"
        if (_sigType == ((226 : go.GoUInt8))) {
            _signOpts = go.Go.asInterface((go.Go.setRef(({ saltLength : (-1 : go.GoInt), hash : _sigHash } : go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions }));
        };
        var __tmp__ = (go.Go.typeAssert((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer).sign((@:checkr _c ?? throw "null pointer dereference")._config._rand(), _signed, _signOpts), _sig:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L708"
        if (_err != null) {
            var _public = ((go.Go.typeAssert((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer).public_() : go._internal.crypto.Crypto_publickey.PublicKey);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L710"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_public, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : false };
                }, _rsaKey = __tmp__._0, _ok = __tmp__._1;
                if (((_ok && _sigType == ((226 : go.GoUInt8)) : Bool) && (((@:checkr _rsaKey ?? throw "null pointer dereference").n.bitLen() / (8 : go.GoInt) : go.GoInt) < ((_sigHash.size() * (2 : go.GoInt) : go.GoInt) + (2 : go.GoInt) : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L712"
                    _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L714"
                    _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L716"
            return go._internal.errors.Errors_new_.new_((("tls: failed to sign handshake: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__());
        };
        (@:checkr _certVerifyMsg ?? throw "null pointer dereference")._signature = _sig;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L720"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certVerifyMsg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __4:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L721"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L724"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _requestClientCert( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):Bool {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L657"
        return (((@:checkr (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth >= (1 : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType) : Bool) && !(@:checkr _hs ?? throw "null pointer dereference")._usingPSK : Bool);
    }
    @:keep
    @:tdfield
    static public function _sendServerParameters( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L593"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._clientHello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L594"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L596"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._hello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L597"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L600"
        {
            var _err = (_hs._sendDummyChangeCipherSpec() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L601"
                return _err;
            };
        };
        var _earlySecret = (@:checkr _hs ?? throw "null pointer dereference")._earlySecret;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L605"
        if (_earlySecret == null) {
            _earlySecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._extract((null : go.Slice<go.GoUInt8>), (null : go.Slice<go.GoUInt8>));
        };
        (@:checkr _hs ?? throw "null pointer dereference")._handshakeSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._extract((@:checkr _hs ?? throw "null pointer dereference")._sharedKey, (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret(_earlySecret, ("derived" : go.GoString), (null : go._internal.hash.Hash_hash.Hash)));
        var _clientSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._handshakeSecret, ("c hs traffic" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L613"
        (@:checkr _c ?? throw "null pointer dereference")._in._setTrafficSecret((@:checkr _hs ?? throw "null pointer dereference")._suite, (2 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), _clientSecret);
        var _serverSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._handshakeSecret, ("s hs traffic" : go.GoString), (@:checkr _hs ?? throw "null pointer dereference")._transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L616"
        (@:checkr _c ?? throw "null pointer dereference")._out._setTrafficSecret((@:checkr _hs ?? throw "null pointer dereference")._suite, (2 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), _serverSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L618"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L619"
            if ((@:checkr _c ?? throw "null pointer dereference")._hand.len() != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L620"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L622"
            _c._quicSetWriteSecret((2 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id, _serverSecret);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L623"
            _c._quicSetReadSecret((2 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id, _clientSecret);
        };
        var _err = ((@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("CLIENT_HANDSHAKE_TRAFFIC_SECRET" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._random, _clientSecret) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L627"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L628"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L629"
            return _err;
        };
        _err = (@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("SERVER_HANDSHAKE_TRAFFIC_SECRET" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._random, _serverSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L632"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L633"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L634"
            return _err;
        };
        var _encryptedExtensions = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_encryptedextensionsmsgdott_encryptedextensionsmsg.__type__godot_internaldotcryptodottlsdotTls_t_encryptedextensionsmsgdotT_encryptedExtensionsMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg>);
        (@:checkr _encryptedExtensions ?? throw "null pointer dereference")._alpnProtocol = (@:checkr _c ?? throw "null pointer dereference")._clientProtocol?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L640"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            var __tmp__ = _c._quicGetTransportParameters(), _p:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L642"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L643"
                return _err;
            };
            (@:checkr _encryptedExtensions ?? throw "null pointer dereference")._quicTransportParameters = _p;
            (@:checkr _encryptedExtensions ?? throw "null pointer dereference")._earlyData = (@:checkr _hs ?? throw "null pointer dereference")._earlyData;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L649"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_encryptedExtensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_encryptedextensionsmsgdott_encryptedextensionsmsg.__type__godot_internaldotcryptodottlsdotTls_t_encryptedextensionsmsgdotT_encryptedExtensionsMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __4:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L650"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L653"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _doHelloRetryRequest( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>, _selectedGroup:go._internal.crypto.tls.Tls_curveid.CurveID):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L475"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._clientHello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L476"
                return _err;
            };
        };
        var _chHash = (@:checkr _hs ?? throw "null pointer dereference")._transcript.sum((null : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L479"
        (@:checkr _hs ?? throw "null pointer dereference")._transcript.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L480"
        (@:checkr _hs ?? throw "null pointer dereference")._transcript.write((new go.Slice<go.GoUInt8>(4, 4, ...[(254 : go.GoUInt8), (0 : go.GoUInt8), (0 : go.GoUInt8), (_chHash.length : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L481"
        (@:checkr _hs ?? throw "null pointer dereference")._transcript.write(_chHash);
        var _helloRetryRequest = (go.Go.setRef(({ _vers : (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._vers, _random : go._internal.crypto.tls.Tls__helloretryrequestrandom._helloRetryRequestRandom, _sessionId : (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._sessionId, _cipherSuite : (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._cipherSuite, _compressionMethod : (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._compressionMethod, _supportedVersion : (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._supportedVersion, _selectedGroup : _selectedGroup } : go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L493"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_helloRetryRequest, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })), (@:checkr _hs ?? throw "null pointer dereference")._transcript), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L494"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L497"
        {
            var _err = (_hs._sendDummyChangeCipherSpec() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L498"
                return _err;
            };
        };
        var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L503"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L504"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>), _1 : false };
        }, _clientHello = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L508"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L509"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L510"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_clientHello, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg }))), _msg);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L513"
        if ((((@:checkr _clientHello ?? throw "null pointer dereference")._keyShares.length != (1 : go.GoInt)) || ((@:checkr _clientHello ?? throw "null pointer dereference")._keyShares[(0 : go.GoInt)]._group != _selectedGroup) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L514"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L515"
            return go._internal.errors.Errors_new_.new_(("tls: client sent invalid key share in second ClientHello" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L518"
        if ((@:checkr _clientHello ?? throw "null pointer dereference")._earlyData) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L519"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L520"
            return go._internal.errors.Errors_new_.new_(("tls: client indicated early data in second ClientHello" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L523"
        if (go._internal.crypto.tls.Tls__illegalclienthellochange._illegalClientHelloChange(_clientHello, (@:checkr _hs ?? throw "null pointer dereference")._clientHello)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L524"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L525"
            return go._internal.errors.Errors_new_.new_(("tls: client illegally modified second ClientHello" : go.GoString));
        };
        (@:checkr _hs ?? throw "null pointer dereference")._clientHello = _clientHello;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L529"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _sendDummyChangeCipherSpec( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L459"
        if (({
            final value = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L460"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L462"
        if ((@:checkr _hs ?? throw "null pointer dereference")._sentDummyCCS) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L463"
            return (null : go.Error);
        };
        (@:checkr _hs ?? throw "null pointer dereference")._sentDummyCCS = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L467"
        return (@:checkr _hs ?? throw "null pointer dereference")._c._writeChangeCipherRecord();
    }
    @:keep
    @:tdfield
    static public function _pickCertificate( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L426"
        if ((@:checkr _hs ?? throw "null pointer dereference")._usingPSK) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L427"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L431"
        if (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._supportedSignatureAlgorithms.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L432"
            return _c._sendAlert((109 : go._internal.crypto.tls.Tls_t_alert.T_alert));
        };
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._config._getCertificate(go._internal.crypto.tls.Tls__clienthelloinfo._clientHelloInfo((@:checkr _hs ?? throw "null pointer dereference")._ctx, _c, (@:checkr _hs ?? throw "null pointer dereference")._clientHello)), _certificate:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L436"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L437"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.crypto.tls.Tls__errnocertificates._errNoCertificates;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L438"
                _c._sendAlert((112 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L440"
                _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L442"
            return _err;
        };
        {
            var __tmp__ = go._internal.crypto.tls.Tls__selectsignaturescheme._selectSignatureScheme((@:checkr _c ?? throw "null pointer dereference")._vers, _certificate, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._supportedSignatureAlgorithms);
            (@:checkr _hs ?? throw "null pointer dereference")._sigAlg = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L445"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L448"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L449"
            return _err;
        };
        (@:checkr _hs ?? throw "null pointer dereference")._cert = _certificate;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L453"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _checkForResumption( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L263"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").sessionTicketsDisabled) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L264"
            return (null : go.Error);
        };
        var _modeOK = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L268"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskModes != null) for (__3 => _mode in (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskModes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L269"
            if (_mode == ((1 : go.GoUInt8))) {
                _modeOK = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L271"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L274"
        if (!_modeOK) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L275"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L278"
        if (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskIdentities.length) != (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskBinders.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L279"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L280"
            return go._internal.errors.Errors_new_.new_(("tls: invalid or missing PSK binders" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L282"
        if (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskIdentities.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L283"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L286"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskIdentities != null) for (_i => _identity in (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskIdentities) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L287"
            if ((_i >= (5 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L288"
                break;
            };
            var _sessionState:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = (null : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L292"
            if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").unwrapSession != null) {
                var _err:go.Error = (null : go.Error);
                {
                    var __tmp__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").unwrapSession(_identity._label, _c._connectionStateLocked()?.__copy__());
                    _sessionState = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L295"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L296"
                    return _err;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L298"
                if (({
                    final value = _sessionState;
                    (value == null || (value : Dynamic).__nil__);
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L299"
                    continue;
                };
            } else {
                var _plaintext = (@:checkr _c ?? throw "null pointer dereference")._config._decryptTicket(_identity._label, (@:checkr _c ?? throw "null pointer dereference")._ticketKeys);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L303"
                if (_plaintext == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L304"
                    continue;
                };
                var _err:go.Error = (null : go.Error);
                {
                    var __tmp__ = go._internal.crypto.tls.Tls_parsesessionstate.parseSessionState(_plaintext);
                    _sessionState = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L308"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L309"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L313"
            if ((@:checkr _sessionState ?? throw "null pointer dereference")._version != ((772 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L314"
                continue;
            };
            var _createdAt = (go._internal.time.Time_unix.unix(((@:checkr _sessionState ?? throw "null pointer dereference")._createdAt : go.GoInt64), (0i64 : go.GoInt64))?.__copy__() : go._internal.time.Time_time.Time);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L318"
            if (((@:checkr _c ?? throw "null pointer dereference")._config._time().sub(_createdAt?.__copy__()) > (604800000000000i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L319"
                continue;
            };
            var _pskSuite = go._internal.crypto.tls.Tls__ciphersuitetls13byid._cipherSuiteTLS13ByID((@:checkr _sessionState ?? throw "null pointer dereference")._cipherSuite);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L323"
            if ((({
                final value = _pskSuite;
                (value == null || (value : Dynamic).__nil__);
            }) || ((@:checkr _pskSuite ?? throw "null pointer dereference")._hash != (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._hash) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L324"
                continue;
            };
            var _sessionHasClientCerts = (((@:checkr _sessionState ?? throw "null pointer dereference")._peerCertificates.length) != ((0 : go.GoInt)) : Bool);
            var _needClientCerts = (go._internal.crypto.tls.Tls__requiresclientcert._requiresClientCert((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L332"
            if ((_needClientCerts && !_sessionHasClientCerts : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L333"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L335"
            if ((_sessionHasClientCerts && ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth == (0 : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L336"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L338"
            if ((_sessionHasClientCerts && (@:checkr _c ?? throw "null pointer dereference")._config._time().after((@:checkr (@:checkr _sessionState ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)] ?? throw "null pointer dereference").notAfter?.__copy__()) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L339"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L341"
            if (((_sessionHasClientCerts && ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth >= (3 : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType) : Bool) : Bool) && ((@:checkr _sessionState ?? throw "null pointer dereference")._verifiedChains.length == (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L343"
                continue;
            };
            (@:checkr _hs ?? throw "null pointer dereference")._earlySecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._extract((@:checkr _sessionState ?? throw "null pointer dereference")._secret, (null : go.Slice<go.GoUInt8>));
            var _binderKey = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._earlySecret, ("res binder" : go.GoString), (null : go._internal.hash.Hash_hash.Hash));
            var _transcript = (go._internal.crypto.tls.Tls__clonehash._cloneHash((@:checkr _hs ?? throw "null pointer dereference")._transcript, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._hash) : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L350"
            if (_transcript == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L351"
                _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L352"
                return go._internal.errors.Errors_new_.new_(("tls: internal error: failed to clone hash" : go.GoString));
            };
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._clientHello._marshalWithoutBinders(), _clientHelloBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L355"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L356"
                _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L357"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L359"
            _transcript.write(_clientHelloBytes);
            var _pskBinder = (@:checkr _hs ?? throw "null pointer dereference")._suite._finishedHash(_binderKey, _transcript);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L361"
            if (!go._internal.crypto.hmac.Hmac_equal.equal((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._pskBinders[(_i : go.GoInt)], _pskBinder)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L362"
                _c._sendAlert((51 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L363"
                return go._internal.errors.Errors_new_.new_(("tls: invalid PSK binder" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L366"
            if ((((((({
                final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._earlyData : Bool) && _i == ((0 : go.GoInt)) : Bool) && (@:checkr _sessionState ?? throw "null pointer dereference").earlyData : Bool) && (@:checkr _sessionState ?? throw "null pointer dereference")._cipherSuite == ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id) : Bool) && ((@:checkr _sessionState ?? throw "null pointer dereference")._alpnProtocol == (@:checkr _c ?? throw "null pointer dereference")._clientProtocol) : Bool)) {
                (@:checkr _hs ?? throw "null pointer dereference")._earlyData = true;
                var _transcript = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._hash.new_() : go._internal.hash.Hash_hash.Hash);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L372"
                {
                    var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._clientHello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), _transcript) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L373"
                        return _err;
                    };
                };
                var _earlyTrafficSecret = (@:checkr _hs ?? throw "null pointer dereference")._suite._deriveSecret((@:checkr _hs ?? throw "null pointer dereference")._earlySecret, ("c e traffic" : go.GoString), _transcript);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L376"
                _c._quicSetReadSecret((1 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id, _earlyTrafficSecret);
            };
            (@:checkr _c ?? throw "null pointer dereference")._didResume = true;
            (@:checkr _c ?? throw "null pointer dereference")._peerCertificates = (@:checkr _sessionState ?? throw "null pointer dereference")._peerCertificates;
            (@:checkr _c ?? throw "null pointer dereference")._ocspResponse = (@:checkr _sessionState ?? throw "null pointer dereference")._ocspResponse;
            (@:checkr _c ?? throw "null pointer dereference")._scts = (@:checkr _sessionState ?? throw "null pointer dereference")._scts;
            (@:checkr _c ?? throw "null pointer dereference")._verifiedChains = (@:checkr _sessionState ?? throw "null pointer dereference")._verifiedChains;
            (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._selectedIdentityPresent = true;
            (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._selectedIdentity = (_i : go.GoUInt16);
            (@:checkr _hs ?? throw "null pointer dereference")._usingPSK = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L388"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L391"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _processClientHello( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error return null;
    @:keep
    @:tdfield
    static public function _handshake( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L48"
        if (go._internal.crypto.tls.Tls__needfips._needFIPS()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L49"
            return go._internal.errors.Errors_new_.new_(("tls: internal error: TLS 1.3 reached in FIPS mode" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L53"
        {
            var _err = (_hs._processClientHello() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L54"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L56"
        {
            var _err = (_hs._checkForResumption() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L57"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L59"
        {
            var _err = (_hs._pickCertificate() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L60"
                return _err;
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._buffering = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L63"
        {
            var _err = (_hs._sendServerParameters() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L64"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L66"
        {
            var _err = (_hs._sendServerCertificate() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L67"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L69"
        {
            var _err = (_hs._sendServerFinished() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L70"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L75"
        {
            var __tmp__ = _c._flush(), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L76"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L78"
        {
            var _err = (_hs._readClientCertificate() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L79"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L81"
        {
            var _err = (_hs._readClientFinished() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L82"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L85"
        (@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.store(true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L87"
        return (null : go.Error);
    }
}
