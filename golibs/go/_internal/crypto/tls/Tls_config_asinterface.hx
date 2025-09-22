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
class Config_asInterface {
    @:keep
    public dynamic function _decryptTicket(_encrypted:go.Slice<go.GoUInt8>, _ticketKeys:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>):go.Slice<go.GoUInt8> return @:_0 __self__.value._decryptTicket(_encrypted, _ticketKeys);
    @:keep
    public dynamic function decryptTicket(_identity:go.Slice<go.GoUInt8>, _cs:go._internal.crypto.tls.Tls_connectionstate.ConnectionState):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Error; } return @:_0 __self__.value.decryptTicket(_identity, _cs);
    @:keep
    public dynamic function _encryptTicket(_state:go.Slice<go.GoUInt8>, _ticketKeys:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._encryptTicket(_state, _ticketKeys);
    @:keep
    public dynamic function encryptTicket(_cs:go._internal.crypto.tls.Tls_connectionstate.ConnectionState, _ss:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.encryptTicket(_cs, _ss);
    @:keep
    public dynamic function _writeKeyLog(_label:go.GoString, _clientRandom:go.Slice<go.GoUInt8>, _secret:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._writeKeyLog(_label, _clientRandom, _secret);
    @:keep
    public dynamic function buildNameToCertificate():Void @:_0 __self__.value.buildNameToCertificate();
    @:keep
    public dynamic function _getCertificate(_clientHello:go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>; var _1 : go.Error; } return @:_0 __self__.value._getCertificate(_clientHello);
    @:keep
    public dynamic function _mutualVersion(_isClient:Bool, _peerVersions:go.Slice<go.GoUInt16>):{ var _0 : go.GoUInt16; var _1 : Bool; } return @:_0 __self__.value._mutualVersion(_isClient, _peerVersions);
    @:keep
    public dynamic function _supportsCurve(_curve:go._internal.crypto.tls.Tls_curveid.CurveID):Bool return @:_0 __self__.value._supportsCurve(_curve);
    @:keep
    public dynamic function _curvePreferences():go.Slice<go._internal.crypto.tls.Tls_curveid.CurveID> return @:_0 __self__.value._curvePreferences();
    @:keep
    public dynamic function _maxSupportedVersion(_isClient:Bool):go.GoUInt16 return @:_0 __self__.value._maxSupportedVersion(_isClient);
    @:keep
    public dynamic function _supportedVersions(_isClient:Bool):go.Slice<go.GoUInt16> return @:_0 __self__.value._supportedVersions(_isClient);
    @:keep
    public dynamic function _cipherSuites():go.Slice<go.GoUInt16> return @:_0 __self__.value._cipherSuites();
    @:keep
    public dynamic function _time():go._internal.time.Time_time.Time return @:_0 __self__.value._time();
    @:keep
    public dynamic function _rand():go._internal.io.Io_reader.Reader return @:_0 __self__.value._rand();
    @:keep
    public dynamic function setSessionTicketKeys(_keys:go.Slice<go.GoArray<go.GoUInt8>>):Void @:_0 __self__.value.setSessionTicketKeys(_keys);
    @:keep
    public dynamic function _ticketKeys(_configForClient:go.Ref<go._internal.crypto.tls.Tls_config.Config>):go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey> return @:_0 __self__.value._ticketKeys(_configForClient);
    @:keep
    public dynamic function _initLegacySessionTicketKeyRLocked():Void @:_0 __self__.value._initLegacySessionTicketKeyRLocked();
    @:keep
    public dynamic function clone():go.Ref<go._internal.crypto.tls.Tls_config.Config> return @:_0 __self__.value.clone();
    @:keep
    public dynamic function _ticketKeyFromBytes(_b:go.GoArray<go.GoUInt8>):go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey return @:_0 __self__.value._ticketKeyFromBytes(_b);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.tls.Tls_configpointer.ConfigPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
