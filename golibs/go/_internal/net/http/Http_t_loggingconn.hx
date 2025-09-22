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
@:structInit @:using(go._internal.net.http.Http_t_loggingconn_static_extension.T_loggingConn_static_extension) @:using(go._internal.net.http.Http_t_loggingconn_static_extension.T_loggingConn_static_extension) class T_loggingConn {
    public var _name : go.GoString = "";
    @:embedded
    public var conn : go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
    public function new(?_name:go.GoString, ?conn:go._internal.net.Net_conn.Conn) {
        if (_name != null) this._name = _name;
        if (conn != null) this.conn = conn;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "conn", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn }, optional : false }])));
    public var localAddr(get, never) : () -> go._internal.net.Net_addr.Addr;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_localAddr():() -> go._internal.net.Net_addr.Addr return @:check31 (this.conn ?? throw "null pointer dereference").localAddr;
    public var remoteAddr(get, never) : () -> go._internal.net.Net_addr.Addr;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_remoteAddr():() -> go._internal.net.Net_addr.Addr return @:check31 (this.conn ?? throw "null pointer dereference").remoteAddr;
    public var setDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setDeadline():go._internal.time.Time_time.Time -> go.Error return @:check31 (this.conn ?? throw "null pointer dereference").setDeadline;
    public var setReadDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setReadDeadline():go._internal.time.Time_time.Time -> go.Error return @:check31 (this.conn ?? throw "null pointer dereference").setReadDeadline;
    public var setWriteDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setWriteDeadline():go._internal.time.Time_time.Time -> go.Error return @:check31 (this.conn ?? throw "null pointer dereference").setWriteDeadline;
    public function __copy__() {
        return new T_loggingConn(_name, conn);
    }
}
