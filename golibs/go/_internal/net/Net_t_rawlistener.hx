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
@:structInit @:using(go._internal.net.Net_t_rawlistener_static_extension.T_rawListener_static_extension) @:using(go._internal.net.Net_t_rawlistener_static_extension.T_rawListener_static_extension) class T_rawListener {
    @:embedded
    public var _rawConn : go._internal.net.Net_t_rawconn.T_rawConn = ({} : go._internal.net.Net_t_rawconn.T_rawConn);
    public function new(?_rawConn:go._internal.net.Net_t_rawconn.T_rawConn) {
        if (_rawConn != null) this._rawConn = _rawConn;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_rawConn", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_rawconndott_rawconn.__type__godot_internaldotnetdotNet_t_rawconndotT_rawConn }, optional : false }])));
    public var control(get, never) : (go.GoUIntptr -> Void) -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_control():(go.GoUIntptr -> Void) -> go.Error return @:check32 this._rawConn.control;
    public var pollFD(get, never) : () -> go.Ref<go._internal.internal.poll.Poll_fd.FD>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_pollFD():() -> go.Ref<go._internal.internal.poll.Poll_fd.FD> return @:check32 this._rawConn.pollFD;
    public var _ok(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__ok():() -> Bool return @:check32 this._rawConn._ok;
    public function __copy__() {
        return new T_rawListener(_rawConn);
    }
}
