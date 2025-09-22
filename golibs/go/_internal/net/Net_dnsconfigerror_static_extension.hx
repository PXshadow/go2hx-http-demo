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
@:keep @:allow(go._internal.net.Net.DNSConfigError_asInterface) class DNSConfigError_static_extension {
    @:keep
    @:tdfield
    static public function temporary( _e:go.Ref<go._internal.net.Net_dnsconfigerror.DNSConfigError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_dnsconfigerror.DNSConfigError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L613"
        return false;
    }
    @:keep
    @:tdfield
    static public function timeout( _e:go.Ref<go._internal.net.Net_dnsconfigerror.DNSConfigError>):Bool {
        @:recv var _e:go.Ref<go._internal.net.Net_dnsconfigerror.DNSConfigError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L612"
        return false;
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.net.Net_dnsconfigerror.DNSConfigError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.net.Net_dnsconfigerror.DNSConfigError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L611"
        return (("error reading DNS config: " : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").err.error()?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function unwrap( _e:go.Ref<go._internal.net.Net_dnsconfigerror.DNSConfigError>):go.Error {
        @:recv var _e:go.Ref<go._internal.net.Net_dnsconfigerror.DNSConfigError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L610"
        return (@:checkr _e ?? throw "null pointer dereference").err;
    }
}
