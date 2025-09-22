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
function _supportsIPv4map():Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L50"
        {
            final __value__ = ("js" : go.GoString);
            if (__value__ == (("dragonfly" : go.GoString)) || __value__ == (("openbsd" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L52"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L55"
        go._internal.net.Net__ipstackcaps._ipStackCaps.once.do_(go._internal.net.Net__ipstackcaps._ipStackCaps._probe);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L56"
        return go._internal.net.Net__ipstackcaps._ipStackCaps._ipv4MappedIPv6Enabled;
    }
