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
@:structInit @:using(go._internal.net.Net_t_sysdialer_static_extension.T_sysDialer_static_extension) @:using(go._internal.net.Net_t_sysdialer_static_extension.T_sysDialer_static_extension) class T_sysDialer {
    @:embedded
    public var dialer : go._internal.net.Net_dialer.Dialer = ({} : go._internal.net.Net_dialer.Dialer);
    public var _network : go.GoString = "";
    public var _address : go.GoString = "";
    public var _testHookDialTCP : (go._internal.context.Context_context.Context, go.GoString, go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) -> { var _0 : go.Ref<go._internal.net.Net_tcpconn.TCPConn>; var _1 : go.Error; } = null;
    public function new(?dialer:go._internal.net.Net_dialer.Dialer, ?_network:go.GoString, ?_address:go.GoString, ?_testHookDialTCP:(go._internal.context.Context_context.Context, go.GoString, go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) -> { var _0 : go.Ref<go._internal.net.Net_tcpconn.TCPConn>; var _1 : go.Error; }) {
        if (dialer != null) this.dialer = dialer;
        if (_network != null) this._network = _network;
        if (_address != null) this._address = _address;
        if (_testHookDialTCP != null) this._testHookDialTCP = _testHookDialTCP;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "dialer", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dialerdotdialer.__type__godot_internaldotnetdotNet_dialerdotDialer }, optional : false }, { name : "_network", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_address", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_testHookDialTCP", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })] }, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpconndottcpconn.__type__godot_internaldotnetdotNet_tcpconndotTCPConn }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public var dial(get, never) : (go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_dial():(go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:check32 this.dialer.dial;
    public var dialContext(get, never) : (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_dialContext():(go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:check32 this.dialer.dialContext;
    public var multipathTCP(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_multipathTCP():() -> Bool return @:check32 this.dialer.multipathTCP;
    public var setMultipathTCP(get, never) : Bool -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setMultipathTCP():Bool -> Void return @:check32 this.dialer.setMultipathTCP;
    public var _deadline(get, never) : (go._internal.context.Context_context.Context, go._internal.time.Time_time.Time) -> go._internal.time.Time_time.Time;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__deadline():(go._internal.context.Context_context.Context, go._internal.time.Time_time.Time) -> go._internal.time.Time_time.Time return @:check32 this.dialer._deadline;
    public var _dualStack(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__dualStack():() -> Bool return @:check32 this.dialer._dualStack;
    public var _fallbackDelay(get, never) : () -> go._internal.time.Time_duration.Duration;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__fallbackDelay():() -> go._internal.time.Time_duration.Duration return @:check32 this.dialer._fallbackDelay;
    public var _resolver(get, never) : () -> go.Ref<go._internal.net.Net_resolver.Resolver>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__resolver():() -> go.Ref<go._internal.net.Net_resolver.Resolver> return @:check32 this.dialer._resolver;
    public function __copy__() {
        return new T_sysDialer(dialer, _network, _address, _testHookDialTCP);
    }
}
