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
class T_halfConn_asInterface {
    @:keep
    public dynamic function _encrypt(_record:go.Slice<go.GoUInt8>, _payload:go.Slice<go.GoUInt8>, _rand:go._internal.io.Io_reader.Reader):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._encrypt(_record, _payload, _rand);
    @:keep
    public dynamic function _decrypt(_record:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType; var _2 : go.Error; } return @:_0 __self__.value._decrypt(_record);
    @:keep
    public dynamic function _explicitNonceLen():go.GoInt return @:_0 __self__.value._explicitNonceLen();
    @:keep
    public dynamic function _incSeq():Void @:_0 __self__.value._incSeq();
    @:keep
    public dynamic function _setTrafficSecret(_suite:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, _level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, _secret:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._setTrafficSecret(_suite, _level, _secret);
    @:keep
    public dynamic function _changeCipherSpec():go.Error return @:_0 __self__.value._changeCipherSpec();
    @:keep
    public dynamic function _prepareCipherSpec(_version:go.GoUInt16, _cipher:go.AnyInterface, _mac:go._internal.hash.Hash_hash.Hash):Void @:_0 __self__.value._prepareCipherSpec(_version, _cipher, _mac);
    @:keep
    public dynamic function _setErrorLocked(_err:go.Error):go.Error return @:_0 __self__.value._setErrorLocked(_err);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _unlockSlow(_0:go.GoInt32):Void @:_0 __self__.value._unlockSlow(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _lockSlow():Void @:_0 __self__.value._lockSlow();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function unlock():Void @:_0 __self__.value.unlock();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function tryLock():Bool return @:_0 __self__.value.tryLock();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function lock():Void @:_0 __self__.value.lock();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.tls.Tls_t_halfconnpointer.T_halfConnPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
