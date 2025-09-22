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
function _sotypeToNet(_sotype:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L74"
        {
            final __value__ = _sotype;
            if (__value__ == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L76"
                return ("unix" : go.GoString);
            } else if (__value__ == ((2 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L78"
                return ("unixgram" : go.GoString);
            } else if (__value__ == ((4 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L80"
                return ("unixpacket" : go.GoString);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L82"
                throw new go.AnyInterface(("sotypeToNet unknown socket type" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
    }
