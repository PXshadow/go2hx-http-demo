package go._internal.net.http.httptrace;
import go._internal.context.Context;
import go._internal.reflect.Reflect;
@:structInit @:using(go._internal.net.http.httptrace.Httptrace_clienttrace_static_extension.ClientTrace_static_extension) @:using(go._internal.net.http.httptrace.Httptrace_clienttrace_static_extension.ClientTrace_static_extension) class ClientTrace {
    public var getConn : go.GoString -> Void = null;
    public var gotConn : go._internal.net.http.httptrace.Httptrace_gotconninfo.GotConnInfo -> Void = null;
    public var putIdleConn : go.Error -> Void = null;
    public var gotFirstResponseByte : () -> Void = null;
    public var got100Continue : () -> Void = null;
    public var got1xxResponse : (go.GoInt, go._internal.net.textproto.Textproto_mimeheader.MIMEHeader) -> go.Error = null;
    public var dNSStart : go._internal.net.http.httptrace.Httptrace_dnsstartinfo.DNSStartInfo -> Void = null;
    public var dNSDone : go._internal.net.http.httptrace.Httptrace_dnsdoneinfo.DNSDoneInfo -> Void = null;
    public var connectStart : (go.GoString, go.GoString) -> Void = null;
    public var connectDone : (go.GoString, go.GoString, go.Error) -> Void = null;
    public var tLSHandshakeStart : () -> Void = null;
    public var tLSHandshakeDone : (go._internal.crypto.tls.Tls_connectionstate.ConnectionState, go.Error) -> Void = null;
    public var wroteHeaderField : (go.GoString, go.Slice<go.GoString>) -> Void = null;
    public var wroteHeaders : () -> Void = null;
    public var wait100Continue : () -> Void = null;
    public var wroteRequest : go._internal.net.http.httptrace.Httptrace_wroterequestinfo.WroteRequestInfo -> Void = null;
    public function new(?getConn:go.GoString -> Void, ?gotConn:go._internal.net.http.httptrace.Httptrace_gotconninfo.GotConnInfo -> Void, ?putIdleConn:go.Error -> Void, ?gotFirstResponseByte:() -> Void, ?got100Continue:() -> Void, ?got1xxResponse:(go.GoInt, go._internal.net.textproto.Textproto_mimeheader.MIMEHeader) -> go.Error, ?dNSStart:go._internal.net.http.httptrace.Httptrace_dnsstartinfo.DNSStartInfo -> Void, ?dNSDone:go._internal.net.http.httptrace.Httptrace_dnsdoneinfo.DNSDoneInfo -> Void, ?connectStart:(go.GoString, go.GoString) -> Void, ?connectDone:(go.GoString, go.GoString, go.Error) -> Void, ?tLSHandshakeStart:() -> Void, ?tLSHandshakeDone:(go._internal.crypto.tls.Tls_connectionstate.ConnectionState, go.Error) -> Void, ?wroteHeaderField:(go.GoString, go.Slice<go.GoString>) -> Void, ?wroteHeaders:() -> Void, ?wait100Continue:() -> Void, ?wroteRequest:go._internal.net.http.httptrace.Httptrace_wroterequestinfo.WroteRequestInfo -> Void) {
        if (getConn != null) this.getConn = getConn;
        if (gotConn != null) this.gotConn = gotConn;
        if (putIdleConn != null) this.putIdleConn = putIdleConn;
        if (gotFirstResponseByte != null) this.gotFirstResponseByte = gotFirstResponseByte;
        if (got100Continue != null) this.got100Continue = got100Continue;
        if (got1xxResponse != null) this.got1xxResponse = got1xxResponse;
        if (dNSStart != null) this.dNSStart = dNSStart;
        if (dNSDone != null) this.dNSDone = dNSDone;
        if (connectStart != null) this.connectStart = connectStart;
        if (connectDone != null) this.connectDone = connectDone;
        if (tLSHandshakeStart != null) this.tLSHandshakeStart = tLSHandshakeStart;
        if (tLSHandshakeDone != null) this.tLSHandshakeDone = tLSHandshakeDone;
        if (wroteHeaderField != null) this.wroteHeaderField = wroteHeaderField;
        if (wroteHeaders != null) this.wroteHeaders = wroteHeaders;
        if (wait100Continue != null) this.wait100Continue = wait100Continue;
        if (wroteRequest != null) this.wroteRequest = wroteRequest;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "getConn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "gotConn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_gotconninfodotgotconninfo.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_gotconninfodotGotConnInfo] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "putIdleConn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "gotFirstResponseByte", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "got100Continue", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "got1xxResponse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(int_kind), _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_mimeheaderdotmimeheader.__type__godot_internaldotnetdottextprotodotTextproto_mimeheaderdotMIMEHeader] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "dNSStart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_dnsstartinfodotdnsstartinfo.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_dnsstartinfodotDNSStartInfo] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "dNSDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_dnsdoneinfodotdnsdoneinfo.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_dnsdoneinfodotDNSDoneInfo] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "connectStart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "connectDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "tLSHandshakeStart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "tLSHandshakeDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "wroteHeaderField", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "wroteHeaders", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "wait100Continue", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "wroteRequest", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_wroterequestinfodotwroterequestinfo.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_wroterequestinfodotWroteRequestInfo] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new ClientTrace(
getConn,
gotConn,
putIdleConn,
gotFirstResponseByte,
got100Continue,
got1xxResponse,
dNSStart,
dNSDone,
connectStart,
connectDone,
tLSHandshakeStart,
tLSHandshakeDone,
wroteHeaderField,
wroteHeaders,
wait100Continue,
wroteRequest);
    }
}
