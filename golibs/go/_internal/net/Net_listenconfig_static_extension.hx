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
@:keep @:allow(go._internal.net.Net.ListenConfig_asInterface) class ListenConfig_static_extension {
    @:keep
    @:tdfield
    static public function listenPacket( _lc:go.Ref<go._internal.net.Net_listenconfig.ListenConfig>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; } {
        @:recv var _lc:go.Ref<go._internal.net.Net_listenconfig.ListenConfig> = _lc;
        var __tmp__ = go._internal.net.Net_defaultresolver.defaultResolver._resolveAddrList(_ctx, ("listen" : go.GoString), _network?.__copy__(), _address?.__copy__(), (null : go._internal.net.Net_addr.Addr)), _addrs:go._internal.net.Net_t_addrlist.T_addrList = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L751"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L752"
            return { _0 : (null : go._internal.net.Net_packetconn.PacketConn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("listen" : go.GoString), net : _network?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (null : go._internal.net.Net_addr.Addr), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var _sl = (go.Go.setRef(({ listenConfig : (_lc : go._internal.net.Net_listenconfig.ListenConfig)?.__copy__(), _network : _network?.__copy__(), _address : _address?.__copy__() } : go._internal.net.Net_t_syslistener.T_sysListener), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_syslistenerdott_syslistener.__type__godot_internaldotnetdotNet_t_syslistenerdotT_sysListener })) : go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>);
        var _c:go._internal.net.Net_packetconn.PacketConn = (null : go._internal.net.Net_packetconn.PacketConn);
        var _la = (_addrs._first(go._internal.net.Net__isipv4._isIPv4) : go._internal.net.Net_addr.Addr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L761"
        {
            final __type__ = _la;
            if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }))) {
                var _la:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__().value);
                {
                    var __tmp__ = _sl._listenUDP(_ctx, _la);
                    _c = go.Go.asInterface(@:tmpset0 __tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpconndotudpconn.__type__godot_internaldotnetdotNet_udpconndotUDPConn }));
                    _err = @:tmpset0 __tmp__._1;
                };
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }))) {
                var _la:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : __type__.__underlying__().value);
                {
                    var __tmp__ = _sl._listenIP(_ctx, _la);
                    _c = go.Go.asInterface(@:tmpset0 __tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipconndotipconn.__type__godot_internaldotnetdotNet_ipconndotIPConn }));
                    _err = @:tmpset0 __tmp__._1;
                };
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr }))) {
                var _la:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>) : __type__.__underlying__().value);
                {
                    var __tmp__ = _sl._listenUnixgram(_ctx, _la);
                    _c = go.Go.asInterface(@:tmpset0 __tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixconndotunixconn.__type__godot_internaldotnetdotNet_unixconndotUnixConn }));
                    _err = @:tmpset0 __tmp__._1;
                };
            } else {
                var _la:go._internal.net.Net_addr.Addr = __type__ == null ? (null : go._internal.net.Net_addr.Addr) : cast __type__;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L769"
                return { _0 : (null : go._internal.net.Net_packetconn.PacketConn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("listen" : go.GoString), net : (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : _la, err : go.Go.asInterface((go.Go.setRef(({ err : ("unexpected address type" : go.GoString), addr : _address?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L771"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L772"
            return { _0 : (null : go._internal.net.Net_packetconn.PacketConn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("listen" : go.GoString), net : (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : _la, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L774"
        return { _0 : _c, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function listen( _lc:go.Ref<go._internal.net.Net_listenconfig.ListenConfig>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_listener.Listener; var _1 : go.Error; } {
        @:recv var _lc:go.Ref<go._internal.net.Net_listenconfig.ListenConfig> = _lc;
        var __tmp__ = go._internal.net.Net_defaultresolver.defaultResolver._resolveAddrList(_ctx, ("listen" : go.GoString), _network?.__copy__(), _address?.__copy__(), (null : go._internal.net.Net_addr.Addr)), _addrs:go._internal.net.Net_t_addrlist.T_addrList = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L717"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L718"
            return { _0 : (null : go._internal.net.Net_listener.Listener), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("listen" : go.GoString), net : _network?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (null : go._internal.net.Net_addr.Addr), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var _sl = (go.Go.setRef(({ listenConfig : (_lc : go._internal.net.Net_listenconfig.ListenConfig)?.__copy__(), _network : _network?.__copy__(), _address : _address?.__copy__() } : go._internal.net.Net_t_syslistener.T_sysListener), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_syslistenerdott_syslistener.__type__godot_internaldotnetdotNet_t_syslistenerdotT_sysListener })) : go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>);
        var _l:go._internal.net.Net_listener.Listener = (null : go._internal.net.Net_listener.Listener);
        var _la = (_addrs._first(go._internal.net.Net__isipv4._isIPv4) : go._internal.net.Net_addr.Addr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L727"
        {
            final __type__ = _la;
            if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }))) {
                var _la:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L729"
                if (_sl.multipathTCP()) {
                    {
                        var __tmp__ = _sl._listenMPTCP(_ctx, _la);
                        _l = go.Go.asInterface(@:tmpset0 __tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcplistenerdottcplistener.__type__godot_internaldotnetdotNet_tcplistenerdotTCPListener }));
                        _err = @:tmpset0 __tmp__._1;
                    };
                } else {
                    {
                        var __tmp__ = _sl._listenTCP(_ctx, _la);
                        _l = go.Go.asInterface(@:tmpset0 __tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcplistenerdottcplistener.__type__godot_internaldotnetdotNet_tcplistenerdotTCPListener }));
                        _err = @:tmpset0 __tmp__._1;
                    };
                };
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr }))) {
                var _la:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>) : __type__.__underlying__().value);
                {
                    var __tmp__ = _sl._listenUnix(_ctx, _la);
                    _l = go.Go.asInterface(@:tmpset0 __tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixlistenerdotunixlistener.__type__godot_internaldotnetdotNet_unixlistenerdotUnixListener }));
                    _err = @:tmpset0 __tmp__._1;
                };
            } else {
                var _la:go._internal.net.Net_addr.Addr = __type__ == null ? (null : go._internal.net.Net_addr.Addr) : cast __type__;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L737"
                return { _0 : (null : go._internal.net.Net_listener.Listener), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("listen" : go.GoString), net : (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : _la, err : go.Go.asInterface((go.Go.setRef(({ err : ("unexpected address type" : go.GoString), addr : _address?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L739"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L740"
            return { _0 : (null : go._internal.net.Net_listener.Listener), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("listen" : go.GoString), net : (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : _la, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L742"
        return { _0 : _l, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function setMultipathTCP( _lc:go.Ref<go._internal.net.Net_listenconfig.ListenConfig>, _use:Bool):Void {
        @:recv var _lc:go.Ref<go._internal.net.Net_listenconfig.ListenConfig> = _lc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L708"
        (go.Go.pointer((@:checkr _lc ?? throw "null pointer dereference")._mptcpStatus) : go._internal.net.Net_t_mptcpstatuspointer.T_mptcpStatusPointer)._set(_use);
    }
    @:keep
    @:tdfield
    static public function multipathTCP( _lc:go.Ref<go._internal.net.Net_listenconfig.ListenConfig>):Bool {
        @:recv var _lc:go.Ref<go._internal.net.Net_listenconfig.ListenConfig> = _lc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L698"
        return (go.Go.pointer((@:checkr _lc ?? throw "null pointer dereference")._mptcpStatus) : go._internal.net.Net_t_mptcpstatuspointer.T_mptcpStatusPointer)._get();
    }
}
