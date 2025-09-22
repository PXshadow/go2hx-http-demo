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
function _splitHostZone(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; } {
        var _host = ("" : go.GoString), _zone = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L222"
        {
            var _i = (go._internal.net.Net__last._last(_s?.__copy__(), (37 : go.GoUInt8)) : go.GoInt);
            if ((_i > (0 : go.GoInt) : Bool)) {
                {
                    final __tmp__0 = (_s.__slice__(0, _i) : go.GoString)?.__copy__();
                    final __tmp__1 = (_s.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
                    _host = @:binopAssign __tmp__0;
                    _zone = @:binopAssign __tmp__1;
                };
            } else {
                _host = _s?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L227"
        return { _0 : _host, _1 : _zone };
    }
