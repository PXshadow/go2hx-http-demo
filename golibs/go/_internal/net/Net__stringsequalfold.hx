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
function _stringsEqualFold(_s:go.GoString, _t:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L310"
        if ((_s.length) != ((_t.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L311"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L313"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L314"
                if (go._internal.net.Net__lowerascii._lowerASCII(_s[(_i : go.GoInt)]) != (go._internal.net.Net__lowerascii._lowerASCII(_t[(_i : go.GoInt)]))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L315"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L318"
        return true;
    }
