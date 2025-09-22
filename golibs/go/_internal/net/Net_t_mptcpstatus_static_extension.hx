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
@:keep @:allow(go._internal.net.Net.T_mptcpStatus_asInterface) class T_mptcpStatus_static_extension {
    @:keep
    @:pointer
    @:tdfield
    static public function _set( _m:go.Pointer<go._internal.net.Net_t_mptcpstatus.T_mptcpStatus>, _use:Bool):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L56"
        if (_use) {
            _m.value = (1 : go._internal.net.Net_t_mptcpstatus.T_mptcpStatus);
        } else {
            _m.value = (2 : go._internal.net.Net_t_mptcpstatus.T_mptcpStatus);
        };
    }
    @:keep
    @:pointer
    @:tdfield
    static public function _get( _m:go.Pointer<go._internal.net.Net_t_mptcpstatus.T_mptcpStatus>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L38"
        {
            final __value__ = _m.value;
            if (__value__ == ((1 : go._internal.net.Net_t_mptcpstatus.T_mptcpStatus))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L40"
                return true;
            } else if (__value__ == ((2 : go._internal.net.Net_t_mptcpstatus.T_mptcpStatus))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L42"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L46"
        if (go._internal.net.Net__multipathtcp._multipathtcp.value() == (("1" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L47"
            go._internal.net.Net__multipathtcp._multipathtcp.incNonDefault();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L49"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L52"
        return false;
    }
}
