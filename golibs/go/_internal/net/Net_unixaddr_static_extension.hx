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
@:keep @:allow(go._internal.net.Net.UnixAddr_asInterface) class UnixAddr_static_extension {
    @:keep
    @:tdfield
    static public function _toLocal( _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>, _net:go.GoString):go._internal.net.Net_t_sockaddr.T_sockaddr {
        @:recv var _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L98"
        return go.Go.asInterface(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr }));
    }
    @:keep
    @:tdfield
    static public function _sockaddr( _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>, _family:go.GoInt):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } {
        @:recv var _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L91"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L92"
            return { _0 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L94"
        return { _0 : new go.AnyInterface(go.Go.asInterface((go.Go.setRef(({ name : (@:checkr _a ?? throw "null pointer dereference").name?.__copy__() } : go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix })) : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix }))), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _family( _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):go.GoInt {
        @:recv var _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L87"
        return (1 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _opAddr( _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):go._internal.net.Net_addr.Addr {
        @:recv var _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L45"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L46"
            return (null : go._internal.net.Net_addr.Addr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L48"
        return go.Go.asInterface(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr }));
    }
    @:keep
    @:tdfield
    static public function _isWildcard( _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):Bool {
        @:recv var _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L41"
        return (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr _a ?? throw "null pointer dereference").name == (go.Go.str() : go.GoString)) : Bool);
    }
    @:keep
    @:tdfield
    static public function string( _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L34"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L35"
            return ("<nil>" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L37"
        return (@:checkr _a ?? throw "null pointer dereference").name?.__copy__();
    }
    @:keep
    @:tdfield
    static public function network( _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L30"
        return (@:checkr _a ?? throw "null pointer dereference").net?.__copy__();
    }
}
