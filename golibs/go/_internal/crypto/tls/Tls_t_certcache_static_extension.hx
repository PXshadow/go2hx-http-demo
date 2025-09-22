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
@:keep @:allow(go._internal.crypto.tls.Tls.T_certCache_asInterface) class T_certCache_static_extension {
    @:keep
    @:tdfield
    static public function _newCert( _cc:go.Ref<go._internal.crypto.tls.Tls_t_certcache.T_certCache>, _der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>; var _1 : go.Error; } {
        @:recv var _cc:go.Ref<go._internal.crypto.tls.Tls_t_certcache.T_certCache> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L81"
        {
            var __tmp__ = _cc.load(new go.AnyInterface((_der : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), _entry:go.AnyInterface = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L82"
                return { _0 : _cc._active((go.Go.typeAssert(_entry, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cacheentrydott_cacheentry.__type__godot_internaldotcryptodottlsdotTls_t_cacheentrydotT_cacheEntry })) : go.Ref<go._internal.crypto.tls.Tls_t_cacheentry.T_cacheEntry>)), _1 : (null : go.Error) };
            };
        };
        var __tmp__ = go._internal.crypto.x509.X509_parsecertificate.parseCertificate(_der), _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L86"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L87"
            return { _0 : null, _1 : _err };
        };
        var _entry = (go.Go.setRef(({ _cert : _cert } : go._internal.crypto.tls.Tls_t_cacheentry.T_cacheEntry), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cacheentrydott_cacheentry.__type__godot_internaldotcryptodottlsdotTls_t_cacheentrydotT_cacheEntry })) : go.Ref<go._internal.crypto.tls.Tls_t_cacheentry.T_cacheEntry>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L91"
        {
            var __tmp__ = _cc.loadOrStore(new go.AnyInterface((_der : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(go.Go.asInterface(_entry, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cacheentrydott_cacheentry.__type__godot_internaldotcryptodottlsdotTls_t_cacheentrydotT_cacheEntry), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cacheentrydott_cacheentry.__type__godot_internaldotcryptodottlsdotTls_t_cacheentrydotT_cacheEntry })))), _entry:go.AnyInterface = __tmp__._0, _loaded:Bool = __tmp__._1;
            if (_loaded) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L92"
                return { _0 : _cc._active((go.Go.typeAssert(_entry, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cacheentrydott_cacheentry.__type__godot_internaldotcryptodottlsdotTls_t_cacheentrydotT_cacheEntry })) : go.Ref<go._internal.crypto.tls.Tls_t_cacheentry.T_cacheEntry>)), _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L94"
        return { _0 : _cc._active(_entry), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _evict( _cc:go.Ref<go._internal.crypto.tls.Tls_t_certcache.T_certCache>, _e:go.Ref<go._internal.crypto.tls.Tls_t_cacheentry.T_cacheEntry>):Void {
        @:recv var _cc:go.Ref<go._internal.crypto.tls.Tls_t_certcache.T_certCache> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L73"
        _cc.delete(new go.AnyInterface(((@:checkr (@:checkr _e ?? throw "null pointer dereference")._cert ?? throw "null pointer dereference").raw : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
    }
    @:keep
    @:tdfield
    static public function _active( _cc:go.Ref<go._internal.crypto.tls.Tls_t_certcache.T_certCache>, _e:go.Ref<go._internal.crypto.tls.Tls_t_cacheentry.T_cacheEntry>):go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert> {
        @:recv var _cc:go.Ref<go._internal.crypto.tls.Tls_t_certcache.T_certCache> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L61"
        (@:checkr _e ?? throw "null pointer dereference")._refs.add((1i64 : go.GoInt64));
        var _a = (go.Go.setRef((new go._internal.crypto.tls.Tls_t_activecert.T_activeCert((@:checkr _e ?? throw "null pointer dereference")._cert) : go._internal.crypto.tls.Tls_t_activecert.T_activeCert), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_activecertdott_activecert.__type__godot_internaldotcryptodottlsdotTls_t_activecertdotT_activeCert })) : go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L63"
        go._internal.runtime.Runtime_setfinalizer.setFinalizer(new go.AnyInterface(go.Go.asInterface(_a, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_activecertdott_activecert.__type__godot_internaldotcryptodottlsdotTls_t_activecertdotT_activeCert), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_activecertdott_activecert.__type__godot_internaldotcryptodottlsdotTls_t_activecertdotT_activeCert }))), new go.AnyInterface(function(__3:go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L64"
            if ((@:checkr _e ?? throw "null pointer dereference")._refs.add((-1i64 : go.GoInt64)) == ((0i64 : go.GoInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L65"
                _cc._evict(_e);
            };
        }, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_activecertdott_activecert.__type__godot_internaldotcryptodottlsdotTls_t_activecertdotT_activeCert })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cache.go#L68"
        return _a;
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _missLocked( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache):Void return @:_5 __self__._missLocked();
    @:embedded
    @:embeddededffieldsffun
    public static function _loadReadOnly( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache):go._internal.sync.Sync_t_readonly.T_readOnly return @:_5 __self__._loadReadOnly();
    @:embedded
    @:embeddededffieldsffun
    public static function _dirtyLocked( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache):Void return @:_5 __self__._dirtyLocked();
    @:embedded
    @:embeddededffieldsffun
    public static function swap( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache, _0:go.AnyInterface, _1:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_5 __self__.swap(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function store( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache, _0:go.AnyInterface, _1:go.AnyInterface):Void return @:_5 __self__.store(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function range( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache, _0:(go.AnyInterface, go.AnyInterface) -> Bool):Void return @:_5 __self__.range(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function loadOrStore( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache, _0:go.AnyInterface, _1:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_5 __self__.loadOrStore(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function loadAndDelete( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache, _0:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_5 __self__.loadAndDelete(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function load( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache, _0:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_5 __self__.load(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function delete( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache, _0:go.AnyInterface):Void return @:_5 __self__.delete(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function compareAndSwap( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache, _0:go.AnyInterface, _1:go.AnyInterface, _2:go.AnyInterface):Bool return @:_5 __self__.compareAndSwap(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function compareAndDelete( __self__:go._internal.crypto.tls.Tls_t_certcache.T_certCache, _0:go.AnyInterface, _1:go.AnyInterface):Bool return @:_5 __self__.compareAndDelete(_0, _1);
}
