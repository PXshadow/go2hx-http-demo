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
function _goLookupPort(_network:go.GoString, _service:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _port = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L55"
        go._internal.net.Net__oncereadservices._onceReadServices.do_(go._internal.net.Net__readservices._readServices);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L56"
        return go._internal.net.Net__lookupportmap._lookupPortMap(_network?.__copy__(), _service?.__copy__());
    }
