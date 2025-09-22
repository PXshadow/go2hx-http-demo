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
class T_certCache_asInterface {
    @:keep
    public dynamic function _newCert(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>; var _1 : go.Error; } return @:_0 __self__.value._newCert(_der);
    @:keep
    public dynamic function _evict(_e:go.Ref<go._internal.crypto.tls.Tls_t_cacheentry.T_cacheEntry>):Void @:_0 __self__.value._evict(_e);
    @:keep
    public dynamic function _active(_e:go.Ref<go._internal.crypto.tls.Tls_t_cacheentry.T_cacheEntry>):go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert> return @:_0 __self__.value._active(_e);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _missLocked():Void @:_0 __self__.value._missLocked();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _loadReadOnly():go._internal.sync.Sync_t_readonly.T_readOnly return @:_0 __self__.value._loadReadOnly();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _dirtyLocked():Void @:_0 __self__.value._dirtyLocked();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function swap(_0:go.AnyInterface, _1:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value.swap(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function store(_0:go.AnyInterface, _1:go.AnyInterface):Void @:_0 __self__.value.store(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function range(_0:(go.AnyInterface, go.AnyInterface) -> Bool):Void @:_0 __self__.value.range(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function loadOrStore(_0:go.AnyInterface, _1:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value.loadOrStore(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function loadAndDelete(_0:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value.loadAndDelete(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function load(_0:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value.load(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function delete(_0:go.AnyInterface):Void @:_0 __self__.value.delete(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function compareAndSwap(_0:go.AnyInterface, _1:go.AnyInterface, _2:go.AnyInterface):Bool return @:_0 __self__.value.compareAndSwap(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function compareAndDelete(_0:go.AnyInterface, _1:go.AnyInterface):Bool return @:_0 __self__.value.compareAndDelete(_0, _1);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.tls.Tls_t_certcachepointer.T_certCachePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
