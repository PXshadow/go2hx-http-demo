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
function _splitAtBytes(_s:go.GoString, _t:go.GoString):go.Slice<go.GoString> {
        var _a = (new go.Slice<go.GoString>(((1 : go.GoInt) + go._internal.net.Net__countanybyte._countAnyByte(_s?.__copy__(), _t?.__copy__()) : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
        var _n = (0 : go.GoInt);
        var _last = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L107"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L108"
                if ((go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_t.__copy__(), _s[(_i : go.GoInt)]) >= (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L109"
                    if ((_last < _i : Bool)) {
                        _a[(_n : go.GoInt)] = (_s.__slice__(_last, _i) : go.GoString).__copy__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L111"
                        _n++;
                    };
                    _last = (_i + (1 : go.GoInt) : go.GoInt);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L116"
        if ((_last < (_s.length) : Bool)) {
            _a[(_n : go.GoInt)] = (_s.__slice__(_last) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L118"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L120"
        return (_a.__slice__((0 : go.GoInt), _n) : go.Slice<go.GoString>);
    }
