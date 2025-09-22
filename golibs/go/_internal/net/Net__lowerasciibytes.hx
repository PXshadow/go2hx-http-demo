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
function _lowerASCIIBytes(_x:go.Slice<go.GoUInt8>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L231"
        if (_x != null) for (_i => _b in _x) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L232"
            if ((((65 : go.GoUInt8) <= _b : Bool) && (_b <= (90 : go.GoUInt8) : Bool) : Bool)) {
                _x[(_i : go.GoInt)] = (_x[(_i : go.GoInt)] + ((32 : go.GoUInt8)) : go.GoUInt8);
            };
        };
    }
