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
function _ipToSockaddr(_family:go.GoInt, _ip:go._internal.net.Net_ip.IP, _port:go.GoInt, _zone:go.GoString):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L184"
        {
            final __value__ = _family;
            if (__value__ == ((2 : go.GoInt))) {
                var __tmp__ = go._internal.net.Net__iptosockaddrinet4._ipToSockaddrInet4(_ip, _port), _sa:go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L187"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L188"
                    return { _0 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L190"
                return { _0 : new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 }))), _1 : (null : go.Error) };
            } else if (__value__ == ((3 : go.GoInt))) {
                var __tmp__ = go._internal.net.Net__iptosockaddrinet6._ipToSockaddrInet6(_ip, _port, _zone?.__copy__()), _sa:go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L193"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L194"
                    return { _0 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L196"
                return { _0 : new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 }))), _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L198"
        return { _0 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("invalid address family" : go.GoString), addr : (_ip.string() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
    }
