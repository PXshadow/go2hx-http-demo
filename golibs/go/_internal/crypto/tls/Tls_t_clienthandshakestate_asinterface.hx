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
class T_clientHandshakeState_asInterface {
    @:keep
    public dynamic function _sendFinished(_out:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._sendFinished(_out);
    @:keep
    public dynamic function _saveSessionTicket():go.Error return @:_0 __self__.value._saveSessionTicket();
    @:keep
    public dynamic function _readSessionTicket():go.Error return @:_0 __self__.value._readSessionTicket();
    @:keep
    public dynamic function _readFinished(_out:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._readFinished(_out);
    @:keep
    public dynamic function _processServerHello():{ var _0 : Bool; var _1 : go.Error; } return @:_0 __self__.value._processServerHello();
    @:keep
    public dynamic function _serverResumedSession():Bool return @:_0 __self__.value._serverResumedSession();
    @:keep
    public dynamic function _establishKeys():go.Error return @:_0 __self__.value._establishKeys();
    @:keep
    public dynamic function _doFullHandshake():go.Error return @:_0 __self__.value._doFullHandshake();
    @:keep
    public dynamic function _pickCipherSuite():go.Error return @:_0 __self__.value._pickCipherSuite();
    @:keep
    public dynamic function _handshake():go.Error return @:_0 __self__.value._handshake();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.tls.Tls_t_clienthandshakestatepointer.T_clientHandshakeStatePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
