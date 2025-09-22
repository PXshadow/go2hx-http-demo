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
@:keep @:allow(go._internal.crypto.tls.Tls.T_serverHandshakeState_asInterface) class T_serverHandshakeState_static_extension {
    @:keep
    @:tdfield
    static public function _sendFinished( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>, _out:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L841"
        {
            var _err = (_c._writeChangeCipherRecord() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L842"
                return _err;
            };
        };
        var _finished = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>);
        (@:checkr _finished ?? throw "null pointer dereference")._verifyData = (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._serverSum((@:checkr _hs ?? throw "null pointer dereference")._masterSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L847"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_finished, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L848"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L851"
        _out.__copyTo__((@:checkr _finished ?? throw "null pointer dereference")._verifyData);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L853"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _sendSessionTicket( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L798"
        if (!(@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._ticketSupported) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L799"
            return (null : go.Error);
        };
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var _m = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgdott_newsessionticketmsg.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgdotT_newSessionTicketMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg>);
        var __tmp__ = _c._sessionState(), _state:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L806"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L807"
            return _err;
        };
        (@:checkr _state ?? throw "null pointer dereference")._secret = (@:checkr _hs ?? throw "null pointer dereference")._masterSecret;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L810"
        if (({
            final value = (@:checkr _hs ?? throw "null pointer dereference")._sessionState;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            (@:checkr _state ?? throw "null pointer dereference")._createdAt = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._sessionState ?? throw "null pointer dereference")._createdAt;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L815"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").wrapSession != null) {
            {
                var __tmp__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").wrapSession(_c._connectionStateLocked()?.__copy__(), _state);
                (@:checkr _m ?? throw "null pointer dereference")._ticket = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L817"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L818"
                return _err;
            };
        } else {
            var __tmp__ = _state.bytes(), _stateBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L822"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L823"
                return _err;
            };
            {
                var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._config._encryptTicket(_stateBytes, (@:checkr _c ?? throw "null pointer dereference")._ticketKeys);
                (@:checkr _m ?? throw "null pointer dereference")._ticket = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L826"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L827"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L831"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_m, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgdott_newsessionticketmsg.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgdotT_newSessionTicketMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L832"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L835"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readFinished( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>, _out:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L765"
        {
            var _err = (_c._readChangeCipherSpec() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L766"
                return _err;
            };
        };
        var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L773"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L774"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>), _1 : false };
        }, _clientFinished = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L777"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L778"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L779"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_clientFinished, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg }))), _msg);
        };
        var _verify = (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._clientSum((@:checkr _hs ?? throw "null pointer dereference")._masterSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L783"
        if (((_verify.length != ((@:checkr _clientFinished ?? throw "null pointer dereference")._verifyData.length)) || (go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_verify, (@:checkr _clientFinished ?? throw "null pointer dereference")._verifyData) != (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L785"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L786"
            return go._internal.errors.Errors_new_.new_(("tls: client\'s Finished message is incorrect" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L789"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface(_clientFinished, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L790"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L793"
        _out.__copyTo__(_verify);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L794"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _establishKeys( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var __tmp__ = go._internal.crypto.tls.Tls__keysfrommastersecret._keysFromMasterSecret((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite, (@:checkr _hs ?? throw "null pointer dereference")._masterSecret, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._random, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._macLen, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._keyLen, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._ivLen), _clientMAC:go.Slice<go.GoUInt8> = __tmp__._0, _serverMAC:go.Slice<go.GoUInt8> = __tmp__._1, _clientKey:go.Slice<go.GoUInt8> = __tmp__._2, _serverKey:go.Slice<go.GoUInt8> = __tmp__._3, _clientIV:go.Slice<go.GoUInt8> = __tmp__._4, _serverIV:go.Slice<go.GoUInt8> = __tmp__._5;
        var _clientCipher:go.AnyInterface = (null : go.AnyInterface), _serverCipher:go.AnyInterface = (null : go.AnyInterface);
        var _clientHash:go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash), _serverHash:go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L746"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._aead == null) {
            _clientCipher = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._cipher(_clientKey, _clientIV, true);
            _clientHash = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._mac(_clientMAC);
            _serverCipher = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._cipher(_serverKey, _serverIV, false);
            _serverHash = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._mac(_serverMAC);
        } else {
            _clientCipher = ({
                final __t__ = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._aead(_clientKey, _clientIV);
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_aeaddott_aead.__type__godot_internaldotcryptodottlsdotTls_t_aeaddotT_aead)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
            _serverCipher = ({
                final __t__ = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._aead(_serverKey, _serverIV);
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_aeaddott_aead.__type__godot_internaldotcryptodottlsdotTls_t_aeaddotT_aead)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L756"
        (@:checkr _c ?? throw "null pointer dereference")._in._prepareCipherSpec((@:checkr _c ?? throw "null pointer dereference")._vers, _clientCipher, _clientHash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L757"
        (@:checkr _c ?? throw "null pointer dereference")._out._prepareCipherSpec((@:checkr _c ?? throw "null pointer dereference")._vers, _serverCipher, _serverHash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L759"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _doFullHandshake( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L539"
        if (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._ocspStapling && (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").oCSPStaple.length) > (0 : go.GoInt) : Bool) : Bool)) {
            (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._ocspStapling = true;
        };
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._ticketSupported = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._ticketSupported && !(@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").sessionTicketsDisabled : Bool);
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._cipherSuite = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id;
        (@:checkr _hs ?? throw "null pointer dereference")._finishedHash = go._internal.crypto.tls.Tls__newfinishedhash._newFinishedHash((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L547"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth == ((0 : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L550"
            (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._discardHandshakeBuffer();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L552"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._clientHello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L553"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L555"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._hello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L556"
                return _err;
            };
        };
        var _certMsg = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg>);
        (@:checkr _certMsg ?? throw "null pointer dereference")._certificates = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").certificate;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L561"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certMsg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __4:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L562"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L565"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._ocspStapling) {
            var _certStatus = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificatestatusmsg.T_certificateStatusMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatestatusmsgdott_certificatestatusmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatestatusmsgdotT_certificateStatusMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatestatusmsg.T_certificateStatusMsg>);
            (@:checkr _certStatus ?? throw "null pointer dereference")._response = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").oCSPStaple;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L568"
            {
                var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certStatus, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatestatusmsgdott_certificatestatusmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatestatusmsgdotT_certificateStatusMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __5:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L569"
                    return _err;
                };
            };
        };
        var _keyAgreement = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._ka((@:checkr _c ?? throw "null pointer dereference")._vers) : go._internal.crypto.tls.Tls_t_keyagreement.T_keyAgreement);
        var __tmp__ = _keyAgreement._generateServerKeyExchange((@:checkr _c ?? throw "null pointer dereference")._config, (@:checkr _hs ?? throw "null pointer dereference")._cert, (@:checkr _hs ?? throw "null pointer dereference")._clientHello, (@:checkr _hs ?? throw "null pointer dereference")._hello), _skx:go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L575"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L576"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L577"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L579"
        if (({
            final value = _skx;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L580"
            {
                var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_skx, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverkeyexchangemsgdott_serverkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverkeyexchangemsgdotT_serverKeyExchangeMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __5:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L581"
                    return _err;
                };
            };
        };
        var _certReq:go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg> = (null : go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L586"
        if (((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth >= (1 : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType) : Bool)) {
            _certReq = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgdott_certificaterequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgdotT_certificateRequestMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg>);
            (@:checkr _certReq ?? throw "null pointer dereference")._certificateTypes = (new go.Slice<go.GoUInt8>(2, 2, ...[(1 : go.GoUInt8), (64 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L593"
            if (((@:checkr _c ?? throw "null pointer dereference")._vers >= (771 : go.GoUInt16) : Bool)) {
                (@:checkr _certReq ?? throw "null pointer dereference")._hasSignatureAlgorithm = true;
                (@:checkr _certReq ?? throw "null pointer dereference")._supportedSignatureAlgorithms = go._internal.crypto.tls.Tls__supportedsignaturealgorithms._supportedSignatureAlgorithms();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L603"
            if (({
                final value = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientCAs;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                (@:checkr _certReq ?? throw "null pointer dereference")._certificateAuthorities = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientCAs.subjects();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L606"
            {
                var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certReq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgdott_certificaterequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgdotT_certificateRequestMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __5:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L607"
                    return _err;
                };
            };
        };
        var _helloDone = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_serverhellodonemsg.T_serverHelloDoneMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellodonemsgdott_serverhellodonemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellodonemsgdotT_serverHelloDoneMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverhellodonemsg.T_serverHelloDoneMsg>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L612"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_helloDone, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellodonemsgdott_serverhellodonemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellodonemsgdotT_serverHelloDoneMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __5:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L613"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L616"
        {
            var __tmp__ = _c._flush(), __6:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L617"
                return _err;
            };
        };
        var _pub:go._internal.crypto.Crypto_publickey.PublicKey = (null : go._internal.crypto.Crypto_publickey.PublicKey);
        var __tmp__ = _c._readHandshake(go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L623"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L624"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L629"
        if (((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth >= (1 : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType) : Bool)) {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg>), _1 : false };
            }, _certMsg = __tmp__._0, _ok = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L631"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L632"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L633"
                return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_certMsg, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg }))), _msg);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L636"
            {
                var _err = (_c._processCertsFromClient(({ certificate : (@:checkr _certMsg ?? throw "null pointer dereference")._certificates } : go._internal.crypto.tls.Tls_certificate.Certificate)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L639"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L641"
            if (((@:checkr _certMsg ?? throw "null pointer dereference")._certificates.length) != ((0 : go.GoInt))) {
                _pub = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)] ?? throw "null pointer dereference").publicKey;
            };
            {
                var __tmp__ = _c._readHandshake(go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })));
                _msg = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L646"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L647"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L650"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L651"
            {
                var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection(_c._connectionStateLocked()?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L652"
                    _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L653"
                    return _err;
                };
            };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clientkeyexchangemsgdott_clientkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_clientkeyexchangemsgdotT_clientKeyExchangeMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>), _1 : false };
        }, _ckx = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L659"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L660"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L661"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_ckx, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clientkeyexchangemsgdott_clientkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_clientkeyexchangemsgdotT_clientKeyExchangeMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clientkeyexchangemsgdott_clientkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_clientkeyexchangemsgdotT_clientKeyExchangeMsg }))), _msg);
        };
        var __tmp__ = _keyAgreement._processClientKeyExchange((@:checkr _c ?? throw "null pointer dereference")._config, (@:checkr _hs ?? throw "null pointer dereference")._cert, _ckx, (@:checkr _c ?? throw "null pointer dereference")._vers), _preMasterSecret:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L665"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L666"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L667"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L669"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._extendedMasterSecret) {
            (@:checkr _c ?? throw "null pointer dereference")._extMasterSecret = true;
            (@:checkr _hs ?? throw "null pointer dereference")._masterSecret = go._internal.crypto.tls.Tls__extmasterfrompremastersecret._extMasterFromPreMasterSecret((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite, _preMasterSecret, (@:checkr _hs ?? throw "null pointer dereference")._finishedHash.sum());
        } else {
            (@:checkr _hs ?? throw "null pointer dereference")._masterSecret = go._internal.crypto.tls.Tls__masterfrompremastersecret._masterFromPreMasterSecret((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite, _preMasterSecret, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._random, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L677"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("CLIENT_RANDOM" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._random, (@:checkr _hs ?? throw "null pointer dereference")._masterSecret) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L678"
                _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L679"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L688"
        if ((((@:checkr _c ?? throw "null pointer dereference")._peerCertificates.length) > (0 : go.GoInt) : Bool)) {
            {
                var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash));
                _msg = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L693"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L694"
                return _err;
            };
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>), _1 : false };
            }, _certVerify = __tmp__._0, _ok = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L697"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L698"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L699"
                return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_certVerify, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg }))), _msg);
            };
            var _sigType:go.GoUInt8 = (0 : go.GoUInt8);
            var _sigHash:go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L704"
            if (((@:checkr _c ?? throw "null pointer dereference")._vers >= (771 : go.GoUInt16) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L705"
                if (!go._internal.crypto.tls.Tls__issupportedsignaturealgorithm._isSupportedSignatureAlgorithm((@:checkr _certVerify ?? throw "null pointer dereference")._signatureAlgorithm, (@:checkr _certReq ?? throw "null pointer dereference")._supportedSignatureAlgorithms)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L706"
                    _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L707"
                    return go._internal.errors.Errors_new_.new_(("tls: client certificate used with invalid signature algorithm" : go.GoString));
                };
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__typeandhashfromsignaturescheme._typeAndHashFromSignatureScheme((@:checkr _certVerify ?? throw "null pointer dereference")._signatureAlgorithm);
                    _sigType = @:tmpset0 __tmp__._0;
                    _sigHash = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L710"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L711"
                    return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                };
            } else {
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__legacytypeandhashfrompublickey._legacyTypeAndHashFromPublicKey(_pub);
                    _sigType = @:tmpset0 __tmp__._0;
                    _sigHash = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L715"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L716"
                    _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L717"
                    return _err;
                };
            };
            var _signed = (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._hashForClientCertificate(_sigType, _sigHash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L722"
            {
                var _err = (go._internal.crypto.tls.Tls__verifyhandshakesignature._verifyHandshakeSignature(_sigType, _pub, _sigHash, _signed, (@:checkr _certVerify ?? throw "null pointer dereference")._signature) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L723"
                    _c._sendAlert((51 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L724"
                    return go._internal.errors.Errors_new_.new_((("tls: invalid signature by the client certificate: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L727"
            {
                var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface(_certVerify, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L728"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L732"
        (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._discardHandshakeBuffer();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L734"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _doResumeHandshake( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._cipherSuite = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id;
        (@:checkr _c ?? throw "null pointer dereference")._cipherSuite = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id;
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._sessionId = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._sessionId;
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._ticketSupported = true;
        (@:checkr _hs ?? throw "null pointer dereference")._finishedHash = go._internal.crypto.tls.Tls__newfinishedhash._newFinishedHash((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L516"
        (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._discardHandshakeBuffer();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L517"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._clientHello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L518"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L520"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._hello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L521"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L524"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L525"
            {
                var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection(_c._connectionStateLocked()?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L526"
                    _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L527"
                    return _err;
                };
            };
        };
        (@:checkr _hs ?? throw "null pointer dereference")._masterSecret = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._sessionState ?? throw "null pointer dereference")._secret;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L533"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _checkForResumption( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L408"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").sessionTicketsDisabled) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L409"
            return (null : go.Error);
        };
        var _sessionState:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = (null : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L413"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").unwrapSession != null) {
            var __tmp__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").unwrapSession((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._sessionTicket, _c._connectionStateLocked()?.__copy__()), _ss:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L415"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L416"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L418"
            if (({
                final value = _ss;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L419"
                return (null : go.Error);
            };
            _sessionState = _ss;
        } else {
            var _plaintext = (@:checkr _c ?? throw "null pointer dereference")._config._decryptTicket((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._sessionTicket, (@:checkr _c ?? throw "null pointer dereference")._ticketKeys);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L424"
            if (_plaintext == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L425"
                return (null : go.Error);
            };
            var __tmp__ = go._internal.crypto.tls.Tls_parsesessionstate.parseSessionState(_plaintext), _ss:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L428"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L429"
                return (null : go.Error);
            };
            _sessionState = _ss;
        };
        var _createdAt = (go._internal.time.Time_unix.unix(((@:checkr _sessionState ?? throw "null pointer dereference")._createdAt : go.GoInt64), (0i64 : go.GoInt64))?.__copy__() : go._internal.time.Time_time.Time);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L438"
        if (((@:checkr _c ?? throw "null pointer dereference")._config._time().sub(_createdAt?.__copy__()) > (604800000000000i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L439"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L443"
        if ((@:checkr _c ?? throw "null pointer dereference")._vers != ((@:checkr _sessionState ?? throw "null pointer dereference")._version)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L444"
            return (null : go.Error);
        };
        var _cipherSuiteOk = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L449"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._cipherSuites != null) for (__3 => _id in (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._cipherSuites) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L450"
            if (_id == ((@:checkr _sessionState ?? throw "null pointer dereference")._cipherSuite)) {
                _cipherSuiteOk = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L452"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L455"
        if (!_cipherSuiteOk) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L456"
            return (null : go.Error);
        };
        var _suite = go._internal.crypto.tls.Tls__selectciphersuite._selectCipherSuite((new go.Slice<go.GoUInt16>(1, 1, ...[(@:checkr _sessionState ?? throw "null pointer dereference")._cipherSuite]).__setNumber32__() : go.Slice<go.GoUInt16>), (@:checkr _c ?? throw "null pointer dereference")._config._cipherSuites(), _hs._cipherSuiteOk);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L462"
        if (({
            final value = _suite;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L463"
            return (null : go.Error);
        };
        var _sessionHasClientCerts = (((@:checkr _sessionState ?? throw "null pointer dereference")._peerCertificates.length) != ((0 : go.GoInt)) : Bool);
        var _needClientCerts = (go._internal.crypto.tls.Tls__requiresclientcert._requiresClientCert((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L468"
        if ((_needClientCerts && !_sessionHasClientCerts : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L469"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L471"
        if ((_sessionHasClientCerts && ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth == (0 : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L472"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L474"
        if ((_sessionHasClientCerts && (@:checkr _c ?? throw "null pointer dereference")._config._time().after((@:checkr (@:checkr _sessionState ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)] ?? throw "null pointer dereference").notAfter?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L475"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L477"
        if (((_sessionHasClientCerts && ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth >= (3 : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType) : Bool) : Bool) && ((@:checkr _sessionState ?? throw "null pointer dereference")._verifiedChains.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L479"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L483"
        if ((!(@:checkr _sessionState ?? throw "null pointer dereference")._extMasterSecret && (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._extendedMasterSecret : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L484"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L486"
        if (((@:checkr _sessionState ?? throw "null pointer dereference")._extMasterSecret && !(@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._extendedMasterSecret : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L489"
            return go._internal.errors.Errors_new_.new_(("tls: session supported extended_master_secret but client does not" : go.GoString));
        };
        (@:checkr _c ?? throw "null pointer dereference")._peerCertificates = (@:checkr _sessionState ?? throw "null pointer dereference")._peerCertificates;
        (@:checkr _c ?? throw "null pointer dereference")._ocspResponse = (@:checkr _sessionState ?? throw "null pointer dereference")._ocspResponse;
        (@:checkr _c ?? throw "null pointer dereference")._scts = (@:checkr _sessionState ?? throw "null pointer dereference")._scts;
        (@:checkr _c ?? throw "null pointer dereference")._verifiedChains = (@:checkr _sessionState ?? throw "null pointer dereference")._verifiedChains;
        (@:checkr _c ?? throw "null pointer dereference")._extMasterSecret = (@:checkr _sessionState ?? throw "null pointer dereference")._extMasterSecret;
        (@:checkr _hs ?? throw "null pointer dereference")._sessionState = _sessionState;
        (@:checkr _hs ?? throw "null pointer dereference")._suite = _suite;
        (@:checkr _c ?? throw "null pointer dereference")._didResume = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L500"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _cipherSuiteOk( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>, _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>):Bool {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L384"
        if (((@:checkr _c ?? throw "null pointer dereference")._flags & (1 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L385"
            if (!(@:checkr _hs ?? throw "null pointer dereference")._ecdheOk) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L386"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L388"
            if (((@:checkr _c ?? throw "null pointer dereference")._flags & (2 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L389"
                if (!(@:checkr _hs ?? throw "null pointer dereference")._ecSignOk) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L390"
                    return false;
                };
            } else if (!(@:checkr _hs ?? throw "null pointer dereference")._rsaSignOk) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L393"
                return false;
            };
        } else if (!(@:checkr _hs ?? throw "null pointer dereference")._rsaDecryptOk) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L396"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L398"
        if ((((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._c ?? throw "null pointer dereference")._vers < (771 : go.GoUInt16) : Bool) && (((@:checkr _c ?? throw "null pointer dereference")._flags & (4 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L399"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L401"
        return true;
    }
    @:keep
    @:tdfield
    static public function _pickCipherSuite( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var _preferenceOrder = go._internal.crypto.tls.Tls__ciphersuitespreferenceorder._cipherSuitesPreferenceOrder;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L347"
        if ((!go._internal.crypto.tls.Tls__hasaesgcmhardwaresupport._hasAESGCMHardwareSupport || !go._internal.crypto.tls.Tls__aesgcmpreferred._aesgcmPreferred((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._cipherSuites) : Bool)) {
            _preferenceOrder = go._internal.crypto.tls.Tls__ciphersuitespreferenceordernoaes._cipherSuitesPreferenceOrderNoAES;
        };
        var _configCipherSuites = (@:checkr _c ?? throw "null pointer dereference")._config._cipherSuites();
        var _preferenceList = (new go.Slice<go.GoUInt16>((0 : go.GoInt).toBasic(), (_configCipherSuites.length)).__setNumber32__() : go.Slice<go.GoUInt16>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L353"
        if (_preferenceOrder != null) for (__3 => _suiteID in _preferenceOrder) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L354"
            if (_configCipherSuites != null) for (__4 => _id in _configCipherSuites) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L355"
                if (_id == (_suiteID)) {
                    _preferenceList = (_preferenceList.__append__(_id) : go.Slice<go.GoUInt16>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L357"
                    break;
                };
            };
        };
        (@:checkr _hs ?? throw "null pointer dereference")._suite = go._internal.crypto.tls.Tls__selectciphersuite._selectCipherSuite(_preferenceList, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._cipherSuites, _hs._cipherSuiteOk);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L363"
        if (({
            final value = (@:checkr _hs ?? throw "null pointer dereference")._suite;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L364"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L365"
            return go._internal.errors.Errors_new_.new_(("tls: no cipher suite supported by both client and server" : go.GoString));
        };
        (@:checkr _c ?? throw "null pointer dereference")._cipherSuite = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L369"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._cipherSuites != null) for (__4 => _id in (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._cipherSuites) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L370"
            if (_id == ((22016 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L372"
                if (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._vers < (@:checkr _c ?? throw "null pointer dereference")._config._maxSupportedVersion(false) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L373"
                    _c._sendAlert((86 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L374"
                    return go._internal.errors.Errors_new_.new_(("tls: client using inappropriate protocol fallback" : go.GoString));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L376"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L380"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _processClientHello( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        (@:checkr _hs ?? throw "null pointer dereference")._hello = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>);
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._vers = (@:checkr _c ?? throw "null pointer dereference")._vers;
        var _foundCompression = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L182"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._compressionMethods != null) for (__3 => _compression in (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._compressionMethods) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L183"
            if (_compression == ((0 : go.GoUInt8))) {
                _foundCompression = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L185"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L189"
        if (!_foundCompression) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L190"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L191"
            return go._internal.errors.Errors_new_.new_(("tls: client does not support uncompressed connections" : go.GoString));
        };
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random = (new go.Slice<go.GoUInt8>((32 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _serverRandom = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random;
        var _maxVers = ((@:checkr _c ?? throw "null pointer dereference")._config._maxSupportedVersion(false) : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L198"
        if ((((_maxVers >= (771 : go.GoUInt16) : Bool) && ((@:checkr _c ?? throw "null pointer dereference")._vers < _maxVers : Bool) : Bool) || go._internal.crypto.tls.Tls__testingonlyforcedowngradecanary._testingOnlyForceDowngradeCanary : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L199"
            if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((771 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L200"
                (_serverRandom.__slice__((24 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((go.Go.str("DOWNGRD", 1) : go.GoString));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L202"
                (_serverRandom.__slice__((24 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((go.Go.str("DOWNGRD", 0) : go.GoString));
            };
            _serverRandom = (_serverRandom.__slice__(0, (24 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _c ?? throw "null pointer dereference")._config._rand(), _serverRandom), __4:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L207"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L208"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L209"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L212"
        if (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._secureRenegotiation.length) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L213"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L214"
            return go._internal.errors.Errors_new_.new_(("tls: initial handshake had non-empty renegotiation extension" : go.GoString));
        };
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._extendedMasterSecret = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._extendedMasterSecret;
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._secureRenegotiationSupported = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._secureRenegotiationSupported;
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._compressionMethod = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L220"
        if ((((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._serverName.length) > (0 : go.GoInt) : Bool)) {
            (@:checkr _c ?? throw "null pointer dereference")._serverName = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._serverName?.__copy__();
        };
        var __tmp__ = go._internal.crypto.tls.Tls__negotiatealpn._negotiateALPN((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").nextProtos, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._alpnProtocols, false), _selectedProto:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L225"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L226"
            _c._sendAlert((120 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L227"
            return _err;
        };
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._alpnProtocol = _selectedProto?.__copy__();
        (@:checkr _c ?? throw "null pointer dereference")._clientProtocol = _selectedProto?.__copy__();
        {
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._config._getCertificate(go._internal.crypto.tls.Tls__clienthelloinfo._clientHelloInfo((@:checkr _hs ?? throw "null pointer dereference")._ctx, _c, (@:checkr _hs ?? throw "null pointer dereference")._clientHello));
            (@:checkr _hs ?? throw "null pointer dereference")._cert = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L233"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L234"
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L235"
                _c._sendAlert((112 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L237"
                _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L239"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L241"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._scts) {
            (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._scts = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").signedCertificateTimestamps;
        };
        (@:checkr _hs ?? throw "null pointer dereference")._ecdheOk = go._internal.crypto.tls.Tls__supportsecdhe._supportsECDHE((@:checkr _c ?? throw "null pointer dereference")._config, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._supportedCurves, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._supportedPoints);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L247"
        if (((@:checkr _hs ?? throw "null pointer dereference")._ecdheOk && (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._supportedPoints.length) > (0 : go.GoInt) : Bool) : Bool)) {
            (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._supportedPoints = (new go.Slice<go.GoUInt8>(1, 1, ...[(0 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L256"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.crypto.Crypto_signer.Signer), _1 : false };
            }, _priv = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L257"
                {
                    final __type__ = _priv.public_();
                    if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))) {
                        (@:checkr _hs ?? throw "null pointer dereference")._ecSignOk = true;
                    } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                        (@:checkr _hs ?? throw "null pointer dereference")._ecSignOk = true;
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                        (@:checkr _hs ?? throw "null pointer dereference")._rsaSignOk = true;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L265"
                        _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L266"
                        return go._internal.fmt.Fmt_errorf.errorf(("tls: unsupported signing key type (%T)" : go.GoString), _priv.public_());
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L269"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_decrypterdotdecrypter.__type__godot_internaldotcryptodotCrypto_decrypterdotDecrypter) : go._internal.crypto.Crypto_decrypter.Decrypter), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.crypto.Crypto_decrypter.Decrypter), _1 : false };
            }, _priv = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L270"
                {
                    final __type__ = _priv.public_();
                    if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                        (@:checkr _hs ?? throw "null pointer dereference")._rsaDecryptOk = true;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L274"
                        _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L275"
                        return go._internal.fmt.Fmt_errorf.errorf(("tls: unsupported decryption key type (%T)" : go.GoString), _priv.public_());
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L279"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _handshake( _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L67"
        {
            var _err = (_hs._processClientHello() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L68"
                return _err;
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._buffering = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L73"
        {
            var _err = (_hs._checkForResumption() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L74"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L76"
        if (({
            final value = (@:checkr _hs ?? throw "null pointer dereference")._sessionState;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L78"
            {
                var _err = (_hs._doResumeHandshake() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L79"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L81"
            {
                var _err = (_hs._establishKeys() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L82"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L84"
            {
                var _err = (_hs._sendSessionTicket() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L85"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L87"
            {
                var _err = (_hs._sendFinished(((@:checkr _c ?? throw "null pointer dereference")._serverFinished.__slice__(0) : go.Slice<go.GoUInt8>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L88"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L90"
            {
                var __tmp__ = _c._flush(), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L91"
                    return _err;
                };
            };
            (@:checkr _c ?? throw "null pointer dereference")._clientFinishedIsFirst = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L94"
            {
                var _err = (_hs._readFinished((null : go.Slice<go.GoUInt8>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L95"
                    return _err;
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L100"
            {
                var _err = (_hs._pickCipherSuite() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L101"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L103"
            {
                var _err = (_hs._doFullHandshake() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L104"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L106"
            {
                var _err = (_hs._establishKeys() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L107"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L109"
            {
                var _err = (_hs._readFinished(((@:checkr _c ?? throw "null pointer dereference")._clientFinished.__slice__(0) : go.Slice<go.GoUInt8>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L110"
                    return _err;
                };
            };
            (@:checkr _c ?? throw "null pointer dereference")._clientFinishedIsFirst = true;
            (@:checkr _c ?? throw "null pointer dereference")._buffering = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L114"
            {
                var _err = (_hs._sendSessionTicket() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L115"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L117"
            {
                var _err = (_hs._sendFinished((null : go.Slice<go.GoUInt8>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L118"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L120"
            {
                var __tmp__ = _c._flush(), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L121"
                    return _err;
                };
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._ekm = go._internal.crypto.tls.Tls__ekmfrommastersecret._ekmFromMasterSecret((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite, (@:checkr _hs ?? throw "null pointer dereference")._masterSecret, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._clientHello ?? throw "null pointer dereference")._random, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L126"
        (@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.store(true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L128"
        return (null : go.Error);
    }
}
