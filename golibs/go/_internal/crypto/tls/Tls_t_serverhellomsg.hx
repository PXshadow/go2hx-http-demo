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
@:structInit @:using(go._internal.crypto.tls.Tls_t_serverhellomsg_static_extension.T_serverHelloMsg_static_extension) @:using(go._internal.crypto.tls.Tls_t_serverhellomsg_static_extension.T_serverHelloMsg_static_extension) class T_serverHelloMsg {
    public var _raw : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _vers : go.GoUInt16 = 0;
    public var _random : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _sessionId : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _cipherSuite : go.GoUInt16 = 0;
    public var _compressionMethod : go.GoUInt8 = 0;
    public var _ocspStapling : Bool = false;
    public var _ticketSupported : Bool = false;
    public var _secureRenegotiationSupported : Bool = false;
    public var _secureRenegotiation : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _extendedMasterSecret : Bool = false;
    public var _alpnProtocol : go.GoString = "";
    public var _scts : go.Slice<go.Slice<go.GoUInt8>> = (null : go.Slice<go.Slice<go.GoUInt8>>);
    public var _supportedVersion : go.GoUInt16 = 0;
    public var _serverShare : go._internal.crypto.tls.Tls_t_keyshare.T_keyShare = ({} : go._internal.crypto.tls.Tls_t_keyshare.T_keyShare);
    public var _selectedIdentityPresent : Bool = false;
    public var _selectedIdentity : go.GoUInt16 = 0;
    public var _supportedPoints : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _cookie : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _selectedGroup : go._internal.crypto.tls.Tls_curveid.CurveID = ((0 : go.GoUInt16) : go._internal.crypto.tls.Tls_curveid.CurveID);
    public function new(?_raw:go.Slice<go.GoUInt8>, ?_vers:go.GoUInt16, ?_random:go.Slice<go.GoUInt8>, ?_sessionId:go.Slice<go.GoUInt8>, ?_cipherSuite:go.GoUInt16, ?_compressionMethod:go.GoUInt8, ?_ocspStapling:Bool, ?_ticketSupported:Bool, ?_secureRenegotiationSupported:Bool, ?_secureRenegotiation:go.Slice<go.GoUInt8>, ?_extendedMasterSecret:Bool, ?_alpnProtocol:go.GoString, ?_scts:go.Slice<go.Slice<go.GoUInt8>>, ?_supportedVersion:go.GoUInt16, ?_serverShare:go._internal.crypto.tls.Tls_t_keyshare.T_keyShare, ?_selectedIdentityPresent:Bool, ?_selectedIdentity:go.GoUInt16, ?_supportedPoints:go.Slice<go.GoUInt8>, ?_cookie:go.Slice<go.GoUInt8>, ?_selectedGroup:go._internal.crypto.tls.Tls_curveid.CurveID) {
        if (_raw != null) this._raw = _raw;
        if (_vers != null) this._vers = _vers;
        if (_random != null) this._random = _random;
        if (_sessionId != null) this._sessionId = _sessionId;
        if (_cipherSuite != null) this._cipherSuite = _cipherSuite;
        if (_compressionMethod != null) this._compressionMethod = _compressionMethod;
        if (_ocspStapling != null) this._ocspStapling = _ocspStapling;
        if (_ticketSupported != null) this._ticketSupported = _ticketSupported;
        if (_secureRenegotiationSupported != null) this._secureRenegotiationSupported = _secureRenegotiationSupported;
        if (_secureRenegotiation != null) this._secureRenegotiation = _secureRenegotiation;
        if (_extendedMasterSecret != null) this._extendedMasterSecret = _extendedMasterSecret;
        if (_alpnProtocol != null) this._alpnProtocol = _alpnProtocol;
        if (_scts != null) this._scts = _scts;
        if (_supportedVersion != null) this._supportedVersion = _supportedVersion;
        if (_serverShare != null) this._serverShare = _serverShare;
        if (_selectedIdentityPresent != null) this._selectedIdentityPresent = _selectedIdentityPresent;
        if (_selectedIdentity != null) this._selectedIdentity = _selectedIdentity;
        if (_supportedPoints != null) this._supportedPoints = _supportedPoints;
        if (_cookie != null) this._cookie = _cookie;
        if (_selectedGroup != null) this._selectedGroup = _selectedGroup;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_raw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_vers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "_random", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_sessionId", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_cipherSuite", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "_compressionMethod", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false },
{ name : "_ocspStapling", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_ticketSupported", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_secureRenegotiationSupported", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_secureRenegotiation", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_extendedMasterSecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_alpnProtocol", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "_scts", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false },
{ name : "_supportedVersion", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "_serverShare", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_keysharedott_keyshare.__type__godot_internaldotcryptodottlsdotTls_t_keysharedotT_keyShare }, optional : false },
{ name : "_selectedIdentityPresent", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_selectedIdentity", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "_supportedPoints", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_cookie", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_selectedGroup", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_curveiddotcurveid.__type__godot_internaldotcryptodottlsdotTls_curveiddotCurveID }, optional : false }])));
    public function __copy__() {
        return new T_serverHelloMsg(
_raw,
_vers,
_random,
_sessionId,
_cipherSuite,
_compressionMethod,
_ocspStapling,
_ticketSupported,
_secureRenegotiationSupported,
_secureRenegotiation,
_extendedMasterSecret,
_alpnProtocol,
_scts,
_supportedVersion,
_serverShare,
_selectedIdentityPresent,
_selectedIdentity,
_supportedPoints,
_cookie,
_selectedGroup);
    }
}
