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
@:keep @:allow(go._internal.net.Net.T_nssSource_asInterface) class T_nssSource_static_extension {
    @:keep
    @:tdfield
    static public function _standardCriteria( _s:go._internal.net.Net_t_nsssource.T_nssSource):Bool {
        @:recv var _s:go._internal.net.Net_t_nsssource.T_nssSource = _s?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L110"
        if (_s._criteria != null) for (_i => _crit in _s._criteria) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L111"
            if (!_crit._standardStatusAction(_i == (((_s._criteria.length) - (1 : go.GoInt) : go.GoInt)))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L112"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L115"
        return true;
    }
}
