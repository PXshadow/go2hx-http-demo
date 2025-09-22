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
@:structInit @:using(go._internal.net.Net_listenconfig_static_extension.ListenConfig_static_extension) @:using(go._internal.net.Net_listenconfig_static_extension.ListenConfig_static_extension) class ListenConfig {
    public var control : (go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error = null;
    public var keepAlive : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var _mptcpStatus : go._internal.net.Net_t_mptcpstatus.T_mptcpStatus = ((0 : go.GoUInt8) : go._internal.net.Net_t_mptcpstatus.T_mptcpStatus);
    public function new(?control:(go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error, ?keepAlive:go._internal.time.Time_duration.Duration, ?_mptcpStatus:go._internal.net.Net_t_mptcpstatus.T_mptcpStatus) {
        if (control != null) this.control = control;
        if (keepAlive != null) this.keepAlive = keepAlive;
        if (_mptcpStatus != null) this._mptcpStatus = _mptcpStatus;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "control", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_rawconndotrawconn.__type__godot_internaldotsyscalldotSyscall_rawconndotRawConn] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "keepAlive", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false }, { name : "_mptcpStatus", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_mptcpstatusdott_mptcpstatus.__type__godot_internaldotnetdotNet_t_mptcpstatusdotT_mptcpStatus }, optional : false }])));
    public function __copy__() {
        return new ListenConfig(control, keepAlive, _mptcpStatus);
    }
}
