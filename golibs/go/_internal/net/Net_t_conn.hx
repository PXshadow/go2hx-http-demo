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
@:structInit @:using(go._internal.net.Net_t_conn_static_extension.T_conn_static_extension) @:using(go._internal.net.Net_t_conn_static_extension.T_conn_static_extension) class T_conn {
    public var _fd : go.Ref<go._internal.net.Net_t_netfd.T_netFD> = (null : go.Ref<go._internal.net.Net_t_netfd.T_netFD>);
    public var _ok = () -> true;
    public function new(?_fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD>, ?_ok) {
        if (_fd != null) this._fd = _fd;
        if (_ok != null) this._ok = _ok;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_fd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD }) }, optional : false }])));
    public function __copy__() {
        return new T_conn(_fd, _ok);
    }
}
