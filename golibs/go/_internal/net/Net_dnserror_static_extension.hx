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
@:keep @:allow(go._internal.net.Net.DNSError_asInterface) class DNSError_static_extension {
    @:keep
    @:tdfield
    static public function temporary( _e:go.Ref<go._internal.net.Net_dnserror.DNSError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_dnserror.DNSError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L650"
        return ((@:checkr _e ?? throw "null pointer dereference").isTimeout || (@:checkr _e ?? throw "null pointer dereference").isTemporary : Bool);
    }
    @:keep
    @:tdfield
    static public function timeout( _e:go.Ref<go._internal.net.Net_dnserror.DNSError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_dnserror.DNSError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L645"
        return (@:checkr _e ?? throw "null pointer dereference").isTimeout;
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.net.Net_dnserror.DNSError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.net.Net_dnserror.DNSError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L631"
        if (({
            final value = _e;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L632"
            return ("<nil>" : go.GoString);
        };
        var _s = ((("lookup " : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").name?.__copy__() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L635"
        if ((@:checkr _e ?? throw "null pointer dereference").server != ((go.Go.str() : go.GoString))) {
            _s = (_s + (((" on " : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").server?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        };
        _s = (_s + (((": " : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").err?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L639"
        return _s?.__copy__();
    }
}
