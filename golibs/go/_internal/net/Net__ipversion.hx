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
function _ipVersion(_network:go.GoString):go.GoUInt8 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L106"
        if (_network == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L107"
            return (0 : go.GoUInt8);
        };
        var _n = (_network[((_network.length) - (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L110"
        if (((_n != (52 : go.GoUInt8)) && (_n != (54 : go.GoUInt8)) : Bool)) {
            _n = (0 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L113"
        return _n;
    }
