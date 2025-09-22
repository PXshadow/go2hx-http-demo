package go._internal.net.http;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.time.Time;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.syscall.js.Js;
import go._internal.internal.godebug.Godebug;
import go._internal.net.http.internal.Internal;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.log.Log;
import go._internal.fmt.Fmt;
import go._internal.context.Context;
import go._internal.encoding.base64.Base64;
import go._internal.net.http.internal.ascii.Ascii;
import go._internal.net.textproto.Textproto;
import go._internal.strconv.Strconv;
import go._internal.net.Net;
import go._internal.io.fs.Fs;
import go._internal.sort.Sort;
import go._internal.mime.Mime;
import go._internal.path.filepath.Filepath;
import go._internal.mime.multipart.Multipart;
import go._internal.path.Path;
import go._internal.encoding.binary.Binary;
import go._internal.runtime.Runtime;
import go._internal.bytes.Bytes;
import _internal.golangdotorg.x.net.http.httpguts.Httpguts;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.net.http.httptrace.Httptrace;
import go._internal.net.url.Url;
import _internal.golangdotorg.x.net.http.httpproxy.Httpproxy;
import _internal.golangdotorg.x.net.http2.hpack.Hpack;
import go._internal.sync.atomic_.Atomic_;
import go._internal.math.rand.Rand;
import go._internal.sync.Sync;
import go._internal.compress.gzip.Gzip;
import go._internal.crypto.tls.Tls;
import go._internal.container.list.List;
import go._internal.internal.safefilepath.Safefilepath;
@:structInit @:using(go._internal.net.http.Http_t_socksdialer_static_extension.T_socksDialer_static_extension) @:using(go._internal.net.http.Http_t_socksdialer_static_extension.T_socksDialer_static_extension) class T_socksDialer {
    public var _cmd : go._internal.net.http.Http_t_sockscommand.T_socksCommand = ((0 : go.GoInt) : go._internal.net.http.Http_t_sockscommand.T_socksCommand);
    public var _proxyNetwork : go.GoString = "";
    public var _proxyAddress : go.GoString = "";
    public var proxyDial : (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } = null;
    public var authMethods : go.Slice<go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod> = (null : go.Slice<go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod>);
    public var authenticate : (go._internal.context.Context_context.Context, go._internal.io.Io_readwriter.ReadWriter, go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod) -> go.Error = null;
    public function new(?_cmd:go._internal.net.http.Http_t_sockscommand.T_socksCommand, ?_proxyNetwork:go.GoString, ?_proxyAddress:go.GoString, ?proxyDial:(go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; }, ?authMethods:go.Slice<go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod>, ?authenticate:(go._internal.context.Context_context.Context, go._internal.io.Io_readwriter.ReadWriter, go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod) -> go.Error) {
        if (_cmd != null) this._cmd = _cmd;
        if (_proxyNetwork != null) this._proxyNetwork = _proxyNetwork;
        if (_proxyAddress != null) this._proxyAddress = _proxyAddress;
        if (proxyDial != null) this.proxyDial = proxyDial;
        if (authMethods != null) this.authMethods = authMethods;
        if (authenticate != null) this.authenticate = authenticate;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_cmd", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_sockscommanddott_sockscommand.__type__godot_internaldotnetdothttpdotHttp_t_sockscommanddotT_socksCommand }, optional : false }, { name : "_proxyNetwork", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_proxyAddress", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "proxyDial", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "authMethods", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksauthmethoddott_socksauthmethod.__type__godot_internaldotnetdothttpdotHttp_t_socksauthmethoddotT_socksAuthMethod }) }, optional : false }, { name : "authenticate", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, _internal.gotype.Gotype___type__godot_internaldotiodotio_readwriterdotreadwriter.__type__godot_internaldotiodotIo_readwriterdotReadWriter, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksauthmethoddott_socksauthmethod.__type__godot_internaldotnetdothttpdotHttp_t_socksauthmethoddotT_socksAuthMethod] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_socksDialer(_cmd, _proxyNetwork, _proxyAddress, proxyDial, authMethods, authenticate);
    }
}
