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
function _acquireThread():Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L685"
        go._internal.net.Net__threadonce._threadOnce.do_(function():Void {
            go._internal.net.Net__threadlimit._threadLimit = (new go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>((go._internal.net.Net__concurrentthreadslimit._concurrentThreadsLimit() : go.GoInt).toBasic(), () -> ({  } : go._internal.net.Net_t__struct_21.T__struct_21)) : go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>);
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L688"
        go._internal.net.Net__threadlimit._threadLimit.__send__(({  } : go._internal.net.Net_t__struct_21.T__struct_21));
    }
