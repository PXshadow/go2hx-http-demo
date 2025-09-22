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
@:structInit @:using(go._internal.net.Net_t_syslistener_static_extension.T_sysListener_static_extension) @:using(go._internal.net.Net_t_syslistener_static_extension.T_sysListener_static_extension) class T_sysListener {
    @:embedded
    public var listenConfig : go._internal.net.Net_listenconfig.ListenConfig = ({} : go._internal.net.Net_listenconfig.ListenConfig);
    public var _network : go.GoString = "";
    public var _address : go.GoString = "";
    public function new(?listenConfig:go._internal.net.Net_listenconfig.ListenConfig, ?_network:go.GoString, ?_address:go.GoString) {
        if (listenConfig != null) this.listenConfig = listenConfig;
        if (_network != null) this._network = _network;
        if (_address != null) this._address = _address;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "listenConfig", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_listenconfigdotlistenconfig.__type__godot_internaldotnetdotNet_listenconfigdotListenConfig }, optional : false }, { name : "_network", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_address", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public var listen(get, never) : (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_listener.Listener; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_listen():(go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_listener.Listener; var _1 : go.Error; } return @:check32 this.listenConfig.listen;
    public var listenPacket(get, never) : (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_listenPacket():(go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; } return @:check32 this.listenConfig.listenPacket;
    public var multipathTCP(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_multipathTCP():() -> Bool return @:check32 this.listenConfig.multipathTCP;
    public var setMultipathTCP(get, never) : Bool -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setMultipathTCP():Bool -> Void return @:check32 this.listenConfig.setMultipathTCP;
    public function __copy__() {
        return new T_sysListener(listenConfig, _network, _address);
    }
}
