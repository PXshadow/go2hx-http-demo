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
@:keep @:allow(go._internal.net.Net.T_pipeAddr_asInterface) class T_pipeAddr_static_extension {
    @:keep
    @:tdfield
    static public function string( _:go._internal.net.Net_t_pipeaddr.T_pipeAddr):go.GoString {
        @:recv var _:go._internal.net.Net_t_pipeaddr.T_pipeAddr = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L85"
        return ("pipe" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function network( _:go._internal.net.Net_t_pipeaddr.T_pipeAddr):go.GoString {
        @:recv var _:go._internal.net.Net_t_pipeaddr.T_pipeAddr = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L84"
        return ("pipe" : go.GoString);
    }
}
