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
function tCPAddrFromAddrPort(_addr:go._internal.net.netip.Netip_addrport.AddrPort):go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L103"
        return (go.Go.setRef(({ iP : _addr.addr().asSlice(), zone : _addr.addr().zone()?.__copy__(), port : (_addr.port() : go.GoInt) } : go._internal.net.Net_tcpaddr.TCPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })) : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>);
    }
