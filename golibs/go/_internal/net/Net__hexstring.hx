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
function _hexString(_b:go.Slice<go.GoUInt8>):go.GoString {
        var _s = (new go.Slice<go.GoUInt8>(((_b.length) * (2 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L312"
        if (_b != null) for (_i => _tn in _b) {
            {
                final __tmp__0 = ("0123456789abcdef" : go.GoString)[((_tn >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)];
                final __tmp__1 = ("0123456789abcdef" : go.GoString)[((_tn & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)];
                final __tmp__2 = _s;
                final __tmp__3 = (_i * (2 : go.GoInt) : go.GoInt);
                final __tmp__4 = _s;
                final __tmp__5 = ((_i * (2 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt);
                __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
                __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L315"
        return (_s : go.GoString)?.__copy__();
    }
