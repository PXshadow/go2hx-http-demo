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
class T_ecdheKeyAgreement_asInterface {
    @:keep
    public dynamic function _generateClientKeyExchange(_config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>; var _2 : go.Error; } return @:_0 __self__.value._generateClientKeyExchange(_config, _clientHello, _cert);
    @:keep
    public dynamic function _processServerKeyExchange(_config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _serverHello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>, _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _skx:go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>):go.Error return @:_0 __self__.value._processServerKeyExchange(_config, _clientHello, _serverHello, _cert, _skx);
    @:keep
    public dynamic function _processClientKeyExchange(_config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>, _ckx:go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>, _version:go.GoUInt16):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._processClientKeyExchange(_config, _cert, _ckx, _version);
    @:keep
    public dynamic function _generateServerKeyExchange(_config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _hello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>; var _1 : go.Error; } return @:_0 __self__.value._generateServerKeyExchange(_config, _cert, _clientHello, _hello);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.tls.Tls_t_ecdhekeyagreementpointer.T_ecdheKeyAgreementPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
