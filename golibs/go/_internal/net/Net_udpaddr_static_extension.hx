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
@:keep @:allow(go._internal.net.Net.UDPAddr_asInterface) class UDPAddr_static_extension {
    @:keep
    @:tdfield
    static public function _toLocal( _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>, _net:go.GoString):go._internal.net.Net_t_sockaddr.T_sockaddr {
        @:recv var _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L43"
        return go.Go.asInterface((go.Go.setRef((new go._internal.net.Net_udpaddr.UDPAddr(go._internal.net.Net__loopbackip._loopbackIP(_net?.__copy__()), (@:checkr _a ?? throw "null pointer dereference").port, (@:checkr _a ?? throw "null pointer dereference").zone?.__copy__()) : go._internal.net.Net_udpaddr.UDPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })) : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }));
    }
    @:keep
    @:tdfield
    static public function _sockaddr( _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>, _family:go.GoInt):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } {
        @:recv var _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L36"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L37"
            return { _0 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L39"
        return go._internal.net.Net__iptosockaddr._ipToSockaddr(_family, (@:checkr _a ?? throw "null pointer dereference").iP, (@:checkr _a ?? throw "null pointer dereference").port, (@:checkr _a ?? throw "null pointer dereference").zone?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _family( _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):go.GoInt {
        @:recv var _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L26"
        if ((({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        }) || (((@:checkr _a ?? throw "null pointer dereference").iP.length) <= (4 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L27"
            return (2 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L29"
        if ((@:checkr _a ?? throw "null pointer dereference").iP.to4() != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L30"
            return (2 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L32"
        return (3 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _opAddr( _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):go._internal.net.Net_addr.Addr {
        @:recv var _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L66"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L67"
            return (null : go._internal.net.Net_addr.Addr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L69"
        return go.Go.asInterface(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }));
    }
    @:keep
    @:tdfield
    static public function _isWildcard( _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):Bool {
        @:recv var _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L59"
        if ((({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr _a ?? throw "null pointer dereference").iP == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L60"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L62"
        return (@:checkr _a ?? throw "null pointer dereference").iP.isUnspecified();
    }
    @:keep
    @:tdfield
    static public function string( _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L48"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L49"
            return ("<nil>" : go.GoString);
        };
        var _ip = (go._internal.net.Net__ipemptystring._ipEmptyString((@:checkr _a ?? throw "null pointer dereference").iP)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L52"
        if ((@:checkr _a ?? throw "null pointer dereference").zone != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L53"
            return go._internal.net.Net_joinhostport.joinHostPort(((_ip + ("%" : go.GoString)?.__copy__() : go.GoString) + (@:checkr _a ?? throw "null pointer dereference").zone?.__copy__() : go.GoString)?.__copy__(), go._internal.internal.itoa.Itoa_itoa.itoa((@:checkr _a ?? throw "null pointer dereference").port)?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L55"
        return go._internal.net.Net_joinhostport.joinHostPort(_ip?.__copy__(), go._internal.internal.itoa.Itoa_itoa.itoa((@:checkr _a ?? throw "null pointer dereference").port)?.__copy__())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function network( _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L45"
        return ("udp" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function addrPort( _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):go._internal.net.netip.Netip_addrport.AddrPort {
        @:recv var _a:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L36"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L37"
            return (new go._internal.net.netip.Netip_addrport.AddrPort() : go._internal.net.netip.Netip_addrport.AddrPort);
        };
        var __tmp__ = go._internal.net.netip.Netip_addrfromslice.addrFromSlice((@:checkr _a ?? throw "null pointer dereference").iP), _na:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, __3:Bool = __tmp__._1;
        _na = _na.withZone((@:checkr _a ?? throw "null pointer dereference").zone?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L41"
        return go._internal.net.netip.Netip_addrportfrom.addrPortFrom(_na?.__copy__(), ((@:checkr _a ?? throw "null pointer dereference").port : go.GoUInt16))?.__copy__();
    }
}
