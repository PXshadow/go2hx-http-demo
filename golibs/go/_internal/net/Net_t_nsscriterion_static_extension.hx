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
@:keep @:allow(go._internal.net.Net.T_nssCriterion_asInterface) class T_nssCriterion_static_extension {
    @:keep
    @:tdfield
    static public function _standardStatusAction( _c:go._internal.net.Net_t_nsscriterion.T_nssCriterion, _last:Bool):Bool {
        @:recv var _c:go._internal.net.Net_t_nsscriterion.T_nssCriterion = _c?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L130"
        if (_c._negate) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L131"
            return false;
        };
        var _def:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L134"
        {
            final __value__ = _c._status;
            if (__value__ == (("success" : go.GoString))) {
                _def = ("return" : go.GoString);
            } else if (__value__ == (("notfound" : go.GoString)) || __value__ == (("unavail" : go.GoString)) || __value__ == (("tryagain" : go.GoString))) {
                _def = ("continue" : go.GoString);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L141"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L143"
        if ((_last && (_c._action == ("return" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L144"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L146"
        return _c._action == (_def);
    }
}
