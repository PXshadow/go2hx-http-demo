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
@:structInit @:using(go._internal.crypto.tls.Tls_sessionstate_static_extension.SessionState_static_extension) @:using(go._internal.crypto.tls.Tls_sessionstate_static_extension.SessionState_static_extension) class SessionState {
    public var extra : go.Slice<go.Slice<go.GoUInt8>> = (null : go.Slice<go.Slice<go.GoUInt8>>);
    public var earlyData : Bool = false;
    public var _version : go.GoUInt16 = 0;
    public var _isClient : Bool = false;
    public var _cipherSuite : go.GoUInt16 = 0;
    public var _createdAt : go.GoUInt64 = 0;
    public var _secret : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _extMasterSecret : Bool = false;
    public var _peerCertificates : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>> = (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
    public var _activeCertHandles : go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>> = (null : go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>>);
    public var _ocspResponse : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _scts : go.Slice<go.Slice<go.GoUInt8>> = (null : go.Slice<go.Slice<go.GoUInt8>>);
    public var _verifiedChains : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>> = (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
    public var _alpnProtocol : go.GoString = "";
    public var _useBy : go.GoUInt64 = 0;
    public var _ageAdd : go.GoUInt32 = 0;
    public function new(?extra:go.Slice<go.Slice<go.GoUInt8>>, ?earlyData:Bool, ?_version:go.GoUInt16, ?_isClient:Bool, ?_cipherSuite:go.GoUInt16, ?_createdAt:go.GoUInt64, ?_secret:go.Slice<go.GoUInt8>, ?_extMasterSecret:Bool, ?_peerCertificates:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>, ?_activeCertHandles:go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_activecert.T_activeCert>>, ?_ocspResponse:go.Slice<go.GoUInt8>, ?_scts:go.Slice<go.Slice<go.GoUInt8>>, ?_verifiedChains:go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>, ?_alpnProtocol:go.GoString, ?_useBy:go.GoUInt64, ?_ageAdd:go.GoUInt32) {
        if (extra != null) this.extra = extra;
        if (earlyData != null) this.earlyData = earlyData;
        if (_version != null) this._version = _version;
        if (_isClient != null) this._isClient = _isClient;
        if (_cipherSuite != null) this._cipherSuite = _cipherSuite;
        if (_createdAt != null) this._createdAt = _createdAt;
        if (_secret != null) this._secret = _secret;
        if (_extMasterSecret != null) this._extMasterSecret = _extMasterSecret;
        if (_peerCertificates != null) this._peerCertificates = _peerCertificates;
        if (_activeCertHandles != null) this._activeCertHandles = _activeCertHandles;
        if (_ocspResponse != null) this._ocspResponse = _ocspResponse;
        if (_scts != null) this._scts = _scts;
        if (_verifiedChains != null) this._verifiedChains = _verifiedChains;
        if (_alpnProtocol != null) this._alpnProtocol = _alpnProtocol;
        if (_useBy != null) this._useBy = _useBy;
        if (_ageAdd != null) this._ageAdd = _ageAdd;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "extra", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false },
{ name : "earlyData", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_version", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "_isClient", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_cipherSuite", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "_createdAt", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "_secret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_extMasterSecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_peerCertificates", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate }) }) }, optional : false },
{ name : "_activeCertHandles", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_activecertdott_activecert.__type__godot_internaldotcryptodottlsdotTls_t_activecertdotT_activeCert }) }) }, optional : false },
{ name : "_ocspResponse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_scts", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false },
{ name : "_verifiedChains", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate }) }) }) }, optional : false },
{ name : "_alpnProtocol", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "_useBy", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "_ageAdd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new SessionState(
extra,
earlyData,
_version,
_isClient,
_cipherSuite,
_createdAt,
_secret,
_extMasterSecret,
_peerCertificates,
_activeCertHandles,
_ocspResponse,
_scts,
_verifiedChains,
_alpnProtocol,
_useBy,
_ageAdd);
    }
}
