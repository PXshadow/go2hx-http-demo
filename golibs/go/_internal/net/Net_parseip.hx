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
function parseIP(_s:go.GoString):go._internal.net.Net_ip.IP {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L495"
        {
            var __tmp__ = go._internal.net.Net__parseip._parseIP(_s?.__copy__()), _addr:go.GoArray<go.GoUInt8> = __tmp__._0, _valid:Bool = __tmp__._1;
            if (_valid) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L496"
                return ((_addr.__slice__(0) : go.Slice<go.GoUInt8>) : go._internal.net.Net_ip.IP);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L498"
        return null;
    }
