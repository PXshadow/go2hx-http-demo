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
function _count(_s:go.GoString, _b:go.GoUInt8):go.GoInt {
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L200"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L201"
                if (_s[(_i : go.GoInt)] == (_b)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L202"
                    _n++;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L205"
        return _n;
    }
