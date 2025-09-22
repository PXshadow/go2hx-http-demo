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
@:structInit @:using(go._internal.net.http.Http_t_oncecloselistener_static_extension.T_onceCloseListener_static_extension) @:using(go._internal.net.http.Http_t_oncecloselistener_static_extension.T_onceCloseListener_static_extension) class T_onceCloseListener {
    @:embedded
    public var listener : go._internal.net.Net_listener.Listener = (null : go._internal.net.Net_listener.Listener);
    public var _once : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _closeErr : go.Error = (null : go.Error);
    public function new(?listener:go._internal.net.Net_listener.Listener, ?_once:go._internal.sync.Sync_once.Once, ?_closeErr:go.Error) {
        if (listener != null) this.listener = listener;
        if (_once != null) this._once = _once;
        if (_closeErr != null) this._closeErr = _closeErr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "listener", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_listenerdotlistener.__type__godot_internaldotnetdotNet_listenerdotListener }, optional : false }, { name : "_once", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }, { name : "_closeErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public var accept(get, never) : () -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_accept():() -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:check31 (this.listener ?? throw "null pointer dereference").accept;
    public var addr(get, never) : () -> go._internal.net.Net_addr.Addr;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_addr():() -> go._internal.net.Net_addr.Addr return @:check31 (this.listener ?? throw "null pointer dereference").addr;
    public function __copy__() {
        return new T_onceCloseListener(listener, _once, _closeErr);
    }
}
