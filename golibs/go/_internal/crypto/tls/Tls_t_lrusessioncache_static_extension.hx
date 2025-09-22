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
@:keep @:allow(go._internal.crypto.tls.Tls.T_lruSessionCache_asInterface) class T_lruSessionCache_static_extension {
    @:keep
    @:tdfield
    static public function get( _c:go.Ref<go._internal.crypto.tls.Tls_t_lrusessioncache.T_lruSessionCache>, _sessionKey:go.GoString):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>; var _1 : Bool; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_lrusessioncache.T_lruSessionCache> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1505"
            _c.lock();
            {
                final __f__ = _c.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1508"
            {
                var __tmp__ = ((@:checkr _c ?? throw "null pointer dereference")._m != null && (@:checkr _c ?? throw "null pointer dereference")._m.__exists__(_sessionKey?.__copy__()) ? { _0 : (@:checkr _c ?? throw "null pointer dereference")._m[_sessionKey?.__copy__()], _1 : true } : { _0 : (null : go.Ref<go._internal.container.list.List_element.Element>), _1 : false }), _elem:go.Ref<go._internal.container.list.List_element.Element> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1509"
                    (@:checkr _c ?? throw "null pointer dereference")._q.moveToFront(_elem);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1510"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>; var _1 : Bool; } = { _0 : (@:checkr (go.Go.typeAssert((@:checkr _elem ?? throw "null pointer dereference").value, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_lrusessioncacheentrydott_lrusessioncacheentry.__type__godot_internaldotcryptodottlsdotTls_t_lrusessioncacheentrydotT_lruSessionCacheEntry })) : go.Ref<go._internal.crypto.tls.Tls_t_lrusessioncacheentry.T_lruSessionCacheEntry>) ?? throw "null pointer dereference")._state, _1 : true };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1512"
            {
                final __ret__:{ var _0 : go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>; var _1 : Bool; } = { _0 : null, _1 : false };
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
                return { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>), _1 : false };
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
                return { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>), _1 : false };
            };
        };
    }
    @:keep
    @:tdfield
    static public function put( _c:go.Ref<go._internal.crypto.tls.Tls_t_lrusessioncache.T_lruSessionCache>, _sessionKey:go.GoString, _cs:go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_lrusessioncache.T_lruSessionCache> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1472"
            _c.lock();
            {
                final __f__ = _c.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1475"
            {
                var __tmp__ = ((@:checkr _c ?? throw "null pointer dereference")._m != null && (@:checkr _c ?? throw "null pointer dereference")._m.__exists__(_sessionKey?.__copy__()) ? { _0 : (@:checkr _c ?? throw "null pointer dereference")._m[_sessionKey?.__copy__()], _1 : true } : { _0 : (null : go.Ref<go._internal.container.list.List_element.Element>), _1 : false }), _elem:go.Ref<go._internal.container.list.List_element.Element> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1476"
                    if (({
                        final value = _cs;
                        (value == null || (value : Dynamic).__nil__);
                    })) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1477"
                        (@:checkr _c ?? throw "null pointer dereference")._q.remove(_elem);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1478"
                        if ((@:checkr _c ?? throw "null pointer dereference")._m != null) (@:checkr _c ?? throw "null pointer dereference")._m.__remove__(_sessionKey);
                    } else {
                        var _entry = (go.Go.typeAssert((@:checkr _elem ?? throw "null pointer dereference").value, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_lrusessioncacheentrydott_lrusessioncacheentry.__type__godot_internaldotcryptodottlsdotTls_t_lrusessioncacheentrydotT_lruSessionCacheEntry })) : go.Ref<go._internal.crypto.tls.Tls_t_lrusessioncacheentry.T_lruSessionCacheEntry>);
                        (@:checkr _entry ?? throw "null pointer dereference")._state = _cs;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1482"
                        (@:checkr _c ?? throw "null pointer dereference")._q.moveToFront(_elem);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1484"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1487"
            if (((@:checkr _c ?? throw "null pointer dereference")._q.len() < (@:checkr _c ?? throw "null pointer dereference")._capacity : Bool)) {
                var _entry = (go.Go.setRef((new go._internal.crypto.tls.Tls_t_lrusessioncacheentry.T_lruSessionCacheEntry(_sessionKey?.__copy__(), _cs) : go._internal.crypto.tls.Tls_t_lrusessioncacheentry.T_lruSessionCacheEntry), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_lrusessioncacheentrydott_lrusessioncacheentry.__type__godot_internaldotcryptodottlsdotTls_t_lrusessioncacheentrydotT_lruSessionCacheEntry })) : go.Ref<go._internal.crypto.tls.Tls_t_lrusessioncacheentry.T_lruSessionCacheEntry>);
                (@:checkr _c ?? throw "null pointer dereference")._m[_sessionKey] = (@:checkr _c ?? throw "null pointer dereference")._q.pushFront(new go.AnyInterface(go.Go.asInterface(_entry, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_lrusessioncacheentrydott_lrusessioncacheentry.__type__godot_internaldotcryptodottlsdotTls_t_lrusessioncacheentrydotT_lruSessionCacheEntry), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_lrusessioncacheentrydott_lrusessioncacheentry.__type__godot_internaldotcryptodottlsdotTls_t_lrusessioncacheentrydotT_lruSessionCacheEntry }))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1490"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            var _elem = (@:checkr _c ?? throw "null pointer dereference")._q.back();
            var _entry = (go.Go.typeAssert((@:checkr _elem ?? throw "null pointer dereference").value, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_lrusessioncacheentrydott_lrusessioncacheentry.__type__godot_internaldotcryptodottlsdotTls_t_lrusessioncacheentrydotT_lruSessionCacheEntry })) : go.Ref<go._internal.crypto.tls.Tls_t_lrusessioncacheentry.T_lruSessionCacheEntry>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1495"
            if ((@:checkr _c ?? throw "null pointer dereference")._m != null) (@:checkr _c ?? throw "null pointer dereference")._m.__remove__((@:checkr _entry ?? throw "null pointer dereference")._sessionKey);
            (@:checkr _entry ?? throw "null pointer dereference")._sessionKey = _sessionKey?.__copy__();
            (@:checkr _entry ?? throw "null pointer dereference")._state = _cs;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1498"
            (@:checkr _c ?? throw "null pointer dereference")._q.moveToFront(_elem);
            (@:checkr _c ?? throw "null pointer dereference")._m[_sessionKey] = _elem;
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
                return;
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
                return;
            };
        };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _unlockSlow( __self__:go._internal.crypto.tls.Tls_t_lrusessioncache.T_lruSessionCache, _0:go.GoInt32):Void return @:_5 __self__._unlockSlow(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _lockSlow( __self__:go._internal.crypto.tls.Tls_t_lrusessioncache.T_lruSessionCache):Void return @:_5 __self__._lockSlow();
    @:embedded
    @:embeddededffieldsffun
    public static function unlock( __self__:go._internal.crypto.tls.Tls_t_lrusessioncache.T_lruSessionCache):Void return @:_5 __self__.unlock();
    @:embedded
    @:embeddededffieldsffun
    public static function tryLock( __self__:go._internal.crypto.tls.Tls_t_lrusessioncache.T_lruSessionCache):Bool return @:_5 __self__.tryLock();
    @:embedded
    @:embeddededffieldsffun
    public static function lock( __self__:go._internal.crypto.tls.Tls_t_lrusessioncache.T_lruSessionCache):Void return @:_5 __self__.lock();
}
