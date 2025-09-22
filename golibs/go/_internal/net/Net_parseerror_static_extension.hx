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
@:keep @:allow(go._internal.net.Net.ParseError_asInterface) class ParseError_static_extension {
    @:keep
    @:tdfield
    static public function temporary( _e:go.Ref<go._internal.net.Net_parseerror.ParseError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_parseerror.ParseError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L548"
        return false;
    }
    @:keep
    @:tdfield
    static public function timeout( _e:go.Ref<go._internal.net.Net_parseerror.ParseError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_parseerror.ParseError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L547"
        return false;
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.net.Net_parseerror.ParseError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.net.Net_parseerror.ParseError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L545"
        return (((("invalid " : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").type?.__copy__() : go.GoString) + (": " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").text?.__copy__() : go.GoString)?.__copy__();
    }
}
