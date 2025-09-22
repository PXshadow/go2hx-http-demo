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
@:keep @:allow(go._internal.crypto.tls.Tls.Conn_asInterface) class Conn_static_extension {
    @:keep
    @:tdfield
    static public function _sessionState( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/ticket.go#L293"
        return { _0 : (go.Go.setRef(({ _version : (@:checkr _c ?? throw "null pointer dereference")._vers, _cipherSuite : (@:checkr _c ?? throw "null pointer dereference")._cipherSuite, _createdAt : ((@:checkr _c ?? throw "null pointer dereference")._config._time().unix() : go.GoUInt64), _alpnProtocol : (@:checkr _c ?? throw "null pointer dereference")._clientProtocol?.__copy__(), _peerCertificates : (@:checkr _c ?? throw "null pointer dereference")._peerCertificates, _activeCertHandles : (@:checkr _c ?? throw "null pointer dereference")._activeCertHandles, _ocspResponse : (@:checkr _c ?? throw "null pointer dereference")._ocspResponse, _scts : (@:checkr _c ?? throw "null pointer dereference")._scts, _isClient : (@:checkr _c ?? throw "null pointer dereference")._isClient, _extMasterSecret : (@:checkr _c ?? throw "null pointer dereference")._extMasterSecret, _verifiedChains : (@:checkr _c ?? throw "null pointer dereference")._verifiedChains } : go._internal.crypto.tls.Tls_sessionstate.SessionState), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_sessionstatedotsessionstate.__type__godot_internaldotcryptodottlsdotTls_sessionstatedotSessionState })) : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _quicWaitForSignal( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L400"
            (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.unlock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.lock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L405"
            {
                var __select__ = true;
                var __c__0 = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._blockedc;
var __c__1 = null;
                while (__select__) {
                    if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._blockedc != null && __c__0.__isSend__(true)) {
                        __select__ = false;
                        {
                            __c__0.__send__(({  } : go._internal.crypto.tls.Tls_t__struct_32.T__struct_32));
                            {};
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._cancelc;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L408"
                                {
                                    final __ret__:go.Error = _c._sendAlertLocked((0 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                                    for (defer in __deferstack__) {
                                        if (defer.ran) continue;
                                        defer.ran = true;
                                        defer.f();
                                    };
                                    return __ret__;
                                };
                            };
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
__c__1.__reset__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L413"
            {
                var __select__ = true;
                var __c__0 = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._signalc;
var __c__1 = null;
                while (__select__) {
                    if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._signalc != null && __c__0.__isSend__(true)) {
                        __select__ = false;
                        {
                            __c__0.__send__(({  } : go._internal.crypto.tls.Tls_t__struct_32.T__struct_32));
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L415"
                                (@:checkr _c ?? throw "null pointer dereference")._hand.write((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._readbuf);
                                (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._readbuf = (null : go.Slice<go.GoUInt8>);
                            };
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._cancelc;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L418"
                                {
                                    final __ret__:go.Error = _c._sendAlertLocked((0 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                                    for (defer in __deferstack__) {
                                        if (defer.ran) continue;
                                        defer.ran = true;
                                        defer.f();
                                    };
                                    return __ret__;
                                };
                            };
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
__c__1.__reset__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L420"
            {
                final __ret__:go.Error = (null : go.Error);
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Error);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _quicRejectedEarlyData( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.__append__(({ kind : (6 : go._internal.crypto.tls.Tls_quiceventkind.QUICEventKind) } : go._internal.crypto.tls.Tls_quicevent.QUICEvent)) : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
    }
    @:keep
    @:tdfield
    static public function _quicHandshakeComplete( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.__append__(({ kind : (7 : go._internal.crypto.tls.Tls_quiceventkind.QUICEventKind) } : go._internal.crypto.tls.Tls_quicevent.QUICEvent)) : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
    }
    @:keep
    @:tdfield
    static public function _quicGetTransportParameters( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L367"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._transportParams == null) {
            (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.__append__(({ kind : (5 : go._internal.crypto.tls.Tls_quiceventkind.QUICEventKind) } : go._internal.crypto.tls.Tls_quicevent.QUICEvent)) : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L372"
        while ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._transportParams == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L373"
            {
                var _err = (_c._quicWaitForSignal() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L374"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L377"
        return { _0 : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._transportParams, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _quicSetTransportParameters( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _params:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.__append__(({ kind : (4 : go._internal.crypto.tls.Tls_quiceventkind.QUICEventKind), data : _params } : go._internal.crypto.tls.Tls_quicevent.QUICEvent)) : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
    }
    @:keep
    @:tdfield
    static public function _quicWriteCryptoData( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, _data:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _last:go.Ref<go._internal.crypto.tls.Tls_quicevent.QUICEvent> = (null : go.Ref<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L346"
        if ((((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.length) > (0 : go.GoInt) : Bool)) {
            _last = (go.Go.setRef((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events[(((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.length) - (1 : go.GoInt) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_quiceventdotquicevent.__type__godot_internaldotcryptodottlsdotTls_quiceventdotQUICEvent })) : go.Ref<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L349"
        if (((({
            final value = _last;
            (value == null || (value : Dynamic).__nil__);
        }) || (@:checkr _last ?? throw "null pointer dereference").kind != ((3 : go._internal.crypto.tls.Tls_quiceventkind.QUICEventKind)) : Bool) || ((@:checkr _last ?? throw "null pointer dereference").level != _level) : Bool)) {
            (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.__append__(({ kind : (3 : go._internal.crypto.tls.Tls_quiceventkind.QUICEventKind), level : _level } : go._internal.crypto.tls.Tls_quicevent.QUICEvent)) : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
            _last = (go.Go.setRef((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events[(((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.length) - (1 : go.GoInt) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_quiceventdotquicevent.__type__godot_internaldotcryptodottlsdotTls_quiceventdotQUICEvent })) : go.Ref<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
        };
        (@:checkr _last ?? throw "null pointer dereference").data = ((@:checkr _last ?? throw "null pointer dereference").data.__append__(...(_data : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _quicSetWriteSecret( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, _suite:go.GoUInt16, _secret:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.__append__(({ kind : (2 : go._internal.crypto.tls.Tls_quiceventkind.QUICEventKind), level : _level, suite : _suite, data : _secret } : go._internal.crypto.tls.Tls_quicevent.QUICEvent)) : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
    }
    @:keep
    @:tdfield
    static public function _quicSetReadSecret( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, _suite:go.GoUInt16, _secret:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._events.__append__(({ kind : (1 : go._internal.crypto.tls.Tls_quiceventkind.QUICEventKind), level : _level, suite : _suite, data : _secret } : go._internal.crypto.tls.Tls_quicevent.QUICEvent)) : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
    }
    @:keep
    @:tdfield
    static public function _quicReadHandshakeBytes( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _n:go.GoInt):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L318"
        while (((@:checkr _c ?? throw "null pointer dereference")._hand.len() < _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L319"
            {
                var _err = (_c._quicWaitForSignal() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L320"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L323"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _sendSessionTicket( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _earlyData:Bool):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _suite = go._internal.crypto.tls.Tls__ciphersuitetls13byid._cipherSuiteTLS13ByID((@:checkr _c ?? throw "null pointer dereference")._cipherSuite);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L823"
        if (({
            final value = _suite;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L824"
            return go._internal.errors.Errors_new_.new_(("tls: internal error: unknown cipher suite" : go.GoString));
        };
        var _psk = _suite._expandLabel((@:checkr _c ?? throw "null pointer dereference")._resumptionSecret, ("resumption" : go.GoString), (null : go.Slice<go.GoUInt8>), (@:checkr _suite ?? throw "null pointer dereference")._hash.size());
        var _m = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgtls13dott_newsessionticketmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgtls13dotT_newSessionTicketMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13>);
        var __tmp__ = _c._sessionState(), _state:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L834"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L835"
            return _err;
        };
        (@:checkr _state ?? throw "null pointer dereference")._secret = _psk;
        (@:checkr _state ?? throw "null pointer dereference").earlyData = _earlyData;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L839"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").wrapSession != null) {
            {
                var __tmp__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").wrapSession(_c._connectionStateLocked()?.__copy__(), _state);
                (@:checkr _m ?? throw "null pointer dereference")._label = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L841"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L842"
                return _err;
            };
        } else {
            var __tmp__ = _state.bytes(), _stateBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L846"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L847"
                _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L848"
                return _err;
            };
            {
                var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._config._encryptTicket(_stateBytes, (@:checkr _c ?? throw "null pointer dereference")._ticketKeys);
                (@:checkr _m ?? throw "null pointer dereference")._label = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L851"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L852"
                return _err;
            };
        };
        (@:checkr _m ?? throw "null pointer dereference")._lifetime = ((604800i64 : go._internal.time.Time_duration.Duration) : go.GoUInt32);
        var _ageAdd = (new go.Slice<go.GoUInt8>((4 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._config._rand().read(_ageAdd);
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L862"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L863"
            return _err;
        };
        (@:checkr _m ?? throw "null pointer dereference")._ageAdd = go._internal.encoding.binary.Binary_littleendian.littleEndian.uint32(_ageAdd);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L867"
        if (_earlyData) {
            (@:checkr _m ?? throw "null pointer dereference")._maxEarlyData = (-1u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L872"
        {
            var __tmp__ = _c._writeHandshakeRecord(go.Go.asInterface(_m, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgtls13dott_newsessionticketmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgtls13dotT_newSessionTicketMsgTLS13 })), (null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L873"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L876"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _processCertsFromClient( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _certificate:go._internal.crypto.tls.Tls_certificate.Certificate):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _certificates = _certificate.certificate;
        var _certs = (new go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>((_certificates.length : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L862"
        if (_certificates != null) for (_i => _asn1Data in _certificates) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L863"
            {
                {
                    var __tmp__ = go._internal.crypto.x509.X509_parsecertificate.parseCertificate(_asn1Data);
                    _certs[(_i : go.GoInt)] = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L864"
                    _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L865"
                    return go._internal.errors.Errors_new_.new_((("tls: failed to parse client certificate: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L867"
            if ((@:checkr _certs[(_i : go.GoInt)] ?? throw "null pointer dereference").publicKeyAlgorithm == ((1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
                var _n = ((@:checkr (go.Go.typeAssert((@:checkr _certs[(_i : go.GoInt)] ?? throw "null pointer dereference").publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) ?? throw "null pointer dereference").n.bitLen() : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L869"
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__checkkeysize._checkKeySize(_n), _max:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L870"
                        _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L871"
                        return go._internal.fmt.Fmt_errorf.errorf(("tls: client sent certificate containing RSA key larger than %d bits" : go.GoString), new go.AnyInterface(_max, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L876"
        if (((_certs.length == (0 : go.GoInt)) && go._internal.crypto.tls.Tls__requiresclientcert._requiresClientCert((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L877"
            if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L878"
                _c._sendAlert((116 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L880"
                _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L882"
            return go._internal.errors.Errors_new_.new_(("tls: client didn\'t provide a certificate" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L885"
        if ((((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientAuth >= (3 : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType) : Bool) && ((_certs.length) > (0 : go.GoInt) : Bool) : Bool)) {
            var _opts = ({ roots : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientCAs, currentTime : (@:checkr _c ?? throw "null pointer dereference")._config._time()?.__copy__(), intermediates : go._internal.crypto.x509.X509_newcertpool.newCertPool(), keyUsages : (new go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>(1, 1, ...[(2 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage)]).__setNumber32__() : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>) } : go._internal.crypto.x509.X509_verifyoptions.VerifyOptions);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L893"
            if ((_certs.__slice__((1 : go.GoInt)) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>) != null) for (__3 => _cert in (_certs.__slice__((1 : go.GoInt)) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L894"
                _opts.intermediates.addCert(_cert);
            };
            var __tmp__ = _certs[(0 : go.GoInt)].verify(_opts?.__copy__()), _chains:go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L898"
            if (_err != null) {
                var _errCertificateInvalid:go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError = ({} : go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L900"
                if (go._internal.errors.Errors_as.as(_err, new go.AnyInterface(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.x509.X509_unknownauthorityerror.UnknownAuthorityError() : go._internal.crypto.x509.X509_unknownauthorityerror.UnknownAuthorityError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_unknownauthorityerrordotunknownauthorityerror.__type__godot_internaldotcryptodotx509dotX509_unknownauthorityerrordotUnknownAuthorityError })) : go.Ref<go._internal.crypto.x509.X509_unknownauthorityerror.UnknownAuthorityError>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_unknownauthorityerrordotunknownauthorityerror.__type__godot_internaldotcryptodotx509dotX509_unknownauthorityerrordotUnknownAuthorityError), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_unknownauthorityerrordotunknownauthorityerror.__type__godot_internaldotcryptodotx509dotX509_unknownauthorityerrordotUnknownAuthorityError }))))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L901"
                    _c._sendAlert((48 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                } else if ((go._internal.errors.Errors_as.as(_err, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_errCertificateInvalid, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError })) : go.Ref<go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificateinvaliderrordotcertificateinvaliderror.__type__godot_internaldotcryptodotx509dotX509_certificateinvaliderrordotCertificateInvalidError })))) && (_errCertificateInvalid.reason == (1 : go._internal.crypto.x509.X509_invalidreason.InvalidReason)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L903"
                    _c._sendAlert((45 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L905"
                    _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L907"
                return go.Go.asInterface((go.Go.setRef(({ unverifiedCertificates : _certs, err : _err } : go._internal.crypto.tls.Tls_certificateverificationerror.CertificateVerificationError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificateverificationerrordotcertificateverificationerror.__type__godot_internaldotcryptodottlsdotTls_certificateverificationerrordotCertificateVerificationError })) : go.Ref<go._internal.crypto.tls.Tls_certificateverificationerror.CertificateVerificationError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificateverificationerrordotcertificateverificationerror.__type__godot_internaldotcryptodottlsdotTls_certificateverificationerrordotCertificateVerificationError }));
            };
            (@:checkr _c ?? throw "null pointer dereference")._verifiedChains = _chains;
        };
        (@:checkr _c ?? throw "null pointer dereference")._peerCertificates = _certs;
        (@:checkr _c ?? throw "null pointer dereference")._ocspResponse = _certificate.oCSPStaple;
        (@:checkr _c ?? throw "null pointer dereference")._scts = _certificate.signedCertificateTimestamps;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L917"
        if (((_certs.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L918"
            {
                final __type__ = (@:checkr _certs[(0 : go.GoInt)] ?? throw "null pointer dereference").publicKey;
                if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey })) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) || go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {} else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L921"
                    _c._sendAlert((43 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L922"
                    return go._internal.fmt.Fmt_errorf.errorf(("tls: client certificate contains an unsupported public key of type %T" : go.GoString), (@:checkr _certs[(0 : go.GoInt)] ?? throw "null pointer dereference").publicKey);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L926"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyPeerCertificate != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L927"
            {
                var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyPeerCertificate(_certificates, (@:checkr _c ?? throw "null pointer dereference")._verifiedChains) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L928"
                    _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L929"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L933"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readClientHello( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _ctx:go._internal.context.Context_context.Context):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L136"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L137"
            return { _0 : null, _1 : _err };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>), _1 : false };
        }, _clientHello = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L140"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L141"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L142"
            return { _0 : null, _1 : go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_clientHello, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg }))), _msg) };
        };
        var _configForClient:go.Ref<go._internal.crypto.tls.Tls_config.Config> = (null : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
        var _originalConfig = (@:checkr _c ?? throw "null pointer dereference")._config;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L147"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").getConfigForClient != null) {
            var _chi = go._internal.crypto.tls.Tls__clienthelloinfo._clientHelloInfo(_ctx, _c, _clientHello);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L149"
            {
                {
                    var __tmp__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").getConfigForClient(_chi);
                    _configForClient = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L150"
                    _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L151"
                    return { _0 : null, _1 : _err };
                } else if (({
                    final value = _configForClient;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    (@:checkr _c ?? throw "null pointer dereference")._config = _configForClient;
                };
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._ticketKeys = _originalConfig._ticketKeys(_configForClient);
        var _clientVersions = (@:checkr _clientHello ?? throw "null pointer dereference")._supportedVersions;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L159"
        if (((@:checkr _clientHello ?? throw "null pointer dereference")._supportedVersions.length) == ((0 : go.GoInt))) {
            _clientVersions = go._internal.crypto.tls.Tls__supportedversionsfrommax._supportedVersionsFromMax((@:checkr _clientHello ?? throw "null pointer dereference")._vers);
        };
        {
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._config._mutualVersion(false, _clientVersions);
            (@:checkr _c ?? throw "null pointer dereference")._vers = @:tmpset0 __tmp__._0;
            _ok = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L163"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L164"
            _c._sendAlert((70 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L165"
            return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("tls: client offered only unsupported versions: %x" : go.GoString), new go.AnyInterface(_clientVersions, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) })))) };
        };
        (@:checkr _c ?? throw "null pointer dereference")._haveVers = true;
        (@:checkr _c ?? throw "null pointer dereference")._in._version = (@:checkr _c ?? throw "null pointer dereference")._vers;
        (@:checkr _c ?? throw "null pointer dereference")._out._version = (@:checkr _c ?? throw "null pointer dereference")._vers;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L171"
        return { _0 : _clientHello, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _serverHandshake( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _ctx:go._internal.context.Context_context.Context):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __tmp__ = _c._readClientHello(_ctx), _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L43"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L44"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L47"
        if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
            var _hs = ({ _c : _c, _ctx : _ctx, _clientHello : _clientHello } : go._internal.crypto.tls.Tls_t_serverhandshakestatetls13.T_serverHandshakeStateTLS13);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L53"
            return _hs._handshake();
        };
        var _hs = ({ _c : _c, _ctx : _ctx, _clientHello : _clientHello } : go._internal.crypto.tls.Tls_t_serverhandshakestate.T_serverHandshakeState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L61"
        return _hs._handshake();
    }
    @:keep
    @:tdfield
    static public function _handleNewSessionTicket( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _msg:go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L723"
        if (!(@:checkr _c ?? throw "null pointer dereference")._isClient) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L724"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L725"
            return go._internal.errors.Errors_new_.new_(("tls: received new session ticket from a client" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L728"
        if (((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").sessionTicketsDisabled || ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientSessionCache == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L729"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L733"
        if ((@:checkr _msg ?? throw "null pointer dereference")._lifetime == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L734"
            return (null : go.Error);
        };
        var _lifetime = (((@:checkr _msg ?? throw "null pointer dereference")._lifetime : go._internal.time.Time_duration.Duration) * (1000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L737"
        if ((_lifetime > (604800000000000i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L738"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L739"
            return go._internal.errors.Errors_new_.new_(("tls: received a session ticket with invalid lifetime" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L743"
        if (((({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && (@:checkr _msg ?? throw "null pointer dereference")._maxEarlyData != ((0u32 : go.GoUInt32)) : Bool) && ((@:checkr _msg ?? throw "null pointer dereference")._maxEarlyData != (-1u32 : go.GoUInt32)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L744"
            _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L745"
            return go._internal.errors.Errors_new_.new_(("tls: invalid early data for QUIC connection" : go.GoString));
        };
        var _cipherSuite = go._internal.crypto.tls.Tls__ciphersuitetls13byid._cipherSuiteTLS13ByID((@:checkr _c ?? throw "null pointer dereference")._cipherSuite);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L749"
        if ((({
            final value = _cipherSuite;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr _c ?? throw "null pointer dereference")._resumptionSecret == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L750"
            return _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
        };
        var _psk = _cipherSuite._expandLabel((@:checkr _c ?? throw "null pointer dereference")._resumptionSecret, ("resumption" : go.GoString), (@:checkr _msg ?? throw "null pointer dereference")._nonce, (@:checkr _cipherSuite ?? throw "null pointer dereference")._hash.size());
        var __tmp__ = _c._sessionState(), _session:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L757"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L758"
            _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L759"
            return _err;
        };
        (@:checkr _session ?? throw "null pointer dereference")._secret = _psk;
        (@:checkr _session ?? throw "null pointer dereference")._useBy = ((@:checkr _c ?? throw "null pointer dereference")._config._time().add(_lifetime).unix() : go.GoUInt64);
        (@:checkr _session ?? throw "null pointer dereference")._ageAdd = (@:checkr _msg ?? throw "null pointer dereference")._ageAdd;
        (@:checkr _session ?? throw "null pointer dereference").earlyData = (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ((@:checkr _msg ?? throw "null pointer dereference")._maxEarlyData == (-1u32 : go.GoUInt32)) : Bool);
        var _cs = (go.Go.setRef(({ _ticket : (@:checkr _msg ?? throw "null pointer dereference")._label, _session : _session } : go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_clientsessionstatedotclientsessionstate.__type__godot_internaldotcryptodottlsdotTls_clientsessionstatedotClientSessionState })) : go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L767"
        {
            var _cacheKey = (_c._clientSessionCacheKey()?.__copy__() : go.GoString);
            if (_cacheKey != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L768"
                (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientSessionCache.put(_cacheKey?.__copy__(), _cs);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client_tls13.go#L771"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _clientSessionCacheKey( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.GoString {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1113"
        if ((((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").serverName.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1114"
            return (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").serverName?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1116"
        if ((@:checkr _c ?? throw "null pointer dereference")._conn != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1117"
            return ((@:checkr _c ?? throw "null pointer dereference")._conn.remoteAddr().string() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1119"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _getClientCertificate( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _cri:go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1095"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").getClientCertificate != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1096"
            return (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").getClientCertificate(_cri);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1099"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").certificates != null) for (__3 => _chain in (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").certificates) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1100"
            {
                var _err = (_cri.supportsCertificate((go.Go.setRef(_chain, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1101"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1103"
            return { _0 : (go.Go.setRef(_chain, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1107"
        return { _0 : (go.Go.setRef(({} : go._internal.crypto.tls.Tls_certificate.Certificate), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate })) : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _verifyServerCertificate( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _certificates:go.Slice<go.Slice<go.GoUInt8>>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _activeHandles = (new go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>>((_certificates.length : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>>);
        var _certs = (new go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>((_certificates.length : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L964"
        if (_certificates != null) for (_i => _asn1Data in _certificates) {
            var __tmp__ = go._internal.crypto.tls.Tls__globalcertcache._globalCertCache._newCert(_asn1Data), _cert:go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L966"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L967"
                _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L968"
                return go._internal.errors.Errors_new_.new_((("tls: failed to parse certificate from server: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L970"
            if ((@:checkr (@:checkr _cert ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").publicKeyAlgorithm == ((1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
                var _n = ((@:checkr (go.Go.typeAssert((@:checkr (@:checkr _cert ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) ?? throw "null pointer dereference").n.bitLen() : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L972"
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__checkkeysize._checkKeySize(_n), _max:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L973"
                        _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L974"
                        return go._internal.fmt.Fmt_errorf.errorf(("tls: server sent certificate containing RSA key larger than %d bits" : go.GoString), new go.AnyInterface(_max, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                    };
                };
            };
            _activeHandles[(_i : go.GoInt)] = _cert;
            _certs[(_i : go.GoInt)] = (@:checkr _cert ?? throw "null pointer dereference")._cert;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L981"
        if (!(@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").insecureSkipVerify) {
            var _opts = ({ roots : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").rootCAs, currentTime : (@:checkr _c ?? throw "null pointer dereference")._config._time()?.__copy__(), dNSName : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").serverName?.__copy__(), intermediates : go._internal.crypto.x509.X509_newcertpool.newCertPool() } : go._internal.crypto.x509.X509_verifyoptions.VerifyOptions);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L989"
            if ((_certs.__slice__((1 : go.GoInt)) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>) != null) for (__3 => _cert in (_certs.__slice__((1 : go.GoInt)) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L990"
                _opts.intermediates.addCert(_cert);
            };
            var _err:go.Error = (null : go.Error);
            {
                var __tmp__ = _certs[(0 : go.GoInt)].verify(_opts?.__copy__());
                (@:checkr _c ?? throw "null pointer dereference")._verifiedChains = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L994"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L995"
                _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L996"
                return go.Go.asInterface((go.Go.setRef(({ unverifiedCertificates : _certs, err : _err } : go._internal.crypto.tls.Tls_certificateverificationerror.CertificateVerificationError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificateverificationerrordotcertificateverificationerror.__type__godot_internaldotcryptodottlsdotTls_certificateverificationerrordotCertificateVerificationError })) : go.Ref<go._internal.crypto.tls.Tls_certificateverificationerror.CertificateVerificationError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificateverificationerrordotcertificateverificationerror.__type__godot_internaldotcryptodottlsdotTls_certificateverificationerrordotCertificateVerificationError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1000"
        {
            final __type__ = (@:checkr _certs[(0 : go.GoInt)] ?? throw "null pointer dereference").publicKey;
            {
                var __bool__ = true;
                while (__bool__) {
                    __bool__ = false;
                    if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey })) || go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1002"
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1004"
                        _c._sendAlert((43 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1005"
                        return go._internal.fmt.Fmt_errorf.errorf(("tls: server\'s certificate contains an unsupported type of public key: %T" : go.GoString), (@:checkr _certs[(0 : go.GoInt)] ?? throw "null pointer dereference").publicKey);
                    };
                    break;
                };
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._activeCertHandles = _activeHandles;
        (@:checkr _c ?? throw "null pointer dereference")._peerCertificates = _certs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1011"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyPeerCertificate != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1012"
            {
                var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyPeerCertificate(_certificates, (@:checkr _c ?? throw "null pointer dereference")._verifiedChains) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1013"
                    _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1014"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1018"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1019"
            {
                var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").verifyConnection(_c._connectionStateLocked()?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1020"
                    _c._sendAlert((42 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1021"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1025"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _pickTLSVersion( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _serverHello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _peerVersion = ((@:checkr _serverHello ?? throw "null pointer dereference")._vers : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L419"
        if ((@:checkr _serverHello ?? throw "null pointer dereference")._supportedVersion != ((0 : go.GoUInt16))) {
            _peerVersion = (@:checkr _serverHello ?? throw "null pointer dereference")._supportedVersion;
        };
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._config._mutualVersion(true, (new go.Slice<go.GoUInt16>(1, 1, ...[_peerVersion]).__setNumber32__() : go.Slice<go.GoUInt16>)), _vers:go.GoUInt16 = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L424"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L425"
            _c._sendAlert((70 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L426"
            return go._internal.fmt.Fmt_errorf.errorf(("tls: server selected unsupported protocol version %x" : go.GoString), new go.AnyInterface(_peerVersion, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint16_kind))));
        };
        (@:checkr _c ?? throw "null pointer dereference")._vers = _vers;
        (@:checkr _c ?? throw "null pointer dereference")._haveVers = true;
        (@:checkr _c ?? throw "null pointer dereference")._in._version = _vers;
        (@:checkr _c ?? throw "null pointer dereference")._out._version = _vers;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L434"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _loadSession( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _hello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _session = (null : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>), _earlySecret = (null : go.Slice<go.GoUInt8>), _binderKey = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L283"
        if (((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").sessionTicketsDisabled || ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientSessionCache == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L284"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        (@:checkr _hello ?? throw "null pointer dereference")._ticketSupported = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L289"
        if ((@:checkr _hello ?? throw "null pointer dereference")._supportedVersions[(0 : go.GoInt)] == ((772 : go.GoUInt16))) {
            (@:checkr _hello ?? throw "null pointer dereference")._pskModes = (new go.Slice<go.GoUInt8>(1, 1, ...[(1 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L298"
        if ((@:checkr _c ?? throw "null pointer dereference")._handshakes != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L299"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        var _cacheKey = (_c._clientSessionCacheKey()?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L304"
        if (_cacheKey == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L305"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        var __tmp__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientSessionCache.get(_cacheKey?.__copy__()), _cs:go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L308"
        if ((!_ok || ({
            final value = _cs;
            (value == null || (value : Dynamic).__nil__);
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L309"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        _session = (@:checkr _cs ?? throw "null pointer dereference")._session;
        var _versOk = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L315"
        if ((@:checkr _hello ?? throw "null pointer dereference")._supportedVersions != null) for (__3 => _v in (@:checkr _hello ?? throw "null pointer dereference")._supportedVersions) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L316"
            if (_v == ((@:checkr _session ?? throw "null pointer dereference")._version)) {
                _versOk = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L318"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L321"
        if (!_versOk) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L322"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L328"
        if ((@:checkr _c ?? throw "null pointer dereference")._config._time().after((@:checkr (@:checkr _session ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)] ?? throw "null pointer dereference").notAfter?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L330"
            (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientSessionCache.put(_cacheKey?.__copy__(), null);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L331"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L333"
        if (!(@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").insecureSkipVerify) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L334"
            if (((@:checkr _session ?? throw "null pointer dereference")._verifiedChains.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L336"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                    _session = __tmp__._0;
                    _earlySecret = __tmp__._1;
                    _binderKey = __tmp__._2;
                    _err = __tmp__._3;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L338"
            {
                var _err = ((@:checkr _session ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)].verifyHostname((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").serverName?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L339"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                        _session = __tmp__._0;
                        _earlySecret = __tmp__._1;
                        _binderKey = __tmp__._2;
                        _err = __tmp__._3;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L343"
        if ((@:checkr _session ?? throw "null pointer dereference")._version != ((772 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L346"
            if (({
                final value = go._internal.crypto.tls.Tls__mutualciphersuite._mutualCipherSuite((@:checkr _hello ?? throw "null pointer dereference")._cipherSuites, (@:checkr _session ?? throw "null pointer dereference")._cipherSuite);
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L347"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                    _session = __tmp__._0;
                    _earlySecret = __tmp__._1;
                    _binderKey = __tmp__._2;
                    _err = __tmp__._3;
                    __tmp__;
                };
            };
            (@:checkr _hello ?? throw "null pointer dereference")._sessionTicket = (@:checkr _cs ?? throw "null pointer dereference")._ticket;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L351"
            return { _0 : _session, _1 : _earlySecret, _2 : _binderKey, _3 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L355"
        if ((@:checkr _c ?? throw "null pointer dereference")._config._time().after(go._internal.time.Time_unix.unix(((@:checkr _session ?? throw "null pointer dereference")._useBy : go.GoInt64), (0i64 : go.GoInt64))?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L356"
            (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientSessionCache.put(_cacheKey?.__copy__(), null);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L357"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        var _cipherSuite = go._internal.crypto.tls.Tls__ciphersuitetls13byid._cipherSuiteTLS13ByID((@:checkr _session ?? throw "null pointer dereference")._cipherSuite);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L363"
        if (({
            final value = _cipherSuite;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L364"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        var _cipherSuiteOk = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L367"
        if ((@:checkr _hello ?? throw "null pointer dereference")._cipherSuites != null) for (__4 => _offeredID in (@:checkr _hello ?? throw "null pointer dereference")._cipherSuites) {
            var _offeredSuite = go._internal.crypto.tls.Tls__ciphersuitetls13byid._cipherSuiteTLS13ByID(_offeredID);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L369"
            if ((({
                final value = _offeredSuite;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _offeredSuite ?? throw "null pointer dereference")._hash == (@:checkr _cipherSuite ?? throw "null pointer dereference")._hash) : Bool)) {
                _cipherSuiteOk = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L371"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L374"
        if (!_cipherSuiteOk) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L375"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : (null : go.Error) };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L378"
        if ((({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && (@:checkr _session ?? throw "null pointer dereference").earlyData : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L381"
            if (({
                final value = go._internal.crypto.tls.Tls__mutualciphersuitetls13._mutualCipherSuiteTLS13((@:checkr _hello ?? throw "null pointer dereference")._cipherSuites, (@:checkr _session ?? throw "null pointer dereference")._cipherSuite);
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L382"
                if ((@:checkr _hello ?? throw "null pointer dereference")._alpnProtocols != null) for (__5 => _alpn in (@:checkr _hello ?? throw "null pointer dereference")._alpnProtocols) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L383"
                    if (_alpn == ((@:checkr _session ?? throw "null pointer dereference")._alpnProtocol)) {
                        (@:checkr _hello ?? throw "null pointer dereference")._earlyData = true;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L385"
                        break;
                    };
                };
            };
        };
        var _ticketAge = ((@:checkr _c ?? throw "null pointer dereference")._config._time().sub(go._internal.time.Time_unix.unix(((@:checkr _session ?? throw "null pointer dereference")._createdAt : go.GoInt64), (0i64 : go.GoInt64))?.__copy__()) : go._internal.time.Time_duration.Duration);
        var _identity = ({ _label : (@:checkr _cs ?? throw "null pointer dereference")._ticket, _obfuscatedTicketAge : (((_ticketAge / (1000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration) : go.GoUInt32) + (@:checkr _session ?? throw "null pointer dereference")._ageAdd : go.GoUInt32) } : go._internal.crypto.tls.Tls_t_pskidentity.T_pskIdentity);
        (@:checkr _hello ?? throw "null pointer dereference")._pskIdentities = (new go.Slice<go._internal.crypto.tls.Tls_t_pskidentity.T_pskIdentity>(1, 1, ...[_identity?.__copy__()].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.crypto.tls.Tls_t_pskidentity.T_pskIdentity)])) : go.Slice<go._internal.crypto.tls.Tls_t_pskidentity.T_pskIdentity>);
        (@:checkr _hello ?? throw "null pointer dereference")._pskBinders = (new go.Slice<go.Slice<go.GoUInt8>>(1, 1, ...[(new go.Slice<go.GoUInt8>(((@:checkr _cipherSuite ?? throw "null pointer dereference")._hash.size() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>)]) : go.Slice<go.Slice<go.GoUInt8>>);
        _earlySecret = _cipherSuite._extract((@:checkr _session ?? throw "null pointer dereference")._secret, (null : go.Slice<go.GoUInt8>));
        _binderKey = _cipherSuite._deriveSecret(_earlySecret, ("res binder" : go.GoString), (null : go._internal.hash.Hash_hash.Hash));
        var _transcript = ((@:checkr _cipherSuite ?? throw "null pointer dereference")._hash.new_() : go._internal.hash.Hash_hash.Hash);
        var __tmp__ = _hello._marshalWithoutBinders(), _helloBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L405"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L406"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : _err };
                _session = __tmp__._0;
                _earlySecret = __tmp__._1;
                _binderKey = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L408"
        _transcript.write(_helloBytes);
        var _pskBinders = (new go.Slice<go.Slice<go.GoUInt8>>(1, 1, ...[_cipherSuite._finishedHash(_binderKey, _transcript)]) : go.Slice<go.Slice<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L410"
        {
            var _err = (_hello._updateBinders(_pskBinders) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L411"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } = { _0 : null, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Slice<go.GoUInt8>), _3 : _err };
                    _session = __tmp__._0;
                    _earlySecret = __tmp__._1;
                    _binderKey = __tmp__._2;
                    _err = __tmp__._3;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L414"
        return { _0 : _session, _1 : _earlySecret, _2 : _binderKey, _3 : _err };
    }
    @:keep
    @:tdfield
    static public function _clientHandshake( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _ctx:go._internal.context.Context_context.Context):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L174"
            if (({
                final value = (@:checkr _c ?? throw "null pointer dereference")._config;
                (value == null || (value : Dynamic).__nil__);
            })) {
                (@:checkr _c ?? throw "null pointer dereference")._config = go._internal.crypto.tls.Tls__defaultconfig._defaultConfig();
            };
            (@:checkr _c ?? throw "null pointer dereference")._didResume = false;
            var __tmp__ = _c._makeClientHello(), _hello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg> = __tmp__._0, _ecdheKey:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L183"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L184"
                return _err;
            };
            (@:checkr _c ?? throw "null pointer dereference")._serverName = (@:checkr _hello ?? throw "null pointer dereference")._serverName?.__copy__();
            var __tmp__ = _c._loadSession(_hello), _session:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = __tmp__._0, _earlySecret:go.Slice<go.GoUInt8> = __tmp__._1, _binderKey:go.Slice<go.GoUInt8> = __tmp__._2, _err:go.Error = __tmp__._3;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L189"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L190"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L192"
            if (({
                final value = _session;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                {
                    __deferstack__.unshift({ ran : false, f : () -> ({
                        var a = function():Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L200"
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L201"
                                {
                                    var _cacheKey = (_c._clientSessionCacheKey()?.__copy__() : go.GoString);
                                    if (_cacheKey != ((go.Go.str() : go.GoString))) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L202"
                                        (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").clientSessionCache.put(_cacheKey?.__copy__(), null);
                                    };
                                };
                            };
                        };
                        a();
                    }) });
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L208"
            {
                var __tmp__ = _c._writeHandshakeRecord(go.Go.asInterface(_hello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), (null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L209"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L212"
            if ((@:checkr _hello ?? throw "null pointer dereference")._earlyData) {
                var _suite = go._internal.crypto.tls.Tls__ciphersuitetls13byid._cipherSuiteTLS13ByID((@:checkr _session ?? throw "null pointer dereference")._cipherSuite);
                var _transcript = ((@:checkr _suite ?? throw "null pointer dereference")._hash.new_() : go._internal.hash.Hash_hash.Hash);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L215"
                {
                    var _err = (go._internal.crypto.tls.Tls__transcriptmsg._transcriptMsg(go.Go.asInterface(_hello, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })), _transcript) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L216"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return _err;
                        };
                    };
                };
                var _earlyTrafficSecret = _suite._deriveSecret(_earlySecret, ("c e traffic" : go.GoString), _transcript);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L219"
                _c._quicSetWriteSecret((1 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), (@:checkr _suite ?? throw "null pointer dereference")._id, _earlyTrafficSecret);
            };
            var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L224"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L225"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>), _1 : false };
            }, _serverHello = __tmp__._0, _ok = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L229"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L230"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L231"
                {
                    final __ret__:go.Error = _err = go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_serverHello, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg }))), _msg);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L234"
            {
                var _err = (_c._pickTLSVersion(_serverHello) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L235"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
            };
            var _maxVers = ((@:checkr _c ?? throw "null pointer dereference")._config._maxSupportedVersion(true) : go.GoUInt16);
            var _tls12Downgrade = ((((@:checkr _serverHello ?? throw "null pointer dereference")._random.__slice__((24 : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoString) == ((go.Go.str("DOWNGRD", 1) : go.GoString)) : Bool);
            var _tls11Downgrade = ((((@:checkr _serverHello ?? throw "null pointer dereference")._random.__slice__((24 : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoString) == ((go.Go.str("DOWNGRD", 0) : go.GoString)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L244"
            if ((((_maxVers == ((772 : go.GoUInt16)) && ((@:checkr _c ?? throw "null pointer dereference")._vers <= (771 : go.GoUInt16) : Bool) : Bool) && ((_tls12Downgrade || _tls11Downgrade : Bool)) : Bool) || ((_maxVers == ((771 : go.GoUInt16)) && ((@:checkr _c ?? throw "null pointer dereference")._vers <= (770 : go.GoUInt16) : Bool) : Bool) && _tls11Downgrade : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L246"
                _c._sendAlert((47 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L247"
                {
                    final __ret__:go.Error = _err = go._internal.errors.Errors_new_.new_(("tls: downgrade attempt detected, possibly due to a MitM attack or a broken middlebox" : go.GoString));
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L250"
            if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
                var _hs = (go.Go.setRef(({ _c : _c, _ctx : _ctx, _serverHello : _serverHello, _hello : _hello, _ecdheKey : _ecdheKey, _session : _session, _earlySecret : _earlySecret, _binderKey : _binderKey } : go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthandshakestatetls13dott_clienthandshakestatetls13.__type__godot_internaldotcryptodottlsdotTls_t_clienthandshakestatetls13dotT_clientHandshakeStateTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestatetls13.T_clientHandshakeStateTLS13>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L263"
                {
                    final __ret__:go.Error = _err = _hs._handshake();
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _hs = (go.Go.setRef(({ _c : _c, _ctx : _ctx, _serverHello : _serverHello, _hello : _hello, _session : _session } : go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthandshakestatedott_clienthandshakestate.__type__godot_internaldotcryptodottlsdotTls_t_clienthandshakestatedotT_clientHandshakeState })) : go.Ref<go._internal.crypto.tls.Tls_t_clienthandshakestate.T_clientHandshakeState>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L274"
            {
                var _err = (_hs._handshake() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L275"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L278"
            {
                final __ret__:go.Error = _err = (null : go.Error);
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return _err;
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return _err;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _makeClientHello( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>; var _1 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _config = (@:checkr _c ?? throw "null pointer dereference")._config;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L44"
        if ((((@:checkr _config ?? throw "null pointer dereference").serverName.length == (0 : go.GoInt)) && !(@:checkr _config ?? throw "null pointer dereference").insecureSkipVerify : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L45"
            return { _0 : null, _1 : null, _2 : go._internal.errors.Errors_new_.new_(("tls: either ServerName or InsecureSkipVerify must be specified in the tls.Config" : go.GoString)) };
        };
        var _nextProtosLength = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L49"
        if ((@:checkr _config ?? throw "null pointer dereference").nextProtos != null) for (__3 => _proto in (@:checkr _config ?? throw "null pointer dereference").nextProtos) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L50"
            {
                var _l = (_proto.length : go.GoInt);
                if (((_l == (0 : go.GoInt)) || (_l > (255 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L51"
                    return { _0 : null, _1 : null, _2 : go._internal.errors.Errors_new_.new_(("tls: invalid NextProtos value" : go.GoString)) };
                } else {
                    _nextProtosLength = (_nextProtosLength + (((1 : go.GoInt) + _l : go.GoInt)) : go.GoInt);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L56"
        if ((_nextProtosLength > (65535 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L57"
            return { _0 : null, _1 : null, _2 : go._internal.errors.Errors_new_.new_(("tls: NextProtos values too large" : go.GoString)) };
        };
        var _supportedVersions = _config._supportedVersions(true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L61"
        if ((_supportedVersions.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L62"
            return { _0 : null, _1 : null, _2 : go._internal.errors.Errors_new_.new_(("tls: no supported versions satisfy MinVersion and MaxVersion" : go.GoString)) };
        };
        var _clientHelloVersion = (_config._maxSupportedVersion(true) : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L69"
        if ((_clientHelloVersion > (771 : go.GoUInt16) : Bool)) {
            _clientHelloVersion = (771 : go.GoUInt16);
        };
        var _hello = (go.Go.setRef(({ _vers : _clientHelloVersion, _compressionMethods : (new go.Slice<go.GoUInt8>(1, 1, ...[(0 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>), _random : (new go.Slice<go.GoUInt8>((32 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _extendedMasterSecret : true, _ocspStapling : true, _scts : true, _serverName : go._internal.crypto.tls.Tls__hostnameinsni._hostnameInSNI((@:checkr _config ?? throw "null pointer dereference").serverName?.__copy__())?.__copy__(), _supportedCurves : _config._curvePreferences(), _supportedPoints : (new go.Slice<go.GoUInt8>(1, 1, ...[(0 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>), _secureRenegotiationSupported : true, _alpnProtocols : (@:checkr _config ?? throw "null pointer dereference").nextProtos, _supportedVersions : _supportedVersions } : go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L88"
        if (((@:checkr _c ?? throw "null pointer dereference")._handshakes > (0 : go.GoInt) : Bool)) {
            (@:checkr _hello ?? throw "null pointer dereference")._secureRenegotiation = ((@:checkr _c ?? throw "null pointer dereference")._clientFinished.__slice__(0) : go.Slice<go.GoUInt8>);
        };
        var _preferenceOrder = go._internal.crypto.tls.Tls__ciphersuitespreferenceorder._cipherSuitesPreferenceOrder;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L93"
        if (!go._internal.crypto.tls.Tls__hasaesgcmhardwaresupport._hasAESGCMHardwareSupport) {
            _preferenceOrder = go._internal.crypto.tls.Tls__ciphersuitespreferenceordernoaes._cipherSuitesPreferenceOrderNoAES;
        };
        var _configCipherSuites = _config._cipherSuites();
        (@:checkr _hello ?? throw "null pointer dereference")._cipherSuites = (new go.Slice<go.GoUInt16>((0 : go.GoInt).toBasic(), (_configCipherSuites.length)).__setNumber32__() : go.Slice<go.GoUInt16>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L99"
        if (_preferenceOrder != null) for (__4 => _suiteId in _preferenceOrder) {
            var _suite = go._internal.crypto.tls.Tls__mutualciphersuite._mutualCipherSuite(_configCipherSuites, _suiteId);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L101"
            if (({
                final value = _suite;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L102"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L106"
            if ((((@:checkr _hello ?? throw "null pointer dereference")._vers < (771 : go.GoUInt16) : Bool) && (((@:checkr _suite ?? throw "null pointer dereference")._flags & (4 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L107"
                continue;
            };
            (@:checkr _hello ?? throw "null pointer dereference")._cipherSuites = ((@:checkr _hello ?? throw "null pointer dereference")._cipherSuites.__append__(_suiteId) : go.Slice<go.GoUInt16>);
        };
        var __tmp__ = go._internal.io.Io_readfull.readFull(_config._rand(), (@:checkr _hello ?? throw "null pointer dereference")._random), __5:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L113"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L114"
            return { _0 : null, _1 : null, _2 : go._internal.errors.Errors_new_.new_((("tls: short read from Rand: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L122"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _hello ?? throw "null pointer dereference")._sessionId = (new go.Slice<go.GoUInt8>((32 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L124"
            {
                var __tmp__ = go._internal.io.Io_readfull.readFull(_config._rand(), (@:checkr _hello ?? throw "null pointer dereference")._sessionId), __6:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L125"
                    return { _0 : null, _1 : null, _2 : go._internal.errors.Errors_new_.new_((("tls: short read from Rand: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L129"
        if (((@:checkr _hello ?? throw "null pointer dereference")._vers >= (771 : go.GoUInt16) : Bool)) {
            (@:checkr _hello ?? throw "null pointer dereference")._supportedSignatureAlgorithms = go._internal.crypto.tls.Tls__supportedsignaturealgorithms._supportedSignatureAlgorithms();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L132"
        if (go._internal.crypto.tls.Tls__testingonlyforceclienthellosignaturealgorithms._testingOnlyForceClientHelloSignatureAlgorithms != null) {
            (@:checkr _hello ?? throw "null pointer dereference")._supportedSignatureAlgorithms = go._internal.crypto.tls.Tls__testingonlyforceclienthellosignaturealgorithms._testingOnlyForceClientHelloSignatureAlgorithms;
        };
        var _key:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = (null : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L137"
        if ((@:checkr _hello ?? throw "null pointer dereference")._supportedVersions[(0 : go.GoInt)] == ((772 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L139"
            if (((@:checkr _hello ?? throw "null pointer dereference")._supportedVersions.length) == ((1 : go.GoInt))) {
                (@:checkr _hello ?? throw "null pointer dereference")._cipherSuites = (null : go.Slice<go.GoUInt16>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L142"
            if (go._internal.crypto.tls.Tls__hasaesgcmhardwaresupport._hasAESGCMHardwareSupport) {
                (@:checkr _hello ?? throw "null pointer dereference")._cipherSuites = ((@:checkr _hello ?? throw "null pointer dereference")._cipherSuites.__append__(...(go._internal.crypto.tls.Tls__defaultciphersuitestls13._defaultCipherSuitesTLS13 : Array<go.GoUInt16>)) : go.Slice<go.GoUInt16>);
            } else {
                (@:checkr _hello ?? throw "null pointer dereference")._cipherSuites = ((@:checkr _hello ?? throw "null pointer dereference")._cipherSuites.__append__(...(go._internal.crypto.tls.Tls__defaultciphersuitestls13noaes._defaultCipherSuitesTLS13NoAES : Array<go.GoUInt16>)) : go.Slice<go.GoUInt16>);
            };
            var _curveID = (_config._curvePreferences()[(0 : go.GoInt)] : go._internal.crypto.tls.Tls_curveid.CurveID);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L149"
            {
                var __tmp__ = go._internal.crypto.tls.Tls__curveforcurveid._curveForCurveID(_curveID), __6:go._internal.crypto.ecdh.Ecdh_curve.Curve = __tmp__._0, _ok:Bool = __tmp__._1;
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L150"
                    return { _0 : null, _1 : null, _2 : go._internal.errors.Errors_new_.new_(("tls: CurvePreferences includes unsupported curve" : go.GoString)) };
                };
            };
            {
                var __tmp__ = go._internal.crypto.tls.Tls__generateecdhekey._generateECDHEKey(_config._rand(), _curveID);
                _key = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L153"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L154"
                return { _0 : null, _1 : null, _2 : _err };
            };
            (@:checkr _hello ?? throw "null pointer dereference")._keyShares = (new go.Slice<go._internal.crypto.tls.Tls_t_keyshare.T_keyShare>(1, 1, ...[({ _group : _curveID, _data : _key.publicKey().bytes() } : go._internal.crypto.tls.Tls_t_keyshare.T_keyShare)].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.crypto.tls.Tls_t_keyshare.T_keyShare)])) : go.Slice<go._internal.crypto.tls.Tls_t_keyshare.T_keyShare>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L159"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            var __tmp__ = _c._quicGetTransportParameters(), _p:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L161"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L162"
                return { _0 : null, _1 : null, _2 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L164"
            if (_p == null) {
                _p = (new go.Slice<go.GoUInt8>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoUInt8>);
            };
            (@:checkr _hello ?? throw "null pointer dereference")._quicTransportParameters = _p;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L170"
        return { _0 : _hello, _1 : _key, _2 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function verifyHostname( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _host:go.GoString):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1643"
            (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1645"
            if (!(@:checkr _c ?? throw "null pointer dereference")._isClient) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1646"
                {
                    final __ret__:go.Error = go._internal.errors.Errors_new_.new_(("tls: VerifyHostname called on TLS server connection" : go.GoString));
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1648"
            if (!(@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.load()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1649"
                {
                    final __ret__:go.Error = go._internal.errors.Errors_new_.new_(("tls: handshake has not yet been performed" : go.GoString));
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1651"
            if (((@:checkr _c ?? throw "null pointer dereference")._verifiedChains.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1652"
                {
                    final __ret__:go.Error = go._internal.errors.Errors_new_.new_(("tls: handshake did not verify certificate chain" : go.GoString));
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1654"
            {
                final __ret__:go.Error = (@:checkr _c ?? throw "null pointer dereference")._peerCertificates[(0 : go.GoInt)].verifyHostname(_host?.__copy__());
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Error);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function oCSPResponse( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1633"
            (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1636"
            {
                final __ret__:go.Slice<go.GoUInt8> = (@:checkr _c ?? throw "null pointer dereference")._ocspResponse;
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Slice<go.GoUInt8>);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Slice<go.GoUInt8>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _connectionStateLocked( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go._internal.crypto.tls.Tls_connectionstate.ConnectionState {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _state:go._internal.crypto.tls.Tls_connectionstate.ConnectionState = ({} : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
        _state.handshakeComplete = (@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.load();
        _state.version = (@:checkr _c ?? throw "null pointer dereference")._vers;
        _state.negotiatedProtocol = (@:checkr _c ?? throw "null pointer dereference")._clientProtocol?.__copy__();
        _state.didResume = (@:checkr _c ?? throw "null pointer dereference")._didResume;
        _state.negotiatedProtocolIsMutual = true;
        _state.serverName = (@:checkr _c ?? throw "null pointer dereference")._serverName?.__copy__();
        _state.cipherSuite = (@:checkr _c ?? throw "null pointer dereference")._cipherSuite;
        _state.peerCertificates = (@:checkr _c ?? throw "null pointer dereference")._peerCertificates;
        _state.verifiedChains = (@:checkr _c ?? throw "null pointer dereference")._verifiedChains;
        _state.signedCertificateTimestamps = (@:checkr _c ?? throw "null pointer dereference")._scts;
        _state.oCSPResponse = (@:checkr _c ?? throw "null pointer dereference")._ocspResponse;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1615"
        if ((((!(@:checkr _c ?? throw "null pointer dereference")._didResume || (@:checkr _c ?? throw "null pointer dereference")._extMasterSecret : Bool)) && ((@:checkr _c ?? throw "null pointer dereference")._vers != (772 : go.GoUInt16)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1616"
            if ((@:checkr _c ?? throw "null pointer dereference")._clientFinishedIsFirst) {
                _state.tLSUnique = ((@:checkr _c ?? throw "null pointer dereference")._clientFinished.__slice__(0) : go.Slice<go.GoUInt8>);
            } else {
                _state.tLSUnique = ((@:checkr _c ?? throw "null pointer dereference")._serverFinished.__slice__(0) : go.Slice<go.GoUInt8>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1622"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").renegotiation != ((0 : go._internal.crypto.tls.Tls_renegotiationsupport.RenegotiationSupport))) {
            _state._ekm = go._internal.crypto.tls.Tls__noexportedkeyingmaterial._noExportedKeyingMaterial;
        } else {
            _state._ekm = (@:checkr _c ?? throw "null pointer dereference")._ekm;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1627"
        return _state?.__copy__();
    }
    @:keep
    @:tdfield
    static public function connectionState( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go._internal.crypto.tls.Tls_connectionstate.ConnectionState {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1597"
            (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1599"
            {
                final __ret__:go._internal.crypto.tls.Tls_connectionstate.ConnectionState = _c._connectionStateLocked()?.__copy__();
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return ({} : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return ({} : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _handshakeContext( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _ctx:go._internal.context.Context_context.Context):go.Error return null;
    @:keep
    @:tdfield
    static public function handshakeContext( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _ctx:go._internal.context.Context_context.Context):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1492"
        return _c._handshakeContext(_ctx);
    }
    @:keep
    @:tdfield
    static public function handshake( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1476"
        return _c.handshakeContext(go._internal.context.Context_background.background());
    }
    @:keep
    @:tdfield
    static public function _closeNotify( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1448"
            (@:checkr _c ?? throw "null pointer dereference")._out.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._out.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1451"
            if (!(@:checkr _c ?? throw "null pointer dereference")._closeNotifySent) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1453"
                _c.setWriteDeadline(go._internal.time.Time_now.now().add((5000000000i64 : go._internal.time.Time_duration.Duration))?.__copy__());
                (@:checkr _c ?? throw "null pointer dereference")._closeNotifyErr = _c._sendAlertLocked((0 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                (@:checkr _c ?? throw "null pointer dereference")._closeNotifySent = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1457"
                _c.setWriteDeadline(go._internal.time.Time_now.now()?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1459"
            {
                final __ret__:go.Error = (@:checkr _c ?? throw "null pointer dereference")._closeNotifyErr;
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Error);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function closeWrite( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1440"
        if (!(@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.load()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1441"
            return go._internal.crypto.tls.Tls__errearlyclosewrite._errEarlyCloseWrite;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1444"
        return _c._closeNotify();
    }
    @:keep
    @:tdfield
    static public function close( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _x:go.GoInt32 = (0 : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1402"
        while (true) {
            _x = (@:checkr _c ?? throw "null pointer dereference")._activeCall.load();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1404"
            if ((_x & (1 : go.GoInt32) : go.GoInt32) != ((0 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1405"
                return go._internal.net.Net_errclosed.errClosed;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1407"
            if ((@:checkr _c ?? throw "null pointer dereference")._activeCall.compareAndSwap(_x, (_x | (1 : go.GoInt32) : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1408"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1411"
        if (_x != ((0 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1418"
            return (@:checkr _c ?? throw "null pointer dereference")._conn.close();
        };
        var _alertErr:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1422"
        if ((@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.load()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1423"
            {
                var _err = (_c._closeNotify() : go.Error);
                if (_err != null) {
                    _alertErr = go._internal.fmt.Fmt_errorf.errorf(("tls: failed to send closeNotify alert (but connection was closed anyway): %w" : go.GoString), ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }));
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1428"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._conn.close() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1429"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1431"
        return _alertErr;
    }
    @:keep
    @:tdfield
    static public function read( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1356"
            {
                var _err = (_c.handshake() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1357"
                    return { _0 : (0 : go.GoInt), _1 : _err };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1359"
            if ((_b.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1362"
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1365"
            (@:checkr _c ?? throw "null pointer dereference")._in.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._in.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1368"
            while ((@:checkr _c ?? throw "null pointer dereference")._input.len() == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1369"
                {
                    var _err = (_c._readRecord() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1370"
                        {
                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1372"
                while (((@:checkr _c ?? throw "null pointer dereference")._hand.len() > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1373"
                    {
                        var _err = (_c._handlePostHandshakeMessage() : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1374"
                            {
                                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return __ret__;
                            };
                        };
                    };
                };
            };
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._input.read(_b), _n:go.GoInt = __tmp__._0, __3:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1388"
            if ((((_n != ((0 : go.GoInt)) && (@:checkr _c ?? throw "null pointer dereference")._input.len() == ((0 : go.GoInt)) : Bool) && ((@:checkr _c ?? throw "null pointer dereference")._rawInput.len() > (0 : go.GoInt) : Bool) : Bool) && (((@:checkr _c ?? throw "null pointer dereference")._rawInput.bytes()[(0 : go.GoInt)] : go._internal.crypto.tls.Tls_t_recordtype.T_recordType) == (21 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1390"
                {
                    var _err = (_c._readRecord() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1391"
                        {
                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1395"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _handleKeyUpdate( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _keyUpdate:go.Ref<go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1313"
            if (({
                final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1314"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1315"
                return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go._internal.errors.Errors_new_.new_(("tls: received unexpected key update message" : go.GoString)));
            };
            var _cipherSuite = go._internal.crypto.tls.Tls__ciphersuitetls13byid._cipherSuiteTLS13ByID((@:checkr _c ?? throw "null pointer dereference")._cipherSuite);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1319"
            if (({
                final value = _cipherSuite;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1320"
                return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
            };
            var _newSecret = _cipherSuite._nextTrafficSecret((@:checkr _c ?? throw "null pointer dereference")._in._trafficSecret);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1324"
            (@:checkr _c ?? throw "null pointer dereference")._in._setTrafficSecret(_cipherSuite, (0 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), _newSecret);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1326"
            if ((@:checkr _keyUpdate ?? throw "null pointer dereference")._updateRequested) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1327"
                (@:checkr _c ?? throw "null pointer dereference")._out.lock();
                {
                    final __f__ = (@:checkr _c ?? throw "null pointer dereference")._out.unlock;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                var _msg = (go.Go.setRef((new go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg() : go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_keyupdatemsgdott_keyupdatemsg.__type__godot_internaldotcryptodottlsdotTls_t_keyupdatemsgdotT_keyUpdateMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg>);
                var __tmp__ = _msg._marshal(), _msgBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1332"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1333"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
                {
                    var __tmp__ = _c._writeRecordLocked((22 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _msgBytes);
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1336"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1338"
                    (@:checkr _c ?? throw "null pointer dereference")._out._setErrorLocked(_err);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1339"
                    {
                        final __ret__:go.Error = (null : go.Error);
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                var _newSecret = _cipherSuite._nextTrafficSecret((@:checkr _c ?? throw "null pointer dereference")._out._trafficSecret);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1343"
                (@:checkr _c ?? throw "null pointer dereference")._out._setTrafficSecret(_cipherSuite, (0 : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel), _newSecret);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1346"
            {
                final __ret__:go.Error = (null : go.Error);
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Error);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _handlePostHandshakeMessage( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1284"
        if ((@:checkr _c ?? throw "null pointer dereference")._vers != ((772 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1285"
            return _c._handleRenegotiation();
        };
        var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1289"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1290"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1292"
        (@:checkr _c ?? throw "null pointer dereference")._retryCount++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1293"
        if (((@:checkr _c ?? throw "null pointer dereference")._retryCount > (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1294"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1295"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go._internal.errors.Errors_new_.new_(("tls: too many non-advancing records" : go.GoString)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1298"
        {
            final __type__ = _msg;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgtls13dott_newsessionticketmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgtls13dotT_newSessionTicketMsgTLS13 }))) {
                var _msg:go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13> = __type__ == null ? (null : go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1300"
                return _c._handleNewSessionTicket(_msg);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_keyupdatemsgdott_keyupdatemsg.__type__godot_internaldotcryptodottlsdotTls_t_keyupdatemsgdotT_keyUpdateMsg }))) {
                var _msg:go.Ref<go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg> = __type__ == null ? (null : go.Ref<go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1302"
                return _c._handleKeyUpdate(_msg);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1308"
        _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1309"
        return go._internal.fmt.Fmt_errorf.errorf(("tls: received unexpected handshake message of type %T" : go.GoString), _msg);
    }
    @:keep
    @:tdfield
    static public function _handleRenegotiation( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1238"
            if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1239"
                return go._internal.errors.Errors_new_.new_(("tls: internal error: unexpected renegotiation" : go.GoString));
            };
            var __tmp__ = _c._readHandshake((null : go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash)), _msg:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1243"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1244"
                return _err;
            };
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_msg, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_hellorequestmsgdott_hellorequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_hellorequestmsgdotT_helloRequestMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_hellorequestmsg.T_helloRequestMsg>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_t_hellorequestmsg.T_helloRequestMsg>), _1 : false };
            }, _helloReq = __tmp__._0, _ok = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1248"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1249"
                _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1250"
                return go._internal.crypto.tls.Tls__unexpectedmessageerror._unexpectedMessageError(new go.AnyInterface(go.Go.asInterface(_helloReq, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_hellorequestmsgdott_hellorequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_hellorequestmsgdotT_helloRequestMsg), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_hellorequestmsgdott_hellorequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_hellorequestmsgdotT_helloRequestMsg }))), _msg);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1253"
            if (!(@:checkr _c ?? throw "null pointer dereference")._isClient) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1254"
                return _c._sendAlert((100 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1257"
            {
                final __value__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").renegotiation;
                if (__value__ == ((0 : go._internal.crypto.tls.Tls_renegotiationsupport.RenegotiationSupport))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1259"
                    return _c._sendAlert((100 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                } else if (__value__ == ((1 : go._internal.crypto.tls.Tls_renegotiationsupport.RenegotiationSupport))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1261"
                    if (((@:checkr _c ?? throw "null pointer dereference")._handshakes > (1 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1262"
                        return _c._sendAlert((100 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    };
                } else if (__value__ == ((2 : go._internal.crypto.tls.Tls_renegotiationsupport.RenegotiationSupport))) {} else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1267"
                    _c._sendAlert((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1268"
                    return go._internal.errors.Errors_new_.new_(("tls: unknown Renegotiation value" : go.GoString));
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1271"
            (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1274"
            (@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.store(false);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1275"
            {
                (@:checkr _c ?? throw "null pointer dereference")._handshakeErr = _c._clientHandshake(go._internal.context.Context_background.background());
                if ((@:checkr _c ?? throw "null pointer dereference")._handshakeErr == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1276"
                    (@:checkr _c ?? throw "null pointer dereference")._handshakes++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1278"
            {
                final __ret__:go.Error = (@:checkr _c ?? throw "null pointer dereference")._handshakeErr;
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Error);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function write( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1182"
            while (true) {
                var _x = ((@:checkr _c ?? throw "null pointer dereference")._activeCall.load() : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1184"
                if ((_x & (1 : go.GoInt32) : go.GoInt32) != ((0 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1185"
                    return { _0 : (0 : go.GoInt), _1 : go._internal.net.Net_errclosed.errClosed };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1187"
                if ((@:checkr _c ?? throw "null pointer dereference")._activeCall.compareAndSwap(_x, (_x + (2 : go.GoInt32) : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1188"
                    break;
                };
            };
            {
                var _a0 = (-2 : go.GoInt32);
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._activeCall.add;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1193"
            {
                var _err = (_c.handshake() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1194"
                    {
                        final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1197"
            (@:checkr _c ?? throw "null pointer dereference")._out.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._out.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1200"
            {
                var _err = ((@:checkr _c ?? throw "null pointer dereference")._out._err : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1201"
                    {
                        final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1204"
            if (!(@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.load()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1205"
                {
                    final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((80 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) };
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1208"
            if ((@:checkr _c ?? throw "null pointer dereference")._closeNotifySent) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1209"
                {
                    final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.crypto.tls.Tls__errshutdown._errShutdown };
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _m:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1222"
            if ((((_b.length) > (1 : go.GoInt) : Bool) && ((@:checkr _c ?? throw "null pointer dereference")._vers == (769 : go.GoUInt16)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1223"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert((@:checkr _c ?? throw "null pointer dereference")._out._cipher, _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_blockmodedotblockmode.__type__godot_internaldotcryptodotcipherdotCipher_blockmodedotBlockMode) : go._internal.crypto.cipher.Cipher_blockmode.BlockMode), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go._internal.crypto.cipher.Cipher_blockmode.BlockMode), _1 : false };
                    }, __3 = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        var __tmp__ = _c._writeRecordLocked((23 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), (_b.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1225"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1226"
                            {
                                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _c ?? throw "null pointer dereference")._out._setErrorLocked(_err) };
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return __ret__;
                            };
                        };
                        {
                            final __tmp__0 = (1 : go.GoInt);
                            final __tmp__1 = (_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
                            _m = @:binopAssign __tmp__0;
                            _b = @:binopAssign __tmp__1;
                        };
                    };
                };
            };
            var __tmp__ = _c._writeRecordLocked((23 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _b), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1233"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_n + _m : go.GoInt), _1 : (@:checkr _c ?? throw "null pointer dereference")._out._setErrorLocked(_err) };
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _unmarshalHandshakeMessage( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _data:go.Slice<go.GoUInt8>, _transcript:go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash):{ var _0 : go._internal.crypto.tls.Tls_t_handshakemessage.T_handshakeMessage; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _m:go._internal.crypto.tls.Tls_t_handshakemessage.T_handshakeMessage = (null : go._internal.crypto.tls.Tls_t_handshakemessage.T_handshakeMessage);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1103"
        {
            final __value__ = _data[(0 : go.GoInt)];
            if (__value__ == ((0 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_hellorequestmsg.T_helloRequestMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_hellorequestmsgdott_hellorequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_hellorequestmsgdotT_helloRequestMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_hellorequestmsg.T_helloRequestMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_hellorequestmsgdott_hellorequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_hellorequestmsgdotT_helloRequestMsg }));
            } else if (__value__ == ((1 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg }));
            } else if (__value__ == ((2 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg }));
            } else if (__value__ == ((4 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1111"
                if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
                    _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgtls13dott_newsessionticketmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgtls13dotT_newSessionTicketMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgtls13dott_newsessionticketmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgtls13dotT_newSessionTicketMsgTLS13 }));
                } else {
                    _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgdott_newsessionticketmsg.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgdotT_newSessionTicketMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_newsessionticketmsgdott_newsessionticketmsg.__type__godot_internaldotcryptodottlsdotTls_t_newsessionticketmsgdotT_newSessionTicketMsg }));
                };
            } else if (__value__ == ((11 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1117"
                if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
                    _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsgtls13.T_certificateMsgTLS13>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgtls13dott_certificatemsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgtls13dotT_certificateMsgTLS13 }));
                } else {
                    _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatemsgdott_certificatemsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatemsgdotT_certificateMsg }));
                };
            } else if (__value__ == ((13 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1123"
                if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
                    _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgtls13dott_certificaterequestmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgtls13dotT_certificateRequestMsgTLS13 })) : go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsgtls13.T_certificateRequestMsgTLS13>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgtls13dott_certificaterequestmsgtls13.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgtls13dotT_certificateRequestMsgTLS13 }));
                } else {
                    _m = go.Go.asInterface((go.Go.setRef(({ _hasSignatureAlgorithm : ((@:checkr _c ?? throw "null pointer dereference")._vers >= (771 : go.GoUInt16) : Bool) } : go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgdott_certificaterequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgdotT_certificateRequestMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificaterequestmsg.T_certificateRequestMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificaterequestmsgdott_certificaterequestmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificaterequestmsgdotT_certificateRequestMsg }));
                };
            } else if (__value__ == ((22 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_certificatestatusmsg.T_certificateStatusMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatestatusmsgdott_certificatestatusmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatestatusmsgdotT_certificateStatusMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificatestatusmsg.T_certificateStatusMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificatestatusmsgdott_certificatestatusmsg.__type__godot_internaldotcryptodottlsdotTls_t_certificatestatusmsgdotT_certificateStatusMsg }));
            } else if (__value__ == ((12 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverkeyexchangemsgdott_serverkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverkeyexchangemsgdotT_serverKeyExchangeMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverkeyexchangemsgdott_serverkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverkeyexchangemsgdotT_serverKeyExchangeMsg }));
            } else if (__value__ == ((14 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_serverhellodonemsg.T_serverHelloDoneMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellodonemsgdott_serverhellodonemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellodonemsgdotT_serverHelloDoneMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_serverhellodonemsg.T_serverHelloDoneMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellodonemsgdott_serverhellodonemsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellodonemsgdotT_serverHelloDoneMsg }));
            } else if (__value__ == ((16 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clientkeyexchangemsgdott_clientkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_clientkeyexchangemsgdotT_clientKeyExchangeMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clientkeyexchangemsgdott_clientkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_clientkeyexchangemsgdotT_clientKeyExchangeMsg }));
            } else if (__value__ == ((15 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({ _hasSignatureAlgorithm : ((@:checkr _c ?? throw "null pointer dereference")._vers >= (771 : go.GoUInt16) : Bool) } : go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_certificateverifymsg.T_certificateVerifyMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_certificateverifymsgdott_certificateverifymsg.__type__godot_internaldotcryptodottlsdotTls_t_certificateverifymsgdotT_certificateVerifyMsg }));
            } else if (__value__ == ((20 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_finishedmsg.T_finishedMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedmsgdott_finishedmsg.__type__godot_internaldotcryptodottlsdotTls_t_finishedmsgdotT_finishedMsg }));
            } else if (__value__ == ((8 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_encryptedextensionsmsgdott_encryptedextensionsmsg.__type__godot_internaldotcryptodottlsdotTls_t_encryptedextensionsmsgdotT_encryptedExtensionsMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_encryptedextensionsmsgdott_encryptedextensionsmsg.__type__godot_internaldotcryptodottlsdotTls_t_encryptedextensionsmsgdotT_encryptedExtensionsMsg }));
            } else if (__value__ == ((5 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_endofearlydatamsg.T_endOfEarlyDataMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_endofearlydatamsgdott_endofearlydatamsg.__type__godot_internaldotcryptodottlsdotTls_t_endofearlydatamsgdotT_endOfEarlyDataMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_endofearlydatamsg.T_endOfEarlyDataMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_endofearlydatamsgdott_endofearlydatamsg.__type__godot_internaldotcryptodottlsdotTls_t_endofearlydatamsgdotT_endOfEarlyDataMsg }));
            } else if (__value__ == ((24 : go.GoUInt8))) {
                _m = go.Go.asInterface((go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_keyupdatemsgdott_keyupdatemsg.__type__godot_internaldotcryptodottlsdotTls_t_keyupdatemsgdotT_keyUpdateMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_keyupdatemsgdott_keyupdatemsg.__type__godot_internaldotcryptodottlsdotTls_t_keyupdatemsgdotT_keyUpdateMsg }));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1151"
                return { _0 : (null : go._internal.crypto.tls.Tls_t_handshakemessage.T_handshakeMessage), _1 : (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert))) };
            };
        };
        _data = ((null : go.Slice<go.GoUInt8>).__append__(...(_data : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1159"
        if (!_m._unmarshal(_data)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1160"
            return { _0 : (null : go._internal.crypto.tls.Tls_t_handshakemessage.T_handshakeMessage), _1 : (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert))) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1163"
        if (_transcript != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1164"
            _transcript.write(_data);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1167"
        return { _0 : _m, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _readHandshake( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _transcript:go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash):{ var _0 : go.AnyInterface; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1085"
        {
            var _err = (_c._readHandshakeBytes((4 : go.GoInt)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1086"
                return { _0 : (null : go.AnyInterface), _1 : _err };
            };
        };
        var _data = (@:checkr _c ?? throw "null pointer dereference")._hand.bytes();
        var _n = ((((_data[(1 : go.GoInt)] : go.GoInt) << (16i64 : go.GoUInt64) : go.GoInt) | ((_data[(2 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) : go.GoInt) | (_data[(3 : go.GoInt)] : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1090"
        if ((_n > (65536 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1091"
            _c._sendAlertLocked((80 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1092"
            return { _0 : (null : go.AnyInterface), _1 : (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go._internal.fmt.Fmt_errorf.errorf(("tls: handshake message of length %d bytes exceeds maximum of %d bytes" : go.GoString), new go.AnyInterface(_n, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface((65536 : go.GoInt), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1094"
        {
            var _err = (_c._readHandshakeBytes(((4 : go.GoInt) + _n : go.GoInt)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1095"
                return { _0 : (null : go.AnyInterface), _1 : _err };
            };
        };
        _data = (@:checkr _c ?? throw "null pointer dereference")._hand.next(((4 : go.GoInt) + _n : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1098"
        return ({
            @:explicitConversion final __tmp__ = _c._unmarshalHandshakeMessage(_data, _transcript);
            { _0 : ({
                final __t__ = __tmp__._0;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_handshakemessagedott_handshakemessage.__type__godot_internaldotcryptodottlsdotTls_t_handshakemessagedotT_handshakeMessage)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function _readHandshakeBytes( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _n:go.GoInt):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1070"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1071"
            return _c._quicReadHandshakeBytes(_n);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1073"
        while (((@:checkr _c ?? throw "null pointer dereference")._hand.len() < _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1074"
            {
                var _err = (_c._readRecord() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1075"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1078"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _writeChangeCipherRecord( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1062"
            (@:checkr _c ?? throw "null pointer dereference")._out.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._out.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var __tmp__ = _c._writeRecordLocked((20 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), (new go.Slice<go.GoUInt8>(1, 1, ...[(1 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>)), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1065"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _err;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Error);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _writeHandshakeRecord( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _msg:go._internal.crypto.tls.Tls_t_handshakemessage.T_handshakeMessage, _transcript:go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1045"
            (@:checkr _c ?? throw "null pointer dereference")._out.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._out.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var __tmp__ = _msg._marshal(), _data:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1049"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1050"
                {
                    final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1052"
            if (_transcript != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1053"
                _transcript.write(_data);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1056"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = _c._writeRecordLocked((22 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _data);
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _writeRecordLocked( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _typ:go._internal.crypto.tls.Tls_t_recordtype.T_recordType, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L971"
            if (({
                final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L972"
                if (_typ != ((22 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L973"
                    return { _0 : (0 : go.GoInt), _1 : go._internal.errors.Errors_new_.new_(("tls: internal error: sending non-handshake message to QUIC transport" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L975"
                _c._quicWriteCryptoData((@:checkr _c ?? throw "null pointer dereference")._out._level, _data);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L976"
                if (!(@:checkr _c ?? throw "null pointer dereference")._buffering) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L977"
                    {
                        var __tmp__ = _c._flush(), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L978"
                            return { _0 : (0 : go.GoInt), _1 : _err };
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L981"
                return { _0 : (_data.length), _1 : (null : go.Error) };
            };
            var _outBufPtr = (go.Go.typeAssert(go._internal.crypto.tls.Tls__outbufpool._outBufPool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>);
            var _outBuf = (_outBufPtr : go.Slice<go.GoUInt8>);
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        @:_1 (_outBufPtr : go.Slice<go.GoUInt8>).__setData__(_outBuf);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L993"
                        go._internal.crypto.tls.Tls__outbufpool._outBufPool.put(new go.AnyInterface(_outBufPtr, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }))));
                    };
                    a();
                }) });
            };
            var _n:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L997"
            while (((_data.length) > (0 : go.GoInt) : Bool)) {
                var _m = (_data.length : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L999"
                {
                    var _maxPayload = (_c._maxPayloadSizeForWrite(_typ) : go.GoInt);
                    if ((_m > _maxPayload : Bool)) {
                        _m = _maxPayload;
                    };
                };
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__sliceforappend._sliceForAppend((_outBuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), (5 : go.GoInt));
                    _outBuf = @:tmpset0 __tmp__._1;
                };
                _outBuf[(0 : go.GoInt)] = (_typ : go.GoUInt8);
                var _vers = ((@:checkr _c ?? throw "null pointer dereference")._vers : go.GoUInt16);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1006"
                if (_vers == ((0 : go.GoUInt16))) {
                    _vers = (769 : go.GoUInt16);
                } else if (_vers == ((772 : go.GoUInt16))) {
                    _vers = (771 : go.GoUInt16);
                };
                _outBuf[(1 : go.GoInt)] = ((_vers >> (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt8);
                _outBuf[(2 : go.GoInt)] = (_vers : go.GoUInt8);
                _outBuf[(3 : go.GoInt)] = ((_m >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
                _outBuf[(4 : go.GoInt)] = (_m : go.GoUInt8);
                var _err:go.Error = (null : go.Error);
                {
                    var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._out._encrypt(_outBuf, (_data.__slice__(0, _m) : go.Slice<go.GoUInt8>), (@:checkr _c ?? throw "null pointer dereference")._config._rand());
                    _outBuf = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1022"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1023"
                    {
                        final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1025"
                {
                    var __tmp__ = _c._write(_outBuf), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1026"
                        {
                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                };
                _n = (_n + (_m) : go.GoInt);
                _data = (_data.__slice__(_m) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1032"
            if (((_typ == (20 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) && ((@:checkr _c ?? throw "null pointer dereference")._vers != (772 : go.GoUInt16)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1033"
                {
                    var _err = ((@:checkr _c ?? throw "null pointer dereference")._out._changeCipherSpec() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1034"
                        {
                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _c._sendAlertLocked((go.Go.typeAssert(({
                                final __t__ = _err;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) : go._internal.crypto.tls.Tls_t_alert.T_alert)) };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L1038"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _flush( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L950"
        if (((@:checkr _c ?? throw "null pointer dereference")._sendBuf.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L951"
            return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
        };
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn.write((@:checkr _c ?? throw "null pointer dereference")._sendBuf), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        (@:checkr _c ?? throw "null pointer dereference")._bytesSent = ((@:checkr _c ?? throw "null pointer dereference")._bytesSent + ((_n : go.GoInt64)) : go.GoInt64);
        (@:checkr _c ?? throw "null pointer dereference")._sendBuf = (null : go.Slice<go.GoUInt8>);
        (@:checkr _c ?? throw "null pointer dereference")._buffering = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L958"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _write( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L939"
        if ((@:checkr _c ?? throw "null pointer dereference")._buffering) {
            (@:checkr _c ?? throw "null pointer dereference")._sendBuf = ((@:checkr _c ?? throw "null pointer dereference")._sendBuf.__append__(...(_data : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L941"
            return { _0 : (_data.length), _1 : (null : go.Error) };
        };
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn.write(_data), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        (@:checkr _c ?? throw "null pointer dereference")._bytesSent = ((@:checkr _c ?? throw "null pointer dereference")._bytesSent + ((_n : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L946"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _maxPayloadSizeForWrite( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _typ:go._internal.crypto.tls.Tls_t_recordtype.T_recordType):go.GoInt {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L892"
        if (((@:checkr (@:checkr _c ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").dynamicRecordSizingDisabled || (_typ != (23 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L893"
            return (16384 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L896"
        if (((@:checkr _c ?? throw "null pointer dereference")._bytesSent >= (131072i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L897"
            return (16384 : go.GoInt);
        };
        var _payloadBytes = ((1203 : go.GoInt) - (@:checkr _c ?? throw "null pointer dereference")._out._explicitNonceLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L902"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._out._cipher;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L903"
            {
                final __type__ = (@:checkr _c ?? throw "null pointer dereference")._out._cipher;
                if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_streamdotstream.__type__godot_internaldotcryptodotcipherdotCipher_streamdotStream)) {
                    var _ciph:go._internal.crypto.cipher.Cipher_stream.Stream = __type__ == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__.__underlying__() == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__ == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__.__underlying__().value;
                    _payloadBytes = (_payloadBytes - ((@:checkr _c ?? throw "null pointer dereference")._out._mac.size()) : go.GoInt);
                } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_aeaddotaead.__type__godot_internaldotcryptodotcipherdotCipher_aeaddotAEAD)) {
                    var _ciph:go._internal.crypto.cipher.Cipher_aead.AEAD = __type__ == null ? (null : go._internal.crypto.cipher.Cipher_aead.AEAD) : __type__.__underlying__() == null ? (null : go._internal.crypto.cipher.Cipher_aead.AEAD) : __type__ == null ? (null : go._internal.crypto.cipher.Cipher_aead.AEAD) : __type__.__underlying__().value;
                    _payloadBytes = (_payloadBytes - (_ciph.overhead()) : go.GoInt);
                } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cbcmodedott_cbcmode.__type__godot_internaldotcryptodottlsdotTls_t_cbcmodedotT_cbcMode)) {
                    var _ciph:go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode = __type__ == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__.__underlying__() == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__ == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__.__underlying__().value;
                    var _blockSize = (_ciph.blockSize() : go.GoInt);
                    _payloadBytes = (((_payloadBytes & (-1 ^ (_blockSize - (1 : go.GoInt) : go.GoInt)) : go.GoInt)) - (1 : go.GoInt) : go.GoInt);
                    _payloadBytes = (_payloadBytes - ((@:checkr _c ?? throw "null pointer dereference")._out._mac.size()) : go.GoInt);
                } else {
                    var _ciph:go.AnyInterface = __type__?.__underlying__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L917"
                    throw new go.AnyInterface(("unknown cipher type" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L920"
        if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L921"
            _payloadBytes--;
        };
        var _pkt = ((@:checkr _c ?? throw "null pointer dereference")._packetsSent : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L926"
        (@:checkr _c ?? throw "null pointer dereference")._packetsSent++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L927"
        if ((_pkt > (1000i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L928"
            return (16384 : go.GoInt);
        };
        var _n = (_payloadBytes * ((_pkt + (1i64 : go.GoInt64) : go.GoInt64) : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L932"
        if ((_n > (16384 : go.GoInt) : Bool)) {
            _n = (16384 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L935"
        return _n;
    }
    @:keep
    @:tdfield
    static public function _sendAlert( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _err:go._internal.crypto.tls.Tls_t_alert.T_alert):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L856"
            (@:checkr _c ?? throw "null pointer dereference")._out.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._out.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L858"
            {
                final __ret__:go.Error = _c._sendAlertLocked(_err);
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Error);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _sendAlertLocked( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _err:go._internal.crypto.tls.Tls_t_alert.T_alert):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L833"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L834"
            return (@:checkr _c ?? throw "null pointer dereference")._out._setErrorLocked(go.Go.asInterface((go.Go.setRef(({ op : ("local error" : go.GoString), err : go.Go.asInterface(_err, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L837"
        {
            final __value__ = _err;
            if (__value__ == ((100 : go._internal.crypto.tls.Tls_t_alert.T_alert)) || __value__ == ((0 : go._internal.crypto.tls.Tls_t_alert.T_alert))) {
                (@:checkr _c ?? throw "null pointer dereference")._tmp[(0 : go.GoInt)] = (1 : go.GoUInt8);
            } else {
                (@:checkr _c ?? throw "null pointer dereference")._tmp[(0 : go.GoInt)] = (2 : go.GoUInt8);
            };
        };
        (@:checkr _c ?? throw "null pointer dereference")._tmp[(1 : go.GoInt)] = (_err : go.GoUInt8);
        var __tmp__ = _c._writeRecordLocked((21 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), ((@:checkr _c ?? throw "null pointer dereference")._tmp.__slice__((0 : go.GoInt), (2 : go.GoInt)) : go.Slice<go.GoUInt8>)), __3:go.GoInt = __tmp__._0, _writeErr:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L846"
        if (_err == ((0 : go._internal.crypto.tls.Tls_t_alert.T_alert))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L848"
            return _writeErr;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L851"
        return (@:checkr _c ?? throw "null pointer dereference")._out._setErrorLocked(go.Go.asInterface((go.Go.setRef(({ op : ("local error" : go.GoString), err : go.Go.asInterface(_err, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })));
    }
    @:keep
    @:tdfield
    static public function _readFromUntil( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _r:go._internal.io.Io_reader.Reader, _n:go.GoInt):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L819"
        if (((@:checkr _c ?? throw "null pointer dereference")._rawInput.len() >= _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L820"
            return (null : go.Error);
        };
        var _needs = (_n - (@:checkr _c ?? throw "null pointer dereference")._rawInput.len() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L826"
        (@:checkr _c ?? throw "null pointer dereference")._rawInput.grow((_needs + (512 : go.GoInt) : go.GoInt));
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._rawInput.readFrom(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.tls.Tls_t_atleastreader.T_atLeastReader(_r, (_needs : go.GoInt64)) : go._internal.crypto.tls.Tls_t_atleastreader.T_atLeastReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_atleastreaderdott_atleastreader.__type__godot_internaldotcryptodottlsdotTls_t_atleastreaderdotT_atLeastReader })) : go.Ref<go._internal.crypto.tls.Tls_t_atleastreader.T_atLeastReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_atleastreaderdott_atleastreader.__type__godot_internaldotcryptodottlsdotTls_t_atleastreaderdotT_atLeastReader }))), __3:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L828"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _retryReadRecord( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _expectChangeCipherSpec:Bool):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L785"
        (@:checkr _c ?? throw "null pointer dereference")._retryCount++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L786"
        if (((@:checkr _c ?? throw "null pointer dereference")._retryCount > (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L787"
            _c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L788"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go._internal.errors.Errors_new_.new_(("tls: too many ignored records" : go.GoString)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L790"
        return _c._readRecordOrCCS(_expectChangeCipherSpec);
    }
    @:keep
    @:tdfield
    static public function _readRecordOrCCS( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _expectChangeCipherSpec:Bool):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L609"
        if ((@:checkr _c ?? throw "null pointer dereference")._in._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L610"
            return (@:checkr _c ?? throw "null pointer dereference")._in._err;
        };
        var _handshakeComplete = ((@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.load() : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L615"
        if ((@:checkr _c ?? throw "null pointer dereference")._input.len() != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L616"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go._internal.errors.Errors_new_.new_(("tls: internal error: attempted to read record with pending application data" : go.GoString)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L618"
        (@:checkr _c ?? throw "null pointer dereference")._input.reset((null : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L620"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L621"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go._internal.errors.Errors_new_.new_(("tls: internal error: attempted to read record with QUIC transport" : go.GoString)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L625"
        {
            var _err = (_c._readFromUntil((@:checkr _c ?? throw "null pointer dereference")._conn, (5 : go.GoInt)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L629"
                if (((({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == ({
                    final __t__ = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) && ((@:checkr _c ?? throw "null pointer dereference")._rawInput.len() == (0 : go.GoInt)) : Bool)) {
                    _err = go._internal.io.Io_eof.eOF;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L632"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_errordoterror.__type__godot_internaldotnetdotNet_errordotError) : go._internal.net.Net_error.Error), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go._internal.net.Net_error.Error), _1 : false };
                    }, _e = __tmp__._0, _ok = __tmp__._1;
                    if ((!_ok || !_e.temporary() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L633"
                        (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_err);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L635"
                return _err;
            };
        };
        var _hdr = ((@:checkr _c ?? throw "null pointer dereference")._rawInput.bytes().__slice__(0, (5 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _typ = (_hdr[(0 : go.GoInt)] : go._internal.crypto.tls.Tls_t_recordtype.T_recordType);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L644"
        if ((!_handshakeComplete && (_typ == (128 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L645"
            _c._sendAlert((70 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L646"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go.Go.asInterface(_c._newRecordHeaderError((null : go._internal.net.Net_conn.Conn), ("unsupported SSLv2 handshake received" : go.GoString)), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_recordheadererrordotrecordheadererror.__type__godot_internaldotcryptodottlsdotTls_recordheadererrordotRecordHeaderError));
        };
        var _vers = (((_hdr[(1 : go.GoInt)] : go.GoUInt16) << (8i64 : go.GoUInt64) : go.GoUInt16) | (_hdr[(2 : go.GoInt)] : go.GoUInt16) : go.GoUInt16);
        var _expectedVers = ((@:checkr _c ?? throw "null pointer dereference")._vers : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L651"
        if (_expectedVers == ((772 : go.GoUInt16))) {
            _expectedVers = (771 : go.GoUInt16);
        };
        var _n = (((_hdr[(3 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) | (_hdr[(4 : go.GoInt)] : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L657"
        if (((@:checkr _c ?? throw "null pointer dereference")._haveVers && (_vers != _expectedVers) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L658"
            _c._sendAlert((70 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            var _msg = (go._internal.fmt.Fmt_sprintf.sprintf(("received record with version %x when expecting version %x" : go.GoString), new go.AnyInterface(_vers, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint16_kind))), new go.AnyInterface(_expectedVers, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint16_kind))))?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L660"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go.Go.asInterface(_c._newRecordHeaderError((null : go._internal.net.Net_conn.Conn), _msg?.__copy__()), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_recordheadererrordotrecordheadererror.__type__godot_internaldotcryptodottlsdotTls_recordheadererrordotRecordHeaderError));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L662"
        if (!(@:checkr _c ?? throw "null pointer dereference")._haveVers) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L667"
            if (((((_typ != (21 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) && (_typ != (22 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) : Bool)) || (_vers >= (4096 : go.GoUInt16) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L668"
                return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go.Go.asInterface(_c._newRecordHeaderError((@:checkr _c ?? throw "null pointer dereference")._conn, ("first record does not look like a TLS handshake" : go.GoString)), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_recordheadererrordotrecordheadererror.__type__godot_internaldotcryptodottlsdotTls_recordheadererrordotRecordHeaderError));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L671"
        if ((((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16)) && (_n > (16640 : go.GoInt) : Bool) : Bool) || (_n > (18432 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L672"
            _c._sendAlert((22 : go._internal.crypto.tls.Tls_t_alert.T_alert));
            var _msg = (go._internal.fmt.Fmt_sprintf.sprintf(("oversized record received with length %d" : go.GoString), new go.AnyInterface(_n, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L674"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go.Go.asInterface(_c._newRecordHeaderError((null : go._internal.net.Net_conn.Conn), _msg?.__copy__()), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_recordheadererrordotrecordheadererror.__type__godot_internaldotcryptodottlsdotTls_recordheadererrordotRecordHeaderError));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L676"
        {
            var _err = (_c._readFromUntil((@:checkr _c ?? throw "null pointer dereference")._conn, ((5 : go.GoInt) + _n : go.GoInt)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L677"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_errordoterror.__type__godot_internaldotnetdotNet_errordotError) : go._internal.net.Net_error.Error), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go._internal.net.Net_error.Error), _1 : false };
                    }, _e = __tmp__._0, _ok = __tmp__._1;
                    if ((!_ok || !_e.temporary() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L678"
                        (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_err);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L680"
                return _err;
            };
        };
        var _record = (@:checkr _c ?? throw "null pointer dereference")._rawInput.next(((5 : go.GoInt) + _n : go.GoInt));
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._in._decrypt(_record), _data:go.Slice<go.GoUInt8> = __tmp__._0, _typ:go._internal.crypto.tls.Tls_t_recordtype.T_recordType = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L686"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L687"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((go.Go.typeAssert(({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) : go._internal.crypto.tls.Tls_t_alert.T_alert)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L689"
        if (((_data.length) > (16384 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L690"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((22 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L694"
        if ((({
            final value = (@:checkr _c ?? throw "null pointer dereference")._in._cipher;
            (value == null || (value : Dynamic).__nil__);
        }) && (_typ == (23 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L695"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L698"
        if (((_typ != ((21 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) && _typ != ((20 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) : Bool) && ((_data.length) > (0 : go.GoInt) : Bool) : Bool)) {
            (@:checkr _c ?? throw "null pointer dereference")._retryCount = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L704"
        if ((((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16)) && _typ != ((22 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) : Bool) && ((@:checkr _c ?? throw "null pointer dereference")._hand.len() > (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L705"
            return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L708"
        {
            final __value__ = _typ;
            if (__value__ == ((21 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L713"
                if (({
                    final value = (@:checkr _c ?? throw "null pointer dereference")._quic;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L714"
                    return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L716"
                if ((_data.length) != ((2 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L717"
                    return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L719"
                if ((_data[(1 : go.GoInt)] : go._internal.crypto.tls.Tls_t_alert.T_alert) == ((0 : go._internal.crypto.tls.Tls_t_alert.T_alert))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L720"
                    return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go._internal.io.Io_eof.eOF);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L722"
                if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L723"
                    return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go.Go.asInterface((go.Go.setRef(({ op : ("remote error" : go.GoString), err : go.Go.asInterface((_data[(1 : go.GoInt)] : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L725"
                {
                    final __value__ = _data[(0 : go.GoInt)];
                    if (__value__ == ((1 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L728"
                        return _c._retryReadRecord(_expectChangeCipherSpec);
                    } else if (__value__ == ((2 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L730"
                        return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go.Go.asInterface((go.Go.setRef(({ op : ("remote error" : go.GoString), err : go.Go.asInterface((_data[(1 : go.GoInt)] : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })));
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L732"
                        return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
                    };
                };
            } else if (__value__ == ((20 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L736"
                if (((_data.length != (1 : go.GoInt)) || (_data[(0 : go.GoInt)] != (1 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L737"
                    return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((50 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L740"
                if (((@:checkr _c ?? throw "null pointer dereference")._hand.len() > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L741"
                    return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L748"
                if ((@:checkr _c ?? throw "null pointer dereference")._vers == ((772 : go.GoUInt16))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L749"
                    return _c._retryReadRecord(_expectChangeCipherSpec);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L751"
                if (!_expectChangeCipherSpec) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L752"
                    return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L754"
                {
                    var _err = ((@:checkr _c ?? throw "null pointer dereference")._in._changeCipherSpec() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L755"
                        return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((go.Go.typeAssert(({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) : go._internal.crypto.tls.Tls_t_alert.T_alert)));
                    };
                };
            } else if (__value__ == ((23 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L759"
                if ((!_handshakeComplete || _expectChangeCipherSpec : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L760"
                    return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L764"
                if ((_data.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L765"
                    return _c._retryReadRecord(_expectChangeCipherSpec);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L770"
                (@:checkr _c ?? throw "null pointer dereference")._input.reset(_data);
            } else if (__value__ == ((22 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L773"
                if (((_data.length == (0 : go.GoInt)) || _expectChangeCipherSpec : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L774"
                    return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L776"
                (@:checkr _c ?? throw "null pointer dereference")._hand.write(_data);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L710"
                return (@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(_c._sendAlert((10 : go._internal.crypto.tls.Tls_t_alert.T_alert)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L779"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readChangeCipherSpec( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L591"
        return _c._readRecordOrCCS(true);
    }
    @:keep
    @:tdfield
    static public function _readRecord( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L587"
        return _c._readRecordOrCCS(false);
    }
    @:keep
    @:tdfield
    static public function _newRecordHeaderError( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _conn:go._internal.net.Net_conn.Conn, _msg:go.GoString):go._internal.crypto.tls.Tls_recordheadererror.RecordHeaderError {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        var _err = ({} : go._internal.crypto.tls.Tls_recordheadererror.RecordHeaderError);
        _err.msg = _msg?.__copy__();
        _err.conn = _conn;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L582"
        (_err.recordHeader.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__((@:checkr _c ?? throw "null pointer dereference")._rawInput.bytes());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L583"
        return _err = _err?.__copy__();
    }
    @:keep
    @:tdfield
    static public function netConn( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go._internal.net.Net_conn.Conn {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L162"
        return (@:checkr _c ?? throw "null pointer dereference")._conn;
    }
    @:keep
    @:tdfield
    static public function setWriteDeadline( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L155"
        return (@:checkr _c ?? throw "null pointer dereference")._conn.setWriteDeadline(_t?.__copy__());
    }
    @:keep
    @:tdfield
    static public function setReadDeadline( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L148"
        return (@:checkr _c ?? throw "null pointer dereference")._conn.setReadDeadline(_t?.__copy__());
    }
    @:keep
    @:tdfield
    static public function setDeadline( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L142"
        return (@:checkr _c ?? throw "null pointer dereference")._conn.setDeadline(_t?.__copy__());
    }
    @:keep
    @:tdfield
    static public function remoteAddr( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go._internal.net.Net_addr.Addr {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L135"
        return (@:checkr _c ?? throw "null pointer dereference")._conn.remoteAddr();
    }
    @:keep
    @:tdfield
    static public function localAddr( _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go._internal.net.Net_addr.Addr {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L130"
        return (@:checkr _c ?? throw "null pointer dereference")._conn.localAddr();
    }
}
