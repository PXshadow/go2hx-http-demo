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
@:structInit @:using(go._internal.crypto.tls.Tls_t_serverhandshakestatetls13_static_extension.T_serverHandshakeStateTLS13_static_extension) @:using(go._internal.crypto.tls.Tls_t_serverhandshakestatetls13_static_extension.T_serverHandshakeStateTLS13_static_extension) class T_serverHandshakeStateTLS13 {
    public var _c : go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = (null : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>);
    public var _ctx : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _clientHello : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg> = (null : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>);
    public var _hello : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg> = (null : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>);
    public var _sentDummyCCS : Bool = false;
    public var _usingPSK : Bool = false;
    public var _earlyData : Bool = false;
    public var _suite : go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13> = (null : go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>);
    public var _cert : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate> = (null : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>);
    public var _sigAlg : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme = ((0 : go.GoUInt16) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme);
    public var _earlySecret : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _sharedKey : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _handshakeSecret : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _masterSecret : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _trafficSecret : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _transcript : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _clientFinished : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, ?_ctx:go._internal.context.Context_context.Context, ?_clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, ?_hello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>, ?_sentDummyCCS:Bool, ?_usingPSK:Bool, ?_earlyData:Bool, ?_suite:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, ?_cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>, ?_sigAlg:go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme, ?_earlySecret:go.Slice<go.GoUInt8>, ?_sharedKey:go.Slice<go.GoUInt8>, ?_handshakeSecret:go.Slice<go.GoUInt8>, ?_masterSecret:go.Slice<go.GoUInt8>, ?_trafficSecret:go.Slice<go.GoUInt8>, ?_transcript:go._internal.hash.Hash_hash.Hash, ?_clientFinished:go.Slice<go.GoUInt8>) {
        if (_c != null) this._c = _c;
        if (_ctx != null) this._ctx = _ctx;
        if (_clientHello != null) this._clientHello = _clientHello;
        if (_hello != null) this._hello = _hello;
        if (_sentDummyCCS != null) this._sentDummyCCS = _sentDummyCCS;
        if (_usingPSK != null) this._usingPSK = _usingPSK;
        if (_earlyData != null) this._earlyData = _earlyData;
        if (_suite != null) this._suite = _suite;
        if (_cert != null) this._cert = _cert;
        if (_sigAlg != null) this._sigAlg = _sigAlg;
        if (_earlySecret != null) this._earlySecret = _earlySecret;
        if (_sharedKey != null) this._sharedKey = _sharedKey;
        if (_handshakeSecret != null) this._handshakeSecret = _handshakeSecret;
        if (_masterSecret != null) this._masterSecret = _masterSecret;
        if (_trafficSecret != null) this._trafficSecret = _trafficSecret;
        if (_transcript != null) this._transcript = _transcript;
        if (_clientFinished != null) this._clientFinished = _clientFinished;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_c", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn }) }, optional : false },
{ name : "_ctx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false },
{ name : "_clientHello", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg }) }, optional : false },
{ name : "_hello", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg }) }, optional : false },
{ name : "_sentDummyCCS", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_usingPSK", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_earlyData", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_suite", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_ciphersuitetls13dott_ciphersuitetls13.__type__godot_internaldotcryptodottlsdotTls_t_ciphersuitetls13dotT_cipherSuiteTLS13 }) }, optional : false },
{ name : "_cert", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_certificatedotcertificate.__type__godot_internaldotcryptodottlsdotTls_certificatedotCertificate }) }, optional : false },
{ name : "_sigAlg", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_signatureschemedotsignaturescheme.__type__godot_internaldotcryptodottlsdotTls_signatureschemedotSignatureScheme }, optional : false },
{ name : "_earlySecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_sharedKey", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_handshakeSecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_masterSecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_trafficSecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_transcript", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false },
{ name : "_clientFinished", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_serverHandshakeStateTLS13(
_c,
_ctx,
_clientHello,
_hello,
_sentDummyCCS,
_usingPSK,
_earlyData,
_suite,
_cert,
_sigAlg,
_earlySecret,
_sharedKey,
_handshakeSecret,
_masterSecret,
_trafficSecret,
_transcript,
_clientFinished);
    }
}
