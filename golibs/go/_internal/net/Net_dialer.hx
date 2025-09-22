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
@:structInit @:using(go._internal.net.Net_dialer_static_extension.Dialer_static_extension) @:using(go._internal.net.Net_dialer_static_extension.Dialer_static_extension) class Dialer {
    public var timeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var deadline : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var localAddr : go._internal.net.Net_addr.Addr = (null : go._internal.net.Net_addr.Addr);
    public var dualStack : Bool = false;
    public var fallbackDelay : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var keepAlive : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var resolver : go.Ref<go._internal.net.Net_resolver.Resolver> = (null : go.Ref<go._internal.net.Net_resolver.Resolver>);
    public var cancel : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var control : (go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error = null;
    public var controlContext : (go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error = null;
    public var _mptcpStatus : go._internal.net.Net_t_mptcpstatus.T_mptcpStatus = ((0 : go.GoUInt8) : go._internal.net.Net_t_mptcpstatus.T_mptcpStatus);
    public function new(?timeout:go._internal.time.Time_duration.Duration, ?deadline:go._internal.time.Time_time.Time, ?localAddr:go._internal.net.Net_addr.Addr, ?dualStack:Bool, ?fallbackDelay:go._internal.time.Time_duration.Duration, ?keepAlive:go._internal.time.Time_duration.Duration, ?resolver:go.Ref<go._internal.net.Net_resolver.Resolver>, ?cancel:go.Chan<{ }>, ?control:(go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error, ?controlContext:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error, ?_mptcpStatus:go._internal.net.Net_t_mptcpstatus.T_mptcpStatus) {
        if (timeout != null) this.timeout = timeout;
        if (deadline != null) this.deadline = deadline;
        if (localAddr != null) this.localAddr = localAddr;
        if (dualStack != null) this.dualStack = dualStack;
        if (fallbackDelay != null) this.fallbackDelay = fallbackDelay;
        if (keepAlive != null) this.keepAlive = keepAlive;
        if (resolver != null) this.resolver = resolver;
        if (cancel != null) this.cancel = cancel;
        if (control != null) this.control = control;
        if (controlContext != null) this.controlContext = controlContext;
        if (_mptcpStatus != null) this._mptcpStatus = _mptcpStatus;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "timeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "deadline", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "localAddr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr }, optional : false },
{ name : "dualStack", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "fallbackDelay", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "keepAlive", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "resolver", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_resolverdotresolver.__type__godot_internaldotnetdotNet_resolverdotResolver }) }, optional : false },
{ name : "cancel", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "control", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_rawconndotrawconn.__type__godot_internaldotsyscalldotSyscall_rawconndotRawConn] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "controlContext", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_rawconndotrawconn.__type__godot_internaldotsyscalldotSyscall_rawconndotRawConn] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_mptcpStatus", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_mptcpstatusdott_mptcpstatus.__type__godot_internaldotnetdotNet_t_mptcpstatusdotT_mptcpStatus }, optional : false }])));
    public function __copy__() {
        return new Dialer(
timeout,
deadline,
localAddr,
dualStack,
fallbackDelay,
keepAlive,
resolver,
cancel,
control,
controlContext,
_mptcpStatus);
    }
}
