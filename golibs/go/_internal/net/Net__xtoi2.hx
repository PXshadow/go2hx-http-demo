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
function _xtoi2(_s:go.GoString, _e:go.GoUInt8):{ var _0 : go.GoUInt8; var _1 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L176"
        if ((((_s.length) > (2 : go.GoInt) : Bool) && (_s[(2 : go.GoInt)] != _e) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L177"
            return { _0 : (0 : go.GoUInt8), _1 : false };
        };
        var __tmp__ = go._internal.net.Net__xtoi._xtoi((_s.__slice__(0, (2 : go.GoInt)) : go.GoString)?.__copy__()), _n:go.GoInt = __tmp__._0, _ei:go.GoInt = __tmp__._1, _ok:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L180"
        return { _0 : (_n : go.GoUInt8), _1 : (_ok && (_ei == (2 : go.GoInt)) : Bool) };
    }
