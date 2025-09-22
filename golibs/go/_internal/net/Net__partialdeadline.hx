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
function _partialDeadline(_now:go._internal.time.Time_time.Time, _deadline:go._internal.time.Time_time.Time, _addrsRemaining:go.GoInt):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L199"
        if (_deadline.isZero()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L200"
            return { _0 : _deadline?.__copy__(), _1 : (null : go.Error) };
        };
        var _timeRemaining = (_deadline.sub(_now?.__copy__()) : go._internal.time.Time_duration.Duration);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L203"
        if ((_timeRemaining <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L204"
            return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go._internal.net.Net__errtimeout._errTimeout };
        };
        var _timeout = (_timeRemaining / (_addrsRemaining : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L210"
        if ((_timeout < (2000000000i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L211"
            if ((_timeRemaining < (2000000000i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                _timeout = _timeRemaining;
            } else {
                _timeout = (2000000000i64 : go._internal.time.Time_duration.Duration);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L217"
        return { _0 : _now.add(_timeout)?.__copy__(), _1 : (null : go.Error) };
    }
