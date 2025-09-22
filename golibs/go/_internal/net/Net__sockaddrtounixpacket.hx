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
function _sockaddrToUnixpacket(_sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):go._internal.net.Net_addr.Addr {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L67"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix })) : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>), _1 : false };
            }, _s = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L68"
                return go.Go.asInterface((go.Go.setRef(({ name : (@:checkr _s ?? throw "null pointer dereference").name?.__copy__(), net : ("unixpacket" : go.GoString) } : go._internal.net.Net_unixaddr.UnixAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })) : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L70"
        return (null : go._internal.net.Net_addr.Addr);
    }
