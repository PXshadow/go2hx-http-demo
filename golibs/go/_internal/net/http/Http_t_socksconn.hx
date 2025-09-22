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
@:structInit @:using(go._internal.net.http.Http_t_socksconn_static_extension.T_socksConn_static_extension) @:using(go._internal.net.http.Http_t_socksconn_static_extension.T_socksConn_static_extension) class T_socksConn {
    @:embedded
    public var conn : go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
    public var _boundAddr : go._internal.net.Net_addr.Addr = (null : go._internal.net.Net_addr.Addr);
    public function new(?conn:go._internal.net.Net_conn.Conn, ?_boundAddr:go._internal.net.Net_addr.Addr) {
        if (conn != null) this.conn = conn;
        if (_boundAddr != null) this._boundAddr = _boundAddr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "conn", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn }, optional : false }, { name : "_boundAddr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr }, optional : false }])));
    public var close(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_close():() -> go.Error return @:check31 (this.conn ?? throw "null pointer dereference").close;
    public var localAddr(get, never) : () -> go._internal.net.Net_addr.Addr;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_localAddr():() -> go._internal.net.Net_addr.Addr return @:check31 (this.conn ?? throw "null pointer dereference").localAddr;
    public var read(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_read():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check31 (this.conn ?? throw "null pointer dereference").read;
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
    public var write(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_write():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check31 (this.conn ?? throw "null pointer dereference").write;
    public function __copy__() {
        return new T_socksConn(conn, _boundAddr);
    }
}
