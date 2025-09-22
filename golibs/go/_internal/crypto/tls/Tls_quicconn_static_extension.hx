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
@:keep @:allow(go._internal.crypto.tls.Tls.QUICConn_asInterface) class QUICConn_static_extension {
    @:keep
    @:tdfield
    static public function setTransportParameters( _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn>, _params:go.Slice<go.GoUInt8>):Void {
        @:recv var _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L288"
        if (_params == null) {
            _params = (new go.Slice<go.GoUInt8>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        (@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._transportParams = _params;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L292"
        if ((@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._started) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L293"
            (@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._signalc.__get__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L294"
            (@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._blockedc.__get__();
        };
    }
    @:keep
    @:tdfield
    static public function connectionState( _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn>):go._internal.crypto.tls.Tls_connectionstate.ConnectionState {
        @:recv var _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L280"
        return (@:checkr _q ?? throw "null pointer dereference")._conn.connectionState()?.__copy__();
    }
    @:keep
    @:tdfield
    static public function sendSessionTicket( _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn>, _opts:go._internal.crypto.tls.Tls_quicsessionticketoptions.QUICSessionTicketOptions):go.Error {
        @:recv var _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn> = _q;
        var _c = (@:checkr _q ?? throw "null pointer dereference")._conn;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L265"
        if (!(@:checkr _c ?? throw "null pointer dereference")._isHandshakeComplete.load()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L266"
            return go._internal.crypto.tls.Tls__quicerror._quicError(go._internal.errors.Errors_new_.new_(("tls: SendSessionTicket called before handshake completed" : go.GoString)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L268"
        if ((@:checkr _c ?? throw "null pointer dereference")._isClient) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L269"
            return go._internal.crypto.tls.Tls__quicerror._quicError(go._internal.errors.Errors_new_.new_(("tls: SendSessionTicket called on the client" : go.GoString)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L271"
        if ((@:checkr _q ?? throw "null pointer dereference")._sessionTicketSent) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L272"
            return go._internal.crypto.tls.Tls__quicerror._quicError(go._internal.errors.Errors_new_.new_(("tls: SendSessionTicket called multiple times" : go.GoString)));
        };
        (@:checkr _q ?? throw "null pointer dereference")._sessionTicketSent = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L275"
        return go._internal.crypto.tls.Tls__quicerror._quicError(_c._sendSessionTicket(_opts.earlyData));
    }
    @:keep
    @:tdfield
    static public function handleData( _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn>, _level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, _data:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn> = _q;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _c = (@:checkr _q ?? throw "null pointer dereference")._conn;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L220"
            if ((@:checkr _c ?? throw "null pointer dereference")._in._level != (_level)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L221"
                return go._internal.crypto.tls.Tls__quicerror._quicError((@:checkr _c ?? throw "null pointer dereference")._in._setErrorLocked(go._internal.errors.Errors_new_.new_(("tls: handshake data received at wrong level" : go.GoString))));
            };
            (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._readbuf = _data;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L224"
            (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._signalc.__get__();
            var __tmp__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._blockedc.__smartGet__(), __3 = __tmp__._0, _ok = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L226"
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L228"
                return (null : go.Error);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L231"
            (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._handshakeMutex.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L233"
            (@:checkr _c ?? throw "null pointer dereference")._hand.write((@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._readbuf);
            (@:checkr (@:checkr _c ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._readbuf = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L235"
            while ((((@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._hand.len() >= (4 : go.GoInt) : Bool) && ((@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._handshakeErr == null) : Bool)) {
                var _b = (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._hand.bytes();
                var _n = ((((_b[(1 : go.GoInt)] : go.GoInt) << (16i64 : go.GoUInt64) : go.GoInt) | ((_b[(2 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) : go.GoInt) | (_b[(3 : go.GoInt)] : go.GoInt) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L238"
                if ((_n > (65536 : go.GoInt) : Bool)) {
                    (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._handshakeErr = go._internal.fmt.Fmt_errorf.errorf(("tls: handshake message of length %d bytes exceeds maximum of %d bytes" : go.GoString), new go.AnyInterface(_n, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface((65536 : go.GoInt), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L240"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L242"
                if (((_b.length) < ((4 : go.GoInt) + _n : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L243"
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L245"
                {
                    var _err = ((@:checkr _q ?? throw "null pointer dereference")._conn._handlePostHandshakeMessage() : go.Error);
                    if (_err != null) {
                        (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._handshakeErr = _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L249"
            if ((@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._handshakeErr != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L250"
                {
                    final __ret__:go.Error = go._internal.crypto.tls.Tls__quicerror._quicError((@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._handshakeErr);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L252"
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
    static public function close( _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn>):go.Error {
        @:recv var _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L206"
        if ((@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._cancel == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L207"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L209"
        (@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._cancel();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L210"
        for (_ in (@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._blockedc) {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L213"
        return (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._handshakeErr;
    }
    @:keep
    @:tdfield
    static public function nextEvent( _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn>):go._internal.crypto.tls.Tls_quicevent.QUICEvent {
        @:recv var _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn> = _q;
        var _qs = (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L188"
        {
            var _last = ((@:checkr _qs ?? throw "null pointer dereference")._nextEvent - (1 : go.GoInt) : go.GoInt);
            if (((_last >= (0 : go.GoInt) : Bool) && (((@:checkr _qs ?? throw "null pointer dereference")._events[(_last : go.GoInt)].data.length) > (0 : go.GoInt) : Bool) : Bool)) {
                (@:checkr _qs ?? throw "null pointer dereference")._events[(_last : go.GoInt)].data[(0 : go.GoInt)] = (0 : go.GoUInt8);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L193"
        if (((@:checkr _qs ?? throw "null pointer dereference")._nextEvent >= ((@:checkr _qs ?? throw "null pointer dereference")._events.length) : Bool)) {
            (@:checkr _qs ?? throw "null pointer dereference")._events = ((@:checkr _qs ?? throw "null pointer dereference")._events.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
            (@:checkr _qs ?? throw "null pointer dereference")._nextEvent = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L196"
            return ({ kind : (0 : go._internal.crypto.tls.Tls_quiceventkind.QUICEventKind) } : go._internal.crypto.tls.Tls_quicevent.QUICEvent);
        };
        var _e = ((@:checkr _qs ?? throw "null pointer dereference")._events[((@:checkr _qs ?? throw "null pointer dereference")._nextEvent : go.GoInt)] : go._internal.crypto.tls.Tls_quicevent.QUICEvent);
        (@:checkr _qs ?? throw "null pointer dereference")._events[((@:checkr _qs ?? throw "null pointer dereference")._nextEvent : go.GoInt)] = (new go._internal.crypto.tls.Tls_quicevent.QUICEvent() : go._internal.crypto.tls.Tls_quicevent.QUICEvent);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L200"
        (@:checkr _qs ?? throw "null pointer dereference")._nextEvent++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L201"
        return _e?.__copy__();
    }
    @:keep
    @:tdfield
    static public function start( _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn>, _ctx:go._internal.context.Context_context.Context):go.Error {
        @:recv var _q:go.Ref<go._internal.crypto.tls.Tls_quicconn.QUICConn> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L170"
        if ((@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._started) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L171"
            return go._internal.crypto.tls.Tls__quicerror._quicError(go._internal.errors.Errors_new_.new_(("tls: Start called more than once" : go.GoString)));
        };
        (@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._started = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L174"
        if (((@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._config ?? throw "null pointer dereference").minVersion < (772 : go.GoUInt16) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L175"
            return go._internal.crypto.tls.Tls__quicerror._quicError(go._internal.errors.Errors_new_.new_(("tls: Config MinVersion must be at least TLS 1.13" : go.GoString)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L177"
        {
            final __tmp__0 = _ctx;
            go.Go.routine(() -> (@:checkr _q ?? throw "null pointer dereference")._conn.handshakeContext(__tmp__0));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L178"
        {
            var __tmp__ = (@:checkr (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._quic ?? throw "null pointer dereference")._blockedc.__smartGet__(), __3 = __tmp__._0, _ok = __tmp__._1;
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L179"
                return (@:checkr (@:checkr _q ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._handshakeErr;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/quic.go#L181"
        return (null : go.Error);
    }
}
