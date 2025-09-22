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
@:structInit @:using(go._internal.crypto.tls.Tls_t_clienthellomsg_static_extension.T_clientHelloMsg_static_extension) @:using(go._internal.crypto.tls.Tls_t_clienthellomsg_static_extension.T_clientHelloMsg_static_extension) class T_clientHelloMsg {
    public var _raw : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _vers : go.GoUInt16 = 0;
    public var _random : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _sessionId : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _cipherSuites : go.Slice<go.GoUInt16> = (null : go.Slice<go.GoUInt16>);
    public var _compressionMethods : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _serverName : go.GoString = "";
    public var _ocspStapling : Bool = false;
    public var _supportedCurves : go.Slice<go._internal.crypto.tls.Tls_curveid.CurveID> = (null : go.Slice<go._internal.crypto.tls.Tls_curveid.CurveID>);
    public var _supportedPoints : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _ticketSupported : Bool = false;
    public var _sessionTicket : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _supportedSignatureAlgorithms : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme> = (null : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
    public var _supportedSignatureAlgorithmsCert : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme> = (null : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
    public var _secureRenegotiationSupported : Bool = false;
    public var _secureRenegotiation : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _extendedMasterSecret : Bool = false;
    public var _alpnProtocols : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _scts : Bool = false;
    public var _supportedVersions : go.Slice<go.GoUInt16> = (null : go.Slice<go.GoUInt16>);
    public var _cookie : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _keyShares : go.Slice<go._internal.crypto.tls.Tls_t_keyshare.T_keyShare> = (null : go.Slice<go._internal.crypto.tls.Tls_t_keyshare.T_keyShare>);
    public var _earlyData : Bool = false;
    public var _pskModes : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _pskIdentities : go.Slice<go._internal.crypto.tls.Tls_t_pskidentity.T_pskIdentity> = (null : go.Slice<go._internal.crypto.tls.Tls_t_pskidentity.T_pskIdentity>);
    public var _pskBinders : go.Slice<go.Slice<go.GoUInt8>> = (null : go.Slice<go.Slice<go.GoUInt8>>);
    public var _quicTransportParameters : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_raw:go.Slice<go.GoUInt8>, ?_vers:go.GoUInt16, ?_random:go.Slice<go.GoUInt8>, ?_sessionId:go.Slice<go.GoUInt8>, ?_cipherSuites:go.Slice<go.GoUInt16>, ?_compressionMethods:go.Slice<go.GoUInt8>, ?_serverName:go.GoString, ?_ocspStapling:Bool, ?_supportedCurves:go.Slice<go._internal.crypto.tls.Tls_curveid.CurveID>, ?_supportedPoints:go.Slice<go.GoUInt8>, ?_ticketSupported:Bool, ?_sessionTicket:go.Slice<go.GoUInt8>, ?_supportedSignatureAlgorithms:go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>, ?_supportedSignatureAlgorithmsCert:go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>, ?_secureRenegotiationSupported:Bool, ?_secureRenegotiation:go.Slice<go.GoUInt8>, ?_extendedMasterSecret:Bool, ?_alpnProtocols:go.Slice<go.GoString>, ?_scts:Bool, ?_supportedVersions:go.Slice<go.GoUInt16>, ?_cookie:go.Slice<go.GoUInt8>, ?_keyShares:go.Slice<go._internal.crypto.tls.Tls_t_keyshare.T_keyShare>, ?_earlyData:Bool, ?_pskModes:go.Slice<go.GoUInt8>, ?_pskIdentities:go.Slice<go._internal.crypto.tls.Tls_t_pskidentity.T_pskIdentity>, ?_pskBinders:go.Slice<go.Slice<go.GoUInt8>>, ?_quicTransportParameters:go.Slice<go.GoUInt8>) {
        if (_raw != null) this._raw = _raw;
        if (_vers != null) this._vers = _vers;
        if (_random != null) this._random = _random;
        if (_sessionId != null) this._sessionId = _sessionId;
        if (_cipherSuites != null) this._cipherSuites = _cipherSuites;
        if (_compressionMethods != null) this._compressionMethods = _compressionMethods;
        if (_serverName != null) this._serverName = _serverName;
        if (_ocspStapling != null) this._ocspStapling = _ocspStapling;
        if (_supportedCurves != null) this._supportedCurves = _supportedCurves;
        if (_supportedPoints != null) this._supportedPoints = _supportedPoints;
        if (_ticketSupported != null) this._ticketSupported = _ticketSupported;
        if (_sessionTicket != null) this._sessionTicket = _sessionTicket;
        if (_supportedSignatureAlgorithms != null) this._supportedSignatureAlgorithms = _supportedSignatureAlgorithms;
        if (_supportedSignatureAlgorithmsCert != null) this._supportedSignatureAlgorithmsCert = _supportedSignatureAlgorithmsCert;
        if (_secureRenegotiationSupported != null) this._secureRenegotiationSupported = _secureRenegotiationSupported;
        if (_secureRenegotiation != null) this._secureRenegotiation = _secureRenegotiation;
        if (_extendedMasterSecret != null) this._extendedMasterSecret = _extendedMasterSecret;
        if (_alpnProtocols != null) this._alpnProtocols = _alpnProtocols;
        if (_scts != null) this._scts = _scts;
        if (_supportedVersions != null) this._supportedVersions = _supportedVersions;
        if (_cookie != null) this._cookie = _cookie;
        if (_keyShares != null) this._keyShares = _keyShares;
        if (_earlyData != null) this._earlyData = _earlyData;
        if (_pskModes != null) this._pskModes = _pskModes;
        if (_pskIdentities != null) this._pskIdentities = _pskIdentities;
        if (_pskBinders != null) this._pskBinders = _pskBinders;
        if (_quicTransportParameters != null) this._quicTransportParameters = _quicTransportParameters;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_raw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_vers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "_random", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_sessionId", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_cipherSuites", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }) }, optional : false },
{ name : "_compressionMethods", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_serverName", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "_ocspStapling", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_supportedCurves", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_curveiddotcurveid.__type__godot_internaldotcryptodottlsdotTls_curveiddotCurveID }) }, optional : false },
{ name : "_supportedPoints", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_ticketSupported", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_sessionTicket", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_supportedSignatureAlgorithms", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_signatureschemedotsignaturescheme.__type__godot_internaldotcryptodottlsdotTls_signatureschemedotSignatureScheme }) }, optional : false },
{ name : "_supportedSignatureAlgorithmsCert", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_signatureschemedotsignaturescheme.__type__godot_internaldotcryptodottlsdotTls_signatureschemedotSignatureScheme }) }, optional : false },
{ name : "_secureRenegotiationSupported", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_secureRenegotiation", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_extendedMasterSecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_alpnProtocols", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "_scts", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_supportedVersions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }) }, optional : false },
{ name : "_cookie", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_keyShares", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_keysharedott_keyshare.__type__godot_internaldotcryptodottlsdotTls_t_keysharedotT_keyShare }) }, optional : false },
{ name : "_earlyData", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_pskModes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_pskIdentities", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_pskidentitydott_pskidentity.__type__godot_internaldotcryptodottlsdotTls_t_pskidentitydotT_pskIdentity }) }, optional : false },
{ name : "_pskBinders", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false },
{ name : "_quicTransportParameters", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_clientHelloMsg(
_raw,
_vers,
_random,
_sessionId,
_cipherSuites,
_compressionMethods,
_serverName,
_ocspStapling,
_supportedCurves,
_supportedPoints,
_ticketSupported,
_sessionTicket,
_supportedSignatureAlgorithms,
_supportedSignatureAlgorithmsCert,
_secureRenegotiationSupported,
_secureRenegotiation,
_extendedMasterSecret,
_alpnProtocols,
_scts,
_supportedVersions,
_cookie,
_keyShares,
_earlyData,
_pskModes,
_pskIdentities,
_pskBinders,
_quicTransportParameters);
    }
}
