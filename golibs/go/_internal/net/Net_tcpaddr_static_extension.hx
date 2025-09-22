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
@:keep @:allow(go._internal.net.Net.TCPAddr_asInterface) class TCPAddr_static_extension {
    @:keep
    @:tdfield
    static public function _toLocal( _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _net:go.GoString):go._internal.net.Net_t_sockaddr.T_sockaddr {
        @:recv var _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L44"
        return go.Go.asInterface((go.Go.setRef((new go._internal.net.Net_tcpaddr.TCPAddr(go._internal.net.Net__loopbackip._loopbackIP(_net?.__copy__()), (@:checkr _a ?? throw "null pointer dereference").port, (@:checkr _a ?? throw "null pointer dereference").zone?.__copy__()) : go._internal.net.Net_tcpaddr.TCPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })) : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }));
    }
    @:keep
    @:tdfield
    static public function _sockaddr( _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _family:go.GoInt):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } {
        @:recv var _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L37"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L38"
            return { _0 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L40"
        return go._internal.net.Net__iptosockaddr._ipToSockaddr(_family, (@:checkr _a ?? throw "null pointer dereference").iP, (@:checkr _a ?? throw "null pointer dereference").port, (@:checkr _a ?? throw "null pointer dereference").zone?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _family( _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):go.GoInt {
        @:recv var _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L27"
        if ((({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        }) || (((@:checkr _a ?? throw "null pointer dereference").iP.length) <= (4 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L28"
            return (2 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L30"
        if ((@:checkr _a ?? throw "null pointer dereference").iP.to4() != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L31"
            return (2 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L33"
        return (3 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _opAddr( _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):go._internal.net.Net_addr.Addr {
        @:recv var _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L63"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L64"
            return (null : go._internal.net.Net_addr.Addr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L66"
        return go.Go.asInterface(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }));
    }
    @:keep
    @:tdfield
    static public function _isWildcard( _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):Bool {
        @:recv var _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L56"
        if ((({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr _a ?? throw "null pointer dereference").iP == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L57"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L59"
        return (@:checkr _a ?? throw "null pointer dereference").iP.isUnspecified();
    }
    @:keep
    @:tdfield
    static public function string( _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L45"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L46"
            return ("<nil>" : go.GoString);
        };
        var _ip = (go._internal.net.Net__ipemptystring._ipEmptyString((@:checkr _a ?? throw "null pointer dereference").iP)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L49"
        if ((@:checkr _a ?? throw "null pointer dereference").zone != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L50"
            return go._internal.net.Net_joinhostport.joinHostPort(((_ip + ("%" : go.GoString)?.__copy__() : go.GoString) + (@:checkr _a ?? throw "null pointer dereference").zone?.__copy__() : go.GoString)?.__copy__(), go._internal.internal.itoa.Itoa_itoa.itoa((@:checkr _a ?? throw "null pointer dereference").port)?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L52"
        return go._internal.net.Net_joinhostport.joinHostPort(_ip?.__copy__(), go._internal.internal.itoa.Itoa_itoa.itoa((@:checkr _a ?? throw "null pointer dereference").port)?.__copy__())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function network( _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L42"
        return ("tcp" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function addrPort( _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):go._internal.net.netip.Netip_addrport.AddrPort {
        @:recv var _a:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L33"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L34"
            return (new go._internal.net.netip.Netip_addrport.AddrPort() : go._internal.net.netip.Netip_addrport.AddrPort);
        };
        var __tmp__ = go._internal.net.netip.Netip_addrfromslice.addrFromSlice((@:checkr _a ?? throw "null pointer dereference").iP), _na:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, __3:Bool = __tmp__._1;
        _na = _na.withZone((@:checkr _a ?? throw "null pointer dereference").zone?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L38"
        return go._internal.net.netip.Netip_addrportfrom.addrPortFrom(_na?.__copy__(), ((@:checkr _a ?? throw "null pointer dereference").port : go.GoUInt16))?.__copy__();
    }
}
