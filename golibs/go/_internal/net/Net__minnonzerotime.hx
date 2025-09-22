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
function _minNonzeroTime(_a:go._internal.time.Time_time.Time, _b:go._internal.time.Time_time.Time):go._internal.time.Time_time.Time {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L164"
        if (_a.isZero()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L165"
            return _b?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L167"
        if ((_b.isZero() || _a.before(_b?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L168"
            return _a?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L170"
        return _b?.__copy__();
    }
