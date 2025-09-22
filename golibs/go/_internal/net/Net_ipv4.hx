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
function iPv4(_a:go.GoUInt8, _b:go.GoUInt8, _c:go.GoUInt8, _d:go.GoUInt8):go._internal.net.Net_ip.IP {
        var _p = (new go.Slice<go.GoUInt8>((16 : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.net.Net_ip.IP);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L54"
        _p.__copyTo__(go._internal.net.Net__v4inv6prefix._v4InV6Prefix);
        _p[(12 : go.GoInt)] = _a;
        _p[(13 : go.GoInt)] = _b;
        _p[(14 : go.GoInt)] = _c;
        _p[(15 : go.GoInt)] = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L59"
        return _p;
    }
