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
function listenMulticastUDP(_network:go.GoString, _ifi:go.Ref<go._internal.net.Net_interface.Interface>, _gaddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L354"
        {
            final __value__ = _network;
            if (__value__ == (("udp" : go.GoString)) || __value__ == (("udp4" : go.GoString)) || __value__ == (("udp6" : go.GoString))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L357"
                return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("listen" : go.GoString), net : _network?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : _gaddr._opAddr(), err : go.Go.asInterface((_network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L359"
        if ((({
            final value = _gaddr;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr _gaddr ?? throw "null pointer dereference").iP == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L360"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("listen" : go.GoString), net : _network?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : _gaddr._opAddr(), err : go._internal.net.Net__errmissingaddress._errMissingAddress } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var _sl = (go.Go.setRef(({ _network : _network?.__copy__(), _address : (_gaddr.string() : go.GoString)?.__copy__() } : go._internal.net.Net_t_syslistener.T_sysListener), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_syslistenerdott_syslistener.__type__godot_internaldotnetdotNet_t_syslistenerdotT_sysListener })) : go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>);
        var __tmp__ = _sl._listenMulticastUDP(go._internal.context.Context_background.background(), _ifi, _gaddr), _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L364"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L365"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("listen" : go.GoString), net : _network?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : _gaddr._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L367"
        return { _0 : _c, _1 : (null : go.Error) };
    }
