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
function _loopbackIP(_net:go.GoString):go._internal.net.Net_ip.IP {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L311"
        if (((_net != (go.Go.str() : go.GoString)) && (_net[((_net.length) - (1 : go.GoInt) : go.GoInt)] == (54 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L312"
            return go._internal.net.Net_ipv6loopback.iPv6loopback;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L314"
        return (new go.Slice<go.GoUInt8>(4, 4, ...[(127 : go.GoUInt8), (0 : go.GoUInt8), (0 : go.GoUInt8), (1 : go.GoUInt8)]).__setNumber32__() : go._internal.net.Net_ip.IP);
    }
