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
@:keep @:allow(go._internal.crypto.tls.Tls.T_clientHandshakeState_asInterface) class T_clientHandshakeState_static_extension {
    @:keep
    @:tdfield
    static public function _sendFinished( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>, _out:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L928"
        {
            var _err = (_c._writeChangeCipherRecord() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L929"
                return _err;
            };
        };
        var _finished = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>);
        (@:checkr _finished ?? throw "null pointer dereference")._verifyData = (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._clientSum((@:checkr _hs ?? throw "null pointer dereference")._masterSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L934"
        {
            var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_finished, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L935"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L937"
        _out.__copyTo__((@:checkr _finished ?? throw "null pointer dereference")._verifyData);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L938"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _saveSessionTicket( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L904"
        if ((@:checkr _hs ?? throw "null pointer dereference")._ticket == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L905"
            return (null : go.Error);
        };
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var _cacheKey = (_c._clientSessionCacheKey()?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L910"
        if (_cacheKey == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L911"
            return (null : go.Error);
        };
        var __tmp__ = _c._sessionState(), _session:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L915"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L916"
            return _err;
        };
        (@:checkr _session ?? throw "null pointer dereference")._secret = (@:checkr _hs ?? throw "null pointer dereference")._masterSecret;
        var _cs = (go.Go.setRef(({ _ticket : (@:checkr _hs ?? throw "null pointer dereference")._ticket, _session : _session } : go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_clientsessionstatedotclientsessionstate.__type__godot_internaldotcryptodottlsdotTls_clientsessionstatedotClientSessionState })) : go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L921"
        (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientSessionCache.put(_cacheKey?.__copy__(), _cs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L922"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readSessionTicket( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L879"
        if (!(@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._ticketSupported) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L880"
            return (null : go.Error);
        };
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L884"
        if (!(@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._ticketSupported) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L885"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L886"
            return go._internal.errors.Errors_new_.new_(("tls: server sent unrequested session ticket" : go.GoString));
        };
        var __tmp__ = _c._readHandshake(go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L890"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L891"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgdott_newsessionticketmsg.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgdotT_newSessionTicketMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg>), _1 : false };
        }, _sessionTicketMsg = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L894"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L895"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L896"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_sessionTicketMsg, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgdott_newsessionticketmsg.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgdotT_newSessionTicketMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgdott_newsessionticketmsg.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgdotT_newSessionTicketMsg }))), _msg);
        };
        (@:checkr _hs ?? throw "null pointer dereference")._ticket = (@:checkr _sessionTicketMsg ?? throw "null pointer dereference")._ticket;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L900"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readFinished( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>, _out:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L846"
        {
            var _err = (_c._readChangeCipherSpec() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L847"
                return _err;
            };
        };
        var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L854"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L855"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>), _1 : false };
        }, _serverFinished = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L858"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L859"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L860"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_serverFinished, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg }))), _msg);
        };
        var _verify = (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._serverSum((@:checkr _hs ?? throw "null pointer dereference")._masterSecret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L864"
        if (((_verify.length != ((@:checkr _serverFinished ?? throw "null pointer dereference")._verifyData.length)) || (go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_verify, (@:checkr _serverFinished ?? throw "null pointer dereference")._verifyData) != (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L866"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L867"
            return go._internal.errors.Errors_new_.new_(("tls: server\'s Finished message was incorrect" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L870"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface(_serverFinished, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L871"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L874"
        _out.__copyTo__(_verify);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L875"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _processServerHello( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>):{ var _0 : Bool; var _1 : go.Error; } {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L751"
        {
            var _err = (_hs._pickCipherSuite() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L752"
                return { _0 : false, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L755"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._compressionMethod != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L756"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L757"
            return { _0 : false, _1 : go._internal.errors.Errors_new_.new_(("tls: server selected unsupported compression format" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L760"
        if ((((@:checkr _c ?? throw "null pointer dereference")._handshakes == (0 : go.GoInt)) && (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._secureRenegotiationSupported : Bool)) {
            (@:checkr _c ?? throw "null pointer dereference")._secureRenegotiation = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L762"
            if (((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._secureRenegotiation.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L763"
                _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L764"
                return { _0 : false, _1 : go._internal.errors.Errors_new_.new_(("tls: initial handshake had non-empty renegotiation extension" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L768"
        if ((((@:checkr _c ?? throw "null pointer dereference")._handshakes > (0 : go.GoInt) : Bool) && (@:checkr _c ?? throw "null pointer dereference")._secureRenegotiation : Bool)) {
            var _expectedSecureRenegotiation:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(24, 24).__setNumber32__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L770"
            (_expectedSecureRenegotiation.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _c ?? throw "null pointer dereference")._clientFinished.__slice__(0) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L771"
            (_expectedSecureRenegotiation.__slice__((12 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _c ?? throw "null pointer dereference")._serverFinished.__slice__(0) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L772"
            if (!go._internal.bytes.Bytes_equal.equal((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._secureRenegotiation, (_expectedSecureRenegotiation.__slice__(0) : go.Slice<go.GoUInt8>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L773"
                _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L774"
                return { _0 : false, _1 : go._internal.errors.Errors_new_.new_(("tls: incorrect renegotiation extension contents" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L778"
        {
            var _err = (go._internal.crypto.tls.Tls__checkalpn._checkALPN((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._alpnProtocols, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._alpnProtocol?.__copy__(), false) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L779"
                _c._sendAlert((110 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L780"
                return { _0 : false, _1 : _err };
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._clientProtocol = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._alpnProtocol?.__copy__();
        (@:checkr _c ?? throw "null pointer dereference")._scts = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._scts;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L786"
        if (!_hs._serverResumedSession()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L787"
            return { _0 : false, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L790"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._version != ((@:checkr _c ?? throw "null pointer dereference")._vers)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L791"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L792"
            return { _0 : false, _1 : go._internal.errors.Errors_new_.new_(("tls: server resumed a session with a different version" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L795"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._cipherSuite != ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L796"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L797"
            return { _0 : false, _1 : go._internal.errors.Errors_new_.new_(("tls: server resumed a session with a different cipher suite" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L801"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._extMasterSecret != ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._extendedMasterSecret)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L802"
            _c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L803"
            return { _0 : false, _1 : go._internal.errors.Errors_new_.new_(("tls: server resumed a session with a different EMS extension" : go.GoString)) };
        };
        (@:checkr _hs ?? throw "null pointer dereference")._masterSecret = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._secret;
        (@:checkr _c ?? throw "null pointer dereference")._extMasterSecret = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._extMasterSecret;
        (@:checkr _c ?? throw "null pointer dereference")._peerCertificates = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._peerCertificates;
        (@:checkr _c ?? throw "null pointer dereference")._activeCertHandles = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._c ?? throw "null pointer dereference")._activeCertHandles;
        (@:checkr _c ?? throw "null pointer dereference")._verifiedChains = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._verifiedChains;
        (@:checkr _c ?? throw "null pointer dereference")._ocspResponse = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._ocspResponse;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L815"
        if ((((@:checkr _c ?? throw "null pointer dereference")._scts.length == (0 : go.GoInt)) && ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._scts.length != (0 : go.GoInt)) : Bool)) {
            (@:checkr _c ?? throw "null pointer dereference")._scts = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._session ?? throw "null pointer dereference")._scts;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L819"
        return { _0 : true, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _serverResumedSession( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>):Bool {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L744"
        return ((({
            final value = (@:checkr _hs ?? throw "null pointer dereference")._session;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._sessionId != null : Bool) && go._internal.bytes.Bytes_equal.equal((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._sessionId, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._sessionId) : Bool);
    }
    @:keep
    @:tdfield
    static public function _establishKeys( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var __tmp__ = go._internal.crypto.tls.Tls__keysfrommastersecret._keysFromMasterSecret((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite, (@:checkr _hs ?? throw "null pointer dereference")._masterSecret, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._random, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._macLen, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._keyLen, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._ivLen), _clientMAC:go.Slice<go.GoUInt8> = __tmp__._0, _serverMAC:go.Slice<go.GoUInt8> = __tmp__._1, _clientKey:go.Slice<go.GoUInt8> = __tmp__._2, _serverKey:go.Slice<go.GoUInt8> = __tmp__._3, _clientIV:go.Slice<go.GoUInt8> = __tmp__._4, _serverIV:go.Slice<go.GoUInt8> = __tmp__._5;
        var _clientCipher:go.AnyInterface = (null : go.AnyInterface), _serverCipher:go.AnyInterface = (null : go.AnyInterface);
        var _clientHash:go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash), _serverHash:go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L726"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._cipher != null) {
            _clientCipher = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._cipher(_clientKey, _clientIV, false);
            _clientHash = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._mac(_clientMAC);
            _serverCipher = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._cipher(_serverKey, _serverIV, true);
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L736"
        (@:checkr _c ?? throw "null pointer dereference")._in._prepareCipherSpec((@:checkr _c ?? throw "null pointer dereference")._vers, _serverCipher, _serverHash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L737"
        (@:checkr _c ?? throw "null pointer dereference")._out._prepareCipherSpec((@:checkr _c ?? throw "null pointer dereference")._vers, _clientCipher, _clientHash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L738"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _doFullHandshake( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var __tmp__ = _c._readHandshake(go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L537"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L538"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg>), _1 : false };
        }, _certMsg = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L541"
        if ((!_ok || ((@:checkr _certMsg ?? throw "null pointer dereference")._certificates.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L542"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L543"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_certMsg, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg }))), _msg);
        };
        {
            var __tmp__ = _c._readHandshake(go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })));
            _msg = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L547"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L548"
            return _err;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatestatusmsgdott_certificatestatusmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatestatusmsgdotT_certificateStatusMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatestatusmsg.T_certificateStatusMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificatestatusmsg.T_certificateStatusMsg>), _1 : false };
        }, _cs = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L552"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L556"
            if (!(@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._ocspStapling) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L561"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L562"
                return go._internal.errors.Errors_new_.new_(("tls: received unexpected CertificateStatus message" : go.GoString));
            };
            (@:checkr _c ?? throw "null pointer dereference")._ocspResponse = (@:checkr _cs ?? throw "null pointer dereference")._response;
            {
                var __tmp__ = _c._readHandshake(go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })));
                _msg = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L568"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L569"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L573"
        if ((@:checkr _c ?? throw "null pointer dereference")._handshakes == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L576"
            {
                var _err = (_c._verifyServerCertificate((@:checkr _certMsg ?? throw "null pointer dereference")._certificates) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L577"
                    return _err;
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L586"
            if (!go._internal.bytes.Bytes_equal.equal((@:checkr (@:checkr _c ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)] ?? throw "null pointer dereference").raw, (@:checkr _certMsg ?? throw "null pointer dereference")._certificates[(0 : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L587"
                _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L588"
                return go._internal.errors.Errors_new_.new_(("tls: server\'s identity changed during renegotiation" : go.GoString));
            };
        };
        var _keyAgreement = ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._ka((@:checkr _c ?? throw "null pointer dereference")._vers) : go._internal.crypto.tls.Tls_t_keyagreement.T_keyAgreement);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverkeyexchangemsgdott_serverkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverkeyexchangemsgdotT_serverKeyExchangeMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>), _1 : false };
        }, _skx = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L595"
        if (_ok) {
            _err = _keyAgreement._processServerKeyExchange((@:checkr _c ?? throw "null pointer dereference")._config, (@:checkr _hs ?? throw "null pointer dereference")._hello, (@:checkr _hs ?? throw "null pointer dereference")._serverHello, (@:checkr _c ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)], _skx);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L597"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L598"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L599"
                return _err;
            };
            {
                var __tmp__ = _c._readHandshake(go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })));
                _msg = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L603"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L604"
                return _err;
            };
        };
        var _chainToSend:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate> = (null : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>);
        var _certRequested:Bool = false;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgdott_certificaterequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgdotT_certificateRequestMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg>), _1 : false };
        }, _certReq = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L611"
        if (_ok) {
            _certRequested = true;
            var _cri = go._internal.crypto.tls.Tls__certificaterequestinfofrommsg._certificateRequestInfoFromMsg((@:checkr _hs ?? throw "null pointer dereference")._ctx, (@:checkr _c ?? throw "null pointer dereference")._vers, _certReq);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L615"
            {
                {
                    var __tmp__ = _c._getClientCertificate(_cri);
                    _chainToSend = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L616"
                    _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L617"
                    return _err;
                };
            };
            {
                var __tmp__ = _c._readHandshake(go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })));
                _msg = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L621"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L622"
                return _err;
            };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellodonemsgdott_serverhellodonemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellodonemsgdotT_serverHelloDoneMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverhellodonemsg.T_serverHelloDoneMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_serverhellodonemsg.T_serverHelloDoneMsg>), _1 : false };
        }, _shd = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L627"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L628"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L629"
            return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_shd, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellodonemsgdott_serverhellodonemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellodonemsgdotT_serverHelloDoneMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellodonemsgdott_serverhellodonemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellodonemsgdotT_serverHelloDoneMsg }))), _msg);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L635"
        if (_certRequested) {
            _certMsg = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg>);
            (@:checkr _certMsg ?? throw "null pointer dereference")._certificates = (@:checkr _chainToSend ?? throw "null pointer dereference").certificate;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L638"
            {
                var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certMsg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L639"
                    return _err;
                };
            };
        };
        var __tmp__ = _keyAgreement._generateClientKeyExchange((@:checkr _c ?? throw "null pointer dereference")._config, (@:checkr _hs ?? throw "null pointer dereference")._hello, (@:checkr _c ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)]), _preMasterSecret:go.Slice<go.GoUInt8> = __tmp__._0, _ckx:go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L644"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L645"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L646"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L648"
        if (({
            final value = _ckx;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L649"
            {
                var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_ckx, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clientkeyexchangemsgdott_clientkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_clientkeyexchangemsgdotT_clientKeyExchangeMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L650"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L654"
        if ((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._extendedMasterSecret) {
            (@:checkr _c ?? throw "null pointer dereference")._extMasterSecret = true;
            (@:checkr _hs ?? throw "null pointer dereference")._masterSecret = go._internal.crypto.tls.Tls__extmasterfrompremastersecret._extMasterFromPreMasterSecret((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite, _preMasterSecret, (@:checkr _hs ?? throw "null pointer dereference")._finishedHash.sum());
        } else {
            (@:checkr _hs ?? throw "null pointer dereference")._masterSecret = go._internal.crypto.tls.Tls__masterfrompremastersecret._masterFromPreMasterSecret((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite, _preMasterSecret, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._random);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L662"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._config._writeKeyLog(("CLIENT_RANDOM" : go.GoString), (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random, (@:checkr _hs ?? throw "null pointer dereference")._masterSecret) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L663"
                _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L664"
                return go._internal.errors.Errors_new_.new_((("tls: failed to write to key log: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L667"
        if ((({
            final value = _chainToSend;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && (((@:checkr _chainToSend ?? throw "null pointer dereference").certificate.length) > (0 : go.GoInt) : Bool) : Bool)) {
            var _certVerify = (go.Go.setRef((new go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg() : go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>);
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert((@:checkr _chainToSend ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.crypto.Crypto_signer.Signer), _1 : false };
            }, _key = __tmp__._0, _ok = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L671"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L672"
                _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L673"
                return go._internal.fmt.Fmt_errorf.errorf(("tls: client certificate private key of type %T does not implement crypto.Signer" : go.GoString), (@:checkr _chainToSend ?? throw "null pointer dereference").privateKey);
            };
            var _sigType:go.GoUInt8 = (0 : go.GoUInt8);
            var _sigHash:go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L678"
            if (((@:checkr _c ?? throw "null pointer dereference")._vers >= (771 : go.GoUInt16) : Bool)) {
                var __tmp__ = go._internal.crypto.tls.Tls__selectsignaturescheme._selectSignatureScheme((@:checkr _c ?? throw "null pointer dereference")._vers, _chainToSend, (@:checkr _certReq ?? throw "null pointer dereference")._supportedSignatureAlgorithms), _signatureAlgorithm:go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L680"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L681"
                    _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L682"
                    return _err;
                };
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__typeandhashfromsignaturescheme._typeAndHashFromSignatureScheme(_signatureAlgorithm);
                    _sigType = @:tmpset0 __tmp__._0;
                    _sigHash = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L685"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L686"
                    return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                };
                (@:checkr _certVerify ?? throw "null pointer dereference")._hasSignatureAlgorithm = true;
                (@:checkr _certVerify ?? throw "null pointer dereference")._signatureAlgorithm = _signatureAlgorithm;
            } else {
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__legacytypeandhashfrompublickey._legacyTypeAndHashFromPublicKey(_key.public_());
                    _sigType = @:tmpset0 __tmp__._0;
                    _sigHash = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L692"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L693"
                    _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L694"
                    return _err;
                };
            };
            var _signed = (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._hashForClientCertificate(_sigType, _sigHash);
            var _signOpts = (go.Go.asInterface(_sigHash, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash) : go._internal.crypto.Crypto_signeropts.SignerOpts);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L700"
            if (_sigType == ((226 : go.GoUInt8))) {
                _signOpts = go.Go.asInterface((go.Go.setRef(({ saltLength : (-1 : go.GoInt), hash : _sigHash } : go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions }));
            };
            {
                var __tmp__ = _key.sign((@:checkr _c ?? throw "null pointer dereference")._config._rand(), _signed, _signOpts);
                (@:checkr _certVerify ?? throw "null pointer dereference")._signature = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L704"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L705"
                _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L706"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L709"
            {
                var __tmp__ = (@:checkr _hs ?? throw "null pointer dereference")._c._writeHandshakeRecord(go.Go.asInterface(_certVerify, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L710"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L714"
        (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._discardHandshakeBuffer();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L716"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _pickCipherSuite( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L524"
        {
            (@:checkr _hs ?? throw "null pointer dereference")._suite = go._internal.crypto.tls.Tls__mutualciphersuite._mutualCipherSuite((@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._cipherSuites, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._cipherSuite);
            if (({
                final value = (@:checkr _hs ?? throw "null pointer dereference")._suite;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L525"
                (@:checkr _hs ?? throw "null pointer dereference")._c._sendAlert((40 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L526"
                return go._internal.errors.Errors_new_.new_(("tls: server chose an unconfigured cipher suite" : go.GoString));
            };
        };
        (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._c ?? throw "null pointer dereference")._cipherSuite = (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._suite ?? throw "null pointer dereference")._id;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L530"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _handshake( _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>):go.Error {
        @:recv var _hs:go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState> = _hs;
        var _c = (@:checkr _hs ?? throw "null pointer dereference")._c;
        var __tmp__ = _hs._processServerHello(), _isResume:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L443"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L444"
            return _err;
        };
        (@:checkr _hs ?? throw "null pointer dereference")._finishedHash = go._internal.crypto.tls.Tls__newfinishedhash._newFinishedHash((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L453"
        if ((_isResume || ((((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").certificates.length == (0 : go.GoInt)) && ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").getClientCertificate == null) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L454"
            (@:checkr _hs ?? throw "null pointer dereference")._finishedHash._discardHandshakeBuffer();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L457"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._hello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L458"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L460"
        {
            var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface((@:checkr _hs ?? throw "null pointer dereference")._serverHello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })), go.Go.asInterface((go.Go.setRef((@:checkr _hs ?? throw "null pointer dereference")._finishedHash, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }))) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L461"
                return _err;
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._buffering = true;
        (@:checkr _c ?? throw "null pointer dereference")._didResume = _isResume;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L466"
        if (_isResume) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L467"
            {
                var _err = (_hs._establishKeys() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L468"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L470"
            {
                var _err = (_hs._readSessionTicket() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L471"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L473"
            {
                var _err = (_hs._readFinished(((@:checkr _c ?? throw "null pointer dereference")._serverFinished.__slice__(0) : go.Slice<go.GoUInt8>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L474"
                    return _err;
                };
            };
            (@:checkr _c ?? throw "null pointer dereference")._clientFinishedIsFirst = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L480"
            if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L481"
                {
                    var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection(_c._connectionStateLocked()?.__copy__()) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L482"
                        _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L483"
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L486"
            {
                var _err = (_hs._sendFinished(((@:checkr _c ?? throw "null pointer dereference")._clientFinished.__slice__(0) : go.Slice<go.GoUInt8>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L487"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L489"
            {
                var __tmp__ = _c._flush(), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L490"
                    return _err;
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L493"
            {
                var _err = (_hs._doFullHandshake() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L494"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L496"
            {
                var _err = (_hs._establishKeys() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L497"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L499"
            {
                var _err = (_hs._sendFinished(((@:checkr _c ?? throw "null pointer dereference")._clientFinished.__slice__(0) : go.Slice<go.GoUInt8>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L500"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L502"
            {
                var __tmp__ = _c._flush(), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L503"
                    return _err;
                };
            };
            (@:checkr _c ?? throw "null pointer dereference")._clientFinishedIsFirst = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L506"
            {
                var _err = (_hs._readSessionTicket() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L507"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L509"
            {
                var _err = (_hs._readFinished(((@:checkr _c ?? throw "null pointer dereference")._serverFinished.__slice__(0) : go.Slice<go.GoUInt8>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L510"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L513"
        {
            var _err = (_hs._saveSessionTicket() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L514"
                return _err;
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._ekm = go._internal.crypto.tls.Tls__ekmfrommastersecret._ekmFromMasterSecret((@:checkr _c ?? throw "null pointer dereference")._vers, (@:checkr _hs ?? throw "null pointer dereference")._suite, (@:checkr _hs ?? throw "null pointer dereference")._masterSecret, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._hello ?? throw "null pointer dereference")._random, (@:checkr (@:checkr _hs ?? throw "null pointer dereference")._serverHello ?? throw "null pointer dereference")._random);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L518"
        (@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.store(true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L520"
        return (null : go.Error);
    }
}
