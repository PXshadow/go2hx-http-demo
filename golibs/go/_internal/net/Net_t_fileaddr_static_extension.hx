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
@:keep @:allow(go._internal.net.Net.T_fileAddr_asInterface) class T_fileAddr_static_extension {
    @:keep
    @:tdfield
    static public function string( _f:go._internal.net.Net_t_fileaddr.T_fileAddr):go.GoString {
        @:recv var _f:go._internal.net.Net_t_fileaddr.T_fileAddr = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/file.go#L15"
        return (_f : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function network( _:go._internal.net.Net_t_fileaddr.T_fileAddr):go.GoString {
        @:recv var _:go._internal.net.Net_t_fileaddr.T_fileAddr = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/file.go#L14"
        return ("file+net" : go.GoString);
    }
}
