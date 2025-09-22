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
@:structInit @:using(go._internal.crypto.tls.Tls_t_clienthandshakestate_static_extension.T_clientHandshakeState_static_extension) @:using(go._internal.crypto.tls.Tls_t_clienthandshakestate_static_extension.T_clientHandshakeState_static_extension) class T_clientHandshakeState {
    public var _c : go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = (null : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>);
    public var _ctx : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _serverHello : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg> = (null : go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>);
    public var _hello : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg> = (null : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>);
    public var _suite : go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite> = (null : go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>);
    public var _finishedHash : go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash = ({} : go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash);
    public var _masterSecret : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _session : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState> = (null : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>);
    public var _ticket : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, ?_ctx:go._internal.context.Context_context.Context, ?_serverHello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>, ?_hello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, ?_suite:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>, ?_finishedHash:go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash, ?_masterSecret:go.Slice<go.GoUInt8>, ?_session:go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>, ?_ticket:go.Slice<go.GoUInt8>) {
        if (_c != null) this._c = _c;
        if (_ctx != null) this._ctx = _ctx;
        if (_serverHello != null) this._serverHello = _serverHello;
        if (_hello != null) this._hello = _hello;
        if (_suite != null) this._suite = _suite;
        if (_finishedHash != null) this._finishedHash = _finishedHash;
        if (_masterSecret != null) this._masterSecret = _masterSecret;
        if (_session != null) this._session = _session;
        if (_ticket != null) this._ticket = _ticket;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_c", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn }) }, optional : false }, { name : "_ctx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false }, { name : "_serverHello", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_serverhellomsgdott_serverhellomsg.__type__godot_internaldotcryptodottlsdotTls_t_serverhellomsgdotT_serverHelloMsg }) }, optional : false }, { name : "_hello", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clienthellomsgdott_clienthellomsg.__type__godot_internaldotcryptodottlsdotTls_t_clienthellomsgdotT_clientHelloMsg }) }, optional : false }, { name : "_suite", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_ciphersuitedott_ciphersuite.__type__godot_internaldotcryptodottlsdotTls_t_ciphersuitedotT_cipherSuite }) }, optional : false }, { name : "_finishedHash", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_finishedhashdott_finishedhash.__type__godot_internaldotcryptodottlsdotTls_t_finishedhashdotT_finishedHash }, optional : false }, { name : "_masterSecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_session", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_sessionstatedotsessionstate.__type__godot_internaldotcryptodottlsdotTls_sessionstatedotSessionState }) }, optional : false }, { name : "_ticket", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_clientHandshakeState(_c, _ctx, _serverHello, _hello, _suite, _finishedHash, _masterSecret, _session, _ticket);
    }
}
