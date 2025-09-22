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
function lookupIP(_host:go.GoString):{ var _0 : go.Slice<go._internal.net.Net_ip.IP>; var _1 : go.Error; } {
        var __tmp__ = go._internal.net.Net_defaultresolver.defaultResolver.lookupIPAddr(go._internal.context.Context_background.background(), _host?.__copy__()), _addrs:go.Slice<go._internal.net.Net_ipaddr.IPAddr> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L197"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L198"
            return { _0 : (null : go.Slice<go._internal.net.Net_ip.IP>), _1 : _err };
        };
        var _ips = (new go.Slice<go._internal.net.Net_ip.IP>((_addrs.length : go.GoInt).toBasic(), 0) : go.Slice<go._internal.net.Net_ip.IP>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L201"
        if (_addrs != null) for (_i => _ia in _addrs) {
            _ips[(_i : go.GoInt)] = _ia.iP;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L204"
        return { _0 : _ips, _1 : (null : go.Error) };
    }
