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
@:keep @:allow(go._internal.net.Net.T_policyTable_asInterface) class T_policyTable_static_extension {
    @:keep
    @:tdfield
    static public function classify( _t:go._internal.net.Net_t_policytable.T_policyTable, _ip:go._internal.net.netip.Netip_addr.Addr):go._internal.net.Net_t_policytableentry.T_policyTableEntry {
        @:recv var _t:go._internal.net.Net_t_policytable.T_policyTable = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L293"
        if (_ip.is4()) {
            _ip = go._internal.net.netip.Netip_addrfrom16.addrFrom16(_ip.as16()?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L296"
        if (_t != null) for (__3 => _ent in _t) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L297"
            if (_ent.prefix.contains(_ip?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L298"
                return _ent?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L301"
        return (new go._internal.net.Net_t_policytableentry.T_policyTableEntry() : go._internal.net.Net_t_policytableentry.T_policyTableEntry);
    }
}
