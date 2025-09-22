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
@:keep class Listener_static_extension {
    @:interfacetypeffun
    static public function addr(t:go._internal.net.Net_listener.Listener):go._internal.net.Net_addr.Addr return t.addr();
    @:interfacetypeffun
    static public function close(t:go._internal.net.Net_listener.Listener):go.Error return t.close();
    @:interfacetypeffun
    static public function accept(t:go._internal.net.Net_listener.Listener):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return t.accept();
}
