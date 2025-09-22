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
function _parseLiteralIP(_addr:go.GoString):go.GoString {
        var __tmp__ = go._internal.net.netip.Netip_parseaddr.parseAddr(_addr?.__copy__()), _ip:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L20"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L21"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L23"
        return (_ip.string() : go.GoString)?.__copy__();
    }
