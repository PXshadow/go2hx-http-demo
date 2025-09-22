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
function _stripIPv4Header(_n:go.GoInt, _b:go.Slice<go.GoUInt8>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L61"
        if (((_b.length) < (20 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L62"
            return _n;
        };
        var _l = (((_b[(0 : go.GoInt)] & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt) << (2i64 : go.GoUInt64) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L65"
        if ((((20 : go.GoInt) > _l : Bool) || (_l > (_b.length) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L66"
            return _n;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L68"
        if ((_b[(0 : go.GoInt)] >> (4i64 : go.GoUInt64) : go.GoUInt8) != ((4 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L69"
            return _n;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L71"
        _b.__copyTo__((_b.__slice__(_l) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L72"
        return (_n - _l : go.GoInt);
    }
