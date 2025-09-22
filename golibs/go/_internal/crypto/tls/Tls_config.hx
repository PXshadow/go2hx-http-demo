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
@:structInit @:using(go._internal.crypto.tls.Tls_config_static_extension.Config_static_extension) @:using(go._internal.crypto.tls.Tls_config_static_extension.Config_static_extension) class Config {
    public var rand : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var time : () -> go._internal.time.Time_time.Time = null;
    public var certificates : go.Slice<go._internal.crypto.tls.Tls_certificate.Certificate> = (null : go.Slice<go._internal.crypto.tls.Tls_certificate.Certificate>);
    public var nameToCertificate : go.GoMap<go.GoString, go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>> = (null : go.GoMap<go.GoString, go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>>);
    public var getCertificate : go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo> -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>; var _1 : go.Error; } = null;
    public var getClientCertificate : go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo> -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>; var _1 : go.Error; } = null;
    public var getConfigForClient : go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo> -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_config.Config>; var _1 : go.Error; } = null;
    public var verifyPeerCertificate : (go.Slice<go.Slice<go.GoUInt8>>, go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>) -> go.Error = null;
    public var verifyConnection : go._internal.crypto.tls.Tls_connectionstate.ConnectionState -> go.Error = null;
    public var rootCAs : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = (null : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>);
    public var nextProtos : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var serverName : go.GoString = "";
    public var clientAuth : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType = ((0 : go.GoInt) : go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType);
    public var clientCAs : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = (null : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>);
    public var insecureSkipVerify : Bool = false;
    public var cipherSuites : go.Slice<go.GoUInt16> = (null : go.Slice<go.GoUInt16>);
    public var preferServerCipherSuites : Bool = false;
    public var sessionTicketsDisabled : Bool = false;
    public var sessionTicketKey : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
    public var clientSessionCache : go._internal.crypto.tls.Tls_clientsessioncache.ClientSessionCache = (null : go._internal.crypto.tls.Tls_clientsessioncache.ClientSessionCache);
    public var unwrapSession : (go.Slice<go.GoUInt8>, go._internal.crypto.tls.Tls_connectionstate.ConnectionState) -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Error; } = null;
    public var wrapSession : (go._internal.crypto.tls.Tls_connectionstate.ConnectionState, go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = null;
    public var minVersion : go.GoUInt16 = 0;
    public var maxVersion : go.GoUInt16 = 0;
    public var curvePreferences : go.Slice<go._internal.crypto.tls.Tls_curveid.CurveID> = (null : go.Slice<go._internal.crypto.tls.Tls_curveid.CurveID>);
    public var dynamicRecordSizingDisabled : Bool = false;
    public var renegotiation : go._internal.crypto.tls.Tls_renegotiationsupport.RenegotiationSupport = ((0 : go.GoInt) : go._internal.crypto.tls.Tls_renegotiationsupport.RenegotiationSupport);
    public var keyLogWriter : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var _mutex : go._internal.sync.Sync_rwmutex.RWMutex = ({} : go._internal.sync.Sync_rwmutex.RWMutex);
    public var _sessionTicketKeys : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey> = (null : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
    public var _autoSessionTicketKeys : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey> = (null : go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>);
    public function new(?rand:go._internal.io.Io_reader.Reader, ?time:() -> go._internal.time.Time_time.Time, ?certificates:go.Slice<go._internal.crypto.tls.Tls_certificate.Certificate>, ?nameToCertificate:go.GoMap<go.GoString, go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>>, ?getCertificate:go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo> -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>; var _1 : go.Error; }, ?getClientCertificate:go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo> -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>; var _1 : go.Error; }, ?getConfigForClient:go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo> -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_config.Config>; var _1 : go.Error; }, ?verifyPeerCertificate:(go.Slice<go.Slice<go.GoUInt8>>, go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>) -> go.Error, ?verifyConnection:go._internal.crypto.tls.Tls_connectionstate.ConnectionState -> go.Error, ?rootCAs:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, ?nextProtos:go.Slice<go.GoString>, ?serverName:go.GoString, ?clientAuth:go._internal.crypto.tls.Tls_clientauthtype.ClientAuthType, ?clientCAs:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, ?insecureSkipVerify:Bool, ?cipherSuites:go.Slice<go.GoUInt16>, ?preferServerCipherSuites:Bool, ?sessionTicketsDisabled:Bool, ?sessionTicketKey:go.GoArray<go.GoUInt8>, ?clientSessionCache:go._internal.crypto.tls.Tls_clientsessioncache.ClientSessionCache, ?unwrapSession:(go.Slice<go.GoUInt8>, go._internal.crypto.tls.Tls_connectionstate.ConnectionState) -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Error; }, ?wrapSession:(go._internal.crypto.tls.Tls_connectionstate.ConnectionState, go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; }, ?minVersion:go.GoUInt16, ?maxVersion:go.GoUInt16, ?curvePreferences:go.Slice<go._internal.crypto.tls.Tls_curveid.CurveID>, ?dynamicRecordSizingDisabled:Bool, ?renegotiation:go._internal.crypto.tls.Tls_renegotiationsupport.RenegotiationSupport, ?keyLogWriter:go._internal.io.Io_writer.Writer, ?_mutex:go._internal.sync.Sync_rwmutex.RWMutex, ?_sessionTicketKeys:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>, ?_autoSessionTicketKeys:go.Slice<go._internal.crypto.tls.Tls_t_ticketkey.T_ticketKey>) {
        if (rand != null) this.rand = rand;
        if (time != null) this.time = time;
        if (certificates != null) this.certificates = certificates;
        if (nameToCertificate != null) this.nameToCertificate = nameToCertificate;
        if (getCertificate != null) this.getCertificate = getCertificate;
        if (getClientCertificate != null) this.getClientCertificate = getClientCertificate;
        if (getConfigForClient != null) this.getConfigForClient = getConfigForClient;
        if (verifyPeerCertificate != null) this.verifyPeerCertificate = verifyPeerCertificate;
        if (verifyConnection != null) this.verifyConnection = verifyConnection;
        if (rootCAs != null) this.rootCAs = rootCAs;
        if (nextProtos != null) this.nextProtos = nextProtos;
        if (serverName != null) this.serverName = serverName;
        if (clientAuth != null) this.clientAuth = clientAuth;
        if (clientCAs != null) this.clientCAs = clientCAs;
        if (insecureSkipVerify != null) this.insecureSkipVerify = insecureSkipVerify;
        if (cipherSuites != null) this.cipherSuites = cipherSuites;
        if (preferServerCipherSuites != null) this.preferServerCipherSuites = preferServerCipherSuites;
        if (sessionTicketsDisabled != null) this.sessionTicketsDisabled = sessionTicketsDisabled;
        if (sessionTicketKey != null) this.sessionTicketKey = sessionTicketKey;
        if (clientSessionCache != null) this.clientSessionCache = clientSessionCache;
        if (unwrapSession != null) this.unwrapSession = unwrapSession;
        if (wrapSession != null) this.wrapSession = wrapSession;
        if (minVersion != null) this.minVersion = minVersion;
        if (maxVersion != null) this.maxVersion = maxVersion;
        if (curvePreferences != null) this.curvePreferences = curvePreferences;
        if (dynamicRecordSizingDisabled != null) this.dynamicRecordSizingDisabled = dynamicRecordSizingDisabled;
        if (renegotiation != null) this.renegotiation = renegotiation;
        if (keyLogWriter != null) this.keyLogWriter = keyLogWriter;
        if (_mutex != null) this._mutex = _mutex;
        if (_sessionTicketKeys != null) this._sessionTicketKeys = _sessionTicketKeys;
        if (_autoSessionTicketKeys != null) this._autoSessionTicketKeys = _autoSessionTicketKeys;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "rand", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false },
{ name : "time", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "certificates", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate }) }, optional : false },
{ name : "nameToCertificate", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate }) }) }, optional : false },
{ name : "getCertificate", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_clienthelloinfodotclienthelloinfo.__type__godot_internaldotcryptodottlsdotTls_clienthelloinfodotClientHelloInfo })] }, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "getClientCertificate", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificaterequestinfodotcertificaterequestinfo.__type__godot_internaldotcryptodottlsdotTls_certificaterequestinfodotCertificateRequestInfo })] }, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "getConfigForClient", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_clienthelloinfodotclienthelloinfo.__type__godot_internaldotcryptodottlsdotTls_clienthelloinfodotClientHelloInfo })] }, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "verifyPeerCertificate", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate }) }) })] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "verifyConnection", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "rootCAs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certpooldotcertpool.__type__godot_internaldotcryptodotx509dotX509_certpooldotCertPool }) }, optional : false },
{ name : "nextProtos", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "serverName", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "clientAuth", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_clientauthtypedotclientauthtype.__type__godot_internaldotcryptodottlsdotTls_clientauthtypedotClientAuthType }, optional : false },
{ name : "clientCAs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certpooldotcertpool.__type__godot_internaldotcryptodotx509dotX509_certpooldotCertPool }) }, optional : false },
{ name : "insecureSkipVerify", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "cipherSuites", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }) }, optional : false },
{ name : "preferServerCipherSuites", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "sessionTicketsDisabled", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "sessionTicketKey", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) }, optional : false },
{ name : "clientSessionCache", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_clientsessioncachedotclientsessioncache.__type__godot_internaldotcryptodottlsdotTls_clientsessioncachedotClientSessionCache }, optional : false },
{ name : "unwrapSession", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState] }, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_sessionstatedotsessionstate.__type__godot_internaldotcryptodottlsdotTls_sessionstatedotSessionState }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "wrapSession", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_sessionstatedotsessionstate.__type__godot_internaldotcryptodottlsdotTls_sessionstatedotSessionState })] }, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "minVersion", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "maxVersion", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "curvePreferences", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_curveiddotcurveid.__type__godot_internaldotcryptodottlsdotTls_curveiddotCurveID }) }, optional : false },
{ name : "dynamicRecordSizingDisabled", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "renegotiation", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_renegotiationsupportdotrenegotiationsupport.__type__godot_internaldotcryptodottlsdotTls_renegotiationsupportdotRenegotiationSupport }, optional : false },
{ name : "keyLogWriter", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false },
{ name : "_mutex", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_rwmutexdotrwmutex.__type__godot_internaldotsyncdotSync_rwmutexdotRWMutex }, optional : false },
{ name : "_sessionTicketKeys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_ticketkeydott_ticketkey.__type__godot_internaldotcryptodottlsdotTls_t_ticketkeydotT_ticketKey }) }, optional : false },
{ name : "_autoSessionTicketKeys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_ticketkeydott_ticketkey.__type__godot_internaldotcryptodottlsdotTls_t_ticketkeydotT_ticketKey }) }, optional : false }])));
    public function __copy__() {
        return new Config(
rand,
time,
certificates,
nameToCertificate,
getCertificate,
getClientCertificate,
getConfigForClient,
verifyPeerCertificate,
verifyConnection,
rootCAs,
nextProtos,
serverName,
clientAuth,
clientCAs,
insecureSkipVerify,
cipherSuites,
preferServerCipherSuites,
sessionTicketsDisabled,
sessionTicketKey,
clientSessionCache,
unwrapSession,
wrapSession,
minVersion,
maxVersion,
curvePreferences,
dynamicRecordSizingDisabled,
renegotiation,
keyLogWriter,
_mutex,
_sessionTicketKeys,
_autoSessionTicketKeys);
    }
}
