package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.net.Net_t__dialparallel___localname___dialresult_15967_static_extension.T__dialParallel___localname___dialResult_15967_static_extension) class T__dialParallel___localname___dialResult_15967 {
    @:embedded
    public var conn : go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
    @:embedded
    public var _error : go.Error = (null : go.Error);
    public var _primary : Bool = false;
    public var _done : Bool = false;
    public function new(?conn:go._internal.net.Net_conn.Conn, ?_error:go.Error, ?_primary:Bool, ?_done:Bool) {
        if (conn != null) this.conn = conn;
        if (_error != null) this._error = _error;
        if (_primary != null) this._primary = _primary;
        if (_done != null) this._done = _done;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "conn", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn }, optional : false }, { name : "_error", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_primary", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_done", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public var close(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    public function get_close():() -> go.Error return @:check31 (this.conn ?? throw "null pointer dereference").close;
    public var error(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    public function get_error():() -> go.GoString return @:check31 (this._error ?? throw "null pointer dereference").error;
    public var localAddr(get, never) : () -> go._internal.net.Net_addr.Addr;
    @:embedded
    @:embeddededffieldsffun
    public function get_localAddr():() -> go._internal.net.Net_addr.Addr return @:check31 (this.conn ?? throw "null pointer dereference").localAddr;
    public var read(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    public function get_read():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check31 (this.conn ?? throw "null pointer dereference").read;
    public var remoteAddr(get, never) : () -> go._internal.net.Net_addr.Addr;
    @:embedded
    @:embeddededffieldsffun
    public function get_remoteAddr():() -> go._internal.net.Net_addr.Addr return @:check31 (this.conn ?? throw "null pointer dereference").remoteAddr;
    public var setDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    public function get_setDeadline():go._internal.time.Time_time.Time -> go.Error return @:check31 (this.conn ?? throw "null pointer dereference").setDeadline;
    public var setReadDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    public function get_setReadDeadline():go._internal.time.Time_time.Time -> go.Error return @:check31 (this.conn ?? throw "null pointer dereference").setReadDeadline;
    public var setWriteDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    public function get_setWriteDeadline():go._internal.time.Time_time.Time -> go.Error return @:check31 (this.conn ?? throw "null pointer dereference").setWriteDeadline;
    public var write(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    public function get_write():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check31 (this.conn ?? throw "null pointer dereference").write;
    public function __copy__() {
        return new T__dialParallel___localname___dialResult_15967(conn, _error, _primary, _done);
    }
}
