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
function _ipAttrOf(_ip:go._internal.net.netip.Netip_addr.Addr):go._internal.net.Net_t_ipattr.T_ipAttr {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L67"
        if (!_ip.isValid()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L68"
            return (new go._internal.net.Net_t_ipattr.T_ipAttr() : go._internal.net.Net_t_ipattr.T_ipAttr);
        };
        var _match = (go._internal.net.Net__rfc6724policytable._rfc6724policyTable.classify(_ip?.__copy__())?.__copy__() : go._internal.net.Net_t_policytableentry.T_policyTableEntry);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L71"
        return ({ scope : go._internal.net.Net__classifyscope._classifyScope(_ip?.__copy__()), precedence : _match.precedence, label : _match.label } : go._internal.net.Net_t_ipattr.T_ipAttr);
    }
