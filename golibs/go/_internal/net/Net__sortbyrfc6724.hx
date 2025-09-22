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
function _sortByRFC6724(_addrs:go.Slice<go._internal.net.Net_ipaddr.IPAddr>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L15"
        if (((_addrs.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L16"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L18"
        go._internal.net.Net__sortbyrfc6724withsrcs._sortByRFC6724withSrcs(_addrs, go._internal.net.Net__srcaddrs._srcAddrs(_addrs));
    }
