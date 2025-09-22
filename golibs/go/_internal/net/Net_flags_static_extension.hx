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
@:keep @:allow(go._internal.net.Net.Flags_asInterface) class Flags_static_extension {
    @:keep
    @:tdfield
    static public function string( _f:go._internal.net.Net_flags.Flags):go.GoString {
        @:recv var _f:go._internal.net.Net_flags.Flags = _f;
        var _s = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L61"
        if (go._internal.net.Net__flagnames._flagNames != null) for (_i => _name in go._internal.net.Net__flagnames._flagNames) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L62"
            if ((_f & (((1u32 : go._internal.net.Net_flags.Flags) << (_i : go.GoUInt) : go._internal.net.Net_flags.Flags)) : go._internal.net.Net_flags.Flags) != ((0u32 : go._internal.net.Net_flags.Flags))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L63"
                if (_s != ((go.Go.str() : go.GoString))) {
                    _s = (_s + (("|" : go.GoString))?.__copy__() : go.GoString);
                };
                _s = (_s + (_name)?.__copy__() : go.GoString);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L69"
        if (_s == ((go.Go.str() : go.GoString))) {
            _s = ("0" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L72"
        return _s?.__copy__();
    }
}
