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
function _copyIP(_x:go._internal.net.Net_ip.IP):go._internal.net.Net_ip.IP {
        var _y = (new go.Slice<go.GoUInt8>((_x.length : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.net.Net_ip.IP);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L540"
        _y.__copyTo__(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L541"
        return _y;
    }
