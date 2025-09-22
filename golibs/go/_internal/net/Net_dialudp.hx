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
function dialUDP(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>, _raddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L291"
        {
            final __value__ = _network;
            if (__value__ == (("udp" : go.GoString)) || __value__ == (("udp4" : go.GoString)) || __value__ == (("udp6" : go.GoString))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L294"
                return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("dial" : go.GoString), net : _network?.__copy__(), source : _laddr._opAddr(), addr : _raddr._opAddr(), err : go.Go.asInterface((_network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L296"
        if (({
            final value = _raddr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L297"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("dial" : go.GoString), net : _network?.__copy__(), source : _laddr._opAddr(), addr : (null : go._internal.net.Net_addr.Addr), err : go._internal.net.Net__errmissingaddress._errMissingAddress } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var _sd = (go.Go.setRef(({ _network : _network?.__copy__(), _address : (_raddr.string() : go.GoString)?.__copy__() } : go._internal.net.Net_t_sysdialer.T_sysDialer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_sysdialerdott_sysdialer.__type__godot_internaldotnetdotNet_t_sysdialerdotT_sysDialer })) : go.Ref<go._internal.net.Net_t_sysdialer.T_sysDialer>);
        var __tmp__ = _sd._dialUDP(go._internal.context.Context_background.background(), _laddr, _raddr), _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L301"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L302"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("dial" : go.GoString), net : _network?.__copy__(), source : _laddr._opAddr(), addr : _raddr._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L304"
        return { _0 : _c, _1 : (null : go.Error) };
    }
