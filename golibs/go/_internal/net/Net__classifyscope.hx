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
function _classifyScope(_ip:go._internal.net.netip.Netip_addr.Addr):go._internal.net.Net_t_scope.T_scope {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L317"
        if ((_ip.isLoopback() || _ip.isLinkLocalUnicast() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L318"
            return (2 : go._internal.net.Net_t_scope.T_scope);
        };
        var _ipv6 = (_ip.is6() && !_ip.is4In6() : Bool);
        var _ipv6AsBytes = _ip.as16()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L322"
        if ((_ipv6 && _ip.isMulticast() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L323"
            return ((_ipv6AsBytes[(1 : go.GoInt)] & (15 : go.GoUInt8) : go.GoUInt8) : go._internal.net.Net_t_scope.T_scope);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L327"
        if (((_ipv6 && _ipv6AsBytes[(0 : go.GoInt)] == ((254 : go.GoUInt8)) : Bool) && ((_ipv6AsBytes[(1 : go.GoInt)] & (192 : go.GoUInt8) : go.GoUInt8) == (192 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L328"
            return (5 : go._internal.net.Net_t_scope.T_scope);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L330"
        return (14 : go._internal.net.Net_t_scope.T_scope);
    }
