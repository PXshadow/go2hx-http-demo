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
function _addrPortToSockaddrInet4(_ap:go._internal.net.netip.Netip_addrport.AddrPort):{ var _0 : go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4; var _1 : go.Error; } {
        var _addr = (_ap.addr()?.__copy__() : go._internal.net.netip.Netip_addr.Addr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L205"
        if (!_addr.is4()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L206"
            return { _0 : (new go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4() : go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("non-IPv4 address" : go.GoString), addr : (_addr.string() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
        };
        var _sa = ({ addr : _addr.as4()?.__copy__(), port : (_ap.port() : go.GoInt) } : go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L212"
        return { _0 : _sa?.__copy__(), _1 : (null : go.Error) };
    }
