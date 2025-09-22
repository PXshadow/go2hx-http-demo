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
class T_cipherSuiteTLS13_asInterface {
    @:keep
    public dynamic function _exportKeyingMaterial(_masterSecret:go.Slice<go.GoUInt8>, _transcript:go._internal.hash.Hash_hash.Hash):(go.GoString, go.Slice<go.GoUInt8>, go.GoInt) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._exportKeyingMaterial(_masterSecret, _transcript);
    @:keep
    public dynamic function _finishedHash(_baseKey:go.Slice<go.GoUInt8>, _transcript:go._internal.hash.Hash_hash.Hash):go.Slice<go.GoUInt8> return @:_0 __self__.value._finishedHash(_baseKey, _transcript);
    @:keep
    public dynamic function _trafficKey(_trafficSecret:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; } return @:_0 __self__.value._trafficKey(_trafficSecret);
    @:keep
    public dynamic function _nextTrafficSecret(_trafficSecret:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value._nextTrafficSecret(_trafficSecret);
    @:keep
    public dynamic function _extract(_newSecret:go.Slice<go.GoUInt8>, _currentSecret:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value._extract(_newSecret, _currentSecret);
    @:keep
    public dynamic function _deriveSecret(_secret:go.Slice<go.GoUInt8>, _label:go.GoString, _transcript:go._internal.hash.Hash_hash.Hash):go.Slice<go.GoUInt8> return @:_0 __self__.value._deriveSecret(_secret, _label, _transcript);
    @:keep
    public dynamic function _expandLabel(_secret:go.Slice<go.GoUInt8>, _label:go.GoString, _context:go.Slice<go.GoUInt8>, _length:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._expandLabel(_secret, _label, _context, _length);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.tls.Tls_t_ciphersuitetls13pointer.T_cipherSuiteTLS13Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
