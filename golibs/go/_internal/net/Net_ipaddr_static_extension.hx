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
@:keep @:allow(go._internal.net.Net.IPAddr_asInterface) class IPAddr_static_extension {
    @:keep
    @:tdfield
    static public function _toLocal( _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr>, _net:go.GoString):go._internal.net.Net_t_sockaddr.T_sockaddr {
        @:recv var _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L42"
        return go.Go.asInterface((go.Go.setRef((new go._internal.net.Net_ipaddr.IPAddr(go._internal.net.Net__loopbackip._loopbackIP(_net?.__copy__()), (@:checkr _a ?? throw "null pointer dereference").zone?.__copy__()) : go._internal.net.Net_ipaddr.IPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }));
    }
    @:keep
    @:tdfield
    static public function _sockaddr( _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr>, _family:go.GoInt):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } {
        @:recv var _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L35"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L36"
            return { _0 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L38"
        return go._internal.net.Net__iptosockaddr._ipToSockaddr(_family, (@:checkr _a ?? throw "null pointer dereference").iP, (0 : go.GoInt), (@:checkr _a ?? throw "null pointer dereference").zone?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _family( _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):go.GoInt {
        @:recv var _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L25"
        if ((({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        }) || (((@:checkr _a ?? throw "null pointer dereference").iP.length) <= (4 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L26"
            return (2 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L28"
        if ((@:checkr _a ?? throw "null pointer dereference").iP.to4() != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L29"
            return (2 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L31"
        return (3 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _opAddr( _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):go._internal.net.Net_addr.Addr {
        @:recv var _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L58"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L59"
            return (null : go._internal.net.Net_addr.Addr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L61"
        return go.Go.asInterface(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }));
    }
    @:keep
    @:tdfield
    static public function _isWildcard( _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):Bool {
        @:recv var _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L51"
        if ((({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr _a ?? throw "null pointer dereference").iP == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L52"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L54"
        return (@:checkr _a ?? throw "null pointer dereference").iP.isUnspecified();
    }
    @:keep
    @:tdfield
    static public function string( _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L40"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L41"
            return ("<nil>" : go.GoString);
        };
        var _ip = (go._internal.net.Net__ipemptystring._ipEmptyString((@:checkr _a ?? throw "null pointer dereference").iP)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L44"
        if ((@:checkr _a ?? throw "null pointer dereference").zone != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L45"
            return ((_ip + ("%" : go.GoString)?.__copy__() : go.GoString) + (@:checkr _a ?? throw "null pointer dereference").zone?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L47"
        return _ip?.__copy__();
    }
    @:keep
    @:tdfield
    static public function network( _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L37"
        return ("ip" : go.GoString);
    }
}
