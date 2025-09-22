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
@:structInit @:using(go._internal.crypto.tls.Tls_t_quicstate_static_extension.T_quicState_static_extension) @:using(go._internal.crypto.tls.Tls_t_quicstate_static_extension.T_quicState_static_extension) class T_quicState {
    public var _events : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent> = (null : go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>);
    public var _nextEvent : go.GoInt = 0;
    public var _eventArr : go.GoArray<go._internal.crypto.tls.Tls_quicevent.QUICEvent> = new go.GoArray<go._internal.crypto.tls.Tls_quicevent.QUICEvent>(8, 8, ...[for (i in 0 ... (8 > 8 ? 8 : 8 : go.GoInt).toBasic()) ({} : go._internal.crypto.tls.Tls_quicevent.QUICEvent)]);
    public var _started : Bool = false;
    public var _signalc : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _blockedc : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _cancelc : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _cancel : go._internal.context.Context_cancelfunc.CancelFunc = (null : go._internal.context.Context_cancelfunc.CancelFunc);
    public var _readbuf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _transportParams : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_events:go.Slice<go._internal.crypto.tls.Tls_quicevent.QUICEvent>, ?_nextEvent:go.GoInt, ?_eventArr:go.GoArray<go._internal.crypto.tls.Tls_quicevent.QUICEvent>, ?_started:Bool, ?_signalc:go.Chan<{ }>, ?_blockedc:go.Chan<{ }>, ?_cancelc:go.Chan<{ }>, ?_cancel:go._internal.context.Context_cancelfunc.CancelFunc, ?_readbuf:go.Slice<go.GoUInt8>, ?_transportParams:go.Slice<go.GoUInt8>) {
        if (_events != null) this._events = _events;
        if (_nextEvent != null) this._nextEvent = _nextEvent;
        if (_eventArr != null) this._eventArr = _eventArr;
        if (_started != null) this._started = _started;
        if (_signalc != null) this._signalc = _signalc;
        if (_blockedc != null) this._blockedc = _blockedc;
        if (_cancelc != null) this._cancelc = _cancelc;
        if (_cancel != null) this._cancel = _cancel;
        if (_readbuf != null) this._readbuf = _readbuf;
        if (_transportParams != null) this._transportParams = _transportParams;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_events", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_quiceventdotquicevent.__type__godot_internaldotcryptodottlsdotTls_quiceventdotQUICEvent }) }, optional : false }, { name : "_nextEvent", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_eventArr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_quiceventdotquicevent.__type__godot_internaldotcryptodottlsdotTls_quiceventdotQUICEvent }, 8) }, optional : false }, { name : "_started", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_signalc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_blockedc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_cancelc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_cancel", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_cancelfuncdotcancelfunc.__type__godot_internaldotcontextdotContext_cancelfuncdotCancelFunc }, optional : false }, { name : "_readbuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_transportParams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_quicState(_events, _nextEvent, _eventArr, _started, _signalc, _blockedc, _cancelc, _cancel, _readbuf, _transportParams);
    }
}
