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
@:keep class T_sockaddr_static_extension {
    @:interfacetypeffun
    static public function _toLocal(t:go._internal.net.Net_t_sockaddr.T_sockaddr, _net:go.GoString):go._internal.net.Net_t_sockaddr.T_sockaddr return t._toLocal(_net);
    @:interfacetypeffun
    static public function _sockaddr(t:go._internal.net.Net_t_sockaddr.T_sockaddr, _family:go.GoInt):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } return t._sockaddr(_family);
    @:interfacetypeffun
    static public function _isWildcard(t:go._internal.net.Net_t_sockaddr.T_sockaddr):Bool return t._isWildcard();
    @:interfacetypeffun
    static public function _family(t:go._internal.net.Net_t_sockaddr.T_sockaddr):go.GoInt return t._family();
}
