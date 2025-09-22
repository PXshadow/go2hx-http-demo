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
function _sockaddrToIP(_sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):go._internal.net.Net_addr.Addr {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L15"
        {
            final __type__ = _sa;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 }))) {
                var _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4> = __type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L17"
                return go.Go.asInterface((go.Go.setRef(({ iP : ((@:checkr _sa ?? throw "null pointer dereference").addr.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>) } : go._internal.net.Net_ipaddr.IPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }));
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 }))) {
                var _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6> = __type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L19"
                return go.Go.asInterface((go.Go.setRef(({ iP : ((@:checkr _sa ?? throw "null pointer dereference").addr.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>), zone : go._internal.net.Net__zonecache._zoneCache._name(((@:checkr _sa ?? throw "null pointer dereference").zoneId : go.GoInt))?.__copy__() } : go._internal.net.Net_ipaddr.IPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L21"
        return (null : go._internal.net.Net_addr.Addr);
    }
