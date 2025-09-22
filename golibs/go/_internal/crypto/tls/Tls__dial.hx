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
function _dial(_ctx:go._internal.context.Context_context.Context, _netDialer:go.Ref<go._internal.net.Net_dialer.Dialer>, _network:go.GoString, _addr:go.GoString, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>; var _1 : go.Error; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L121"
            if ((@:checkr _netDialer ?? throw "null pointer dereference").timeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
                var _cancel:go._internal.context.Context_cancelfunc.CancelFunc = (null : go._internal.context.Context_cancelfunc.CancelFunc);
                {
                    var __tmp__ = go._internal.context.Context_withtimeout.withTimeout(_ctx, (@:checkr _netDialer ?? throw "null pointer dereference").timeout);
                    _ctx = @:tmpset0 __tmp__._0;
                    _cancel = @:tmpset0 __tmp__._1;
                };
                {
                    final __f__ = _cancel;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L127"
            if (!(@:checkr _netDialer ?? throw "null pointer dereference").deadline.isZero()) {
                var _cancel:go._internal.context.Context_cancelfunc.CancelFunc = (null : go._internal.context.Context_cancelfunc.CancelFunc);
                {
                    var __tmp__ = go._internal.context.Context_withdeadline.withDeadline(_ctx, (@:checkr _netDialer ?? throw "null pointer dereference").deadline?.__copy__());
                    _ctx = @:tmpset0 __tmp__._0;
                    _cancel = @:tmpset0 __tmp__._1;
                };
                {
                    final __f__ = _cancel;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
            };
            var __tmp__ = _netDialer.dialContext(_ctx, _network?.__copy__(), _addr?.__copy__()), _rawConn:go._internal.net.Net_conn.Conn = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L134"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L135"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _colonPos = (go._internal.strings.Strings_lastindex.lastIndex(_addr?.__copy__(), (":" : go.GoString)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L139"
            if (_colonPos == ((-1 : go.GoInt))) {
                _colonPos = (_addr.length);
            };
            var _hostname = ((_addr.__slice__(0, _colonPos) : go.GoString)?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L144"
            if (({
                final value = _config;
                (value == null || (value : Dynamic).__nil__);
            })) {
                _config = go._internal.crypto.tls.Tls__defaultconfig._defaultConfig();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L149"
            if ((@:checkr _config ?? throw "null pointer dereference").serverName == ((go.Go.str() : go.GoString))) {
                var _c = _config.clone();
                (@:checkr _c ?? throw "null pointer dereference").serverName = _hostname?.__copy__();
                _config = _c;
            };
            var _conn = go._internal.crypto.tls.Tls_client.client(_rawConn, _config);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L157"
            {
                var _err = (_conn.handshakeContext(_ctx) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L158"
                    _rawConn.close();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L159"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L161"
            {
                final __ret__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>; var _1 : go.Error; } = { _0 : _conn, _1 : (null : go.Error) };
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
                return { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>), _1 : (null : go.Error) };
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
                return { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>), _1 : (null : go.Error) };
            };
        };
    }
