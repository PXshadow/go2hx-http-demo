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
function _foreachField(_x:go.GoString, _fn:go.GoString -> go.Error):go.Error {
        _x = go._internal.net.Net__trimspace._trimSpace(_x?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L275"
        while (((_x.length) > (0 : go.GoInt) : Bool)) {
            var _sp = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_x?.__copy__(), (32 : go.GoUInt8)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L277"
            if (_sp == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L278"
                return _fn(_x?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L280"
            {
                var _field = (go._internal.net.Net__trimspace._trimSpace((_x.__slice__(0, _sp) : go.GoString)?.__copy__())?.__copy__() : go.GoString);
                if (((_field.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L281"
                    {
                        var _err = (_fn(_field?.__copy__()) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L282"
                            return _err;
                        };
                    };
                };
            };
            _x = go._internal.net.Net__trimspace._trimSpace((_x.__slice__((_sp + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L287"
        return (null : go.Error);
    }
