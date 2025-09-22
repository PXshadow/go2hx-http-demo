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
@:keep @:allow(go._internal.net.Net.Dialer_asInterface) class Dialer_static_extension {
    @:keep
    @:tdfield
    static public function dialContext( _d:go.Ref<go._internal.net.Net_dialer.Dialer>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        #if sys {
            final network:String = _network;
            var address:String = _address;
            final colonIndex = address.lastIndexOf(":");
            if (colonIndex == -1) throw "invalid address formatting: " + address;
            final portString = address.substr(colonIndex + 1);
            address = address.substr(0, colonIndex);
            if (address == "") address = "0.0.0.0";
            final host = new sys.net.Host(address);
            final port = Std.parseInt(portString);
            final addr = new go._internal.net.Net_haxeaddr.HaxeAddr(network, host.toString(), port);
            switch network {
                case "tcp", "tcp4", "tcp6":
                    final s = new sys.net.Socket();
s.connect(host, port);
return { _0 : new go._internal.net.Net_haxeconn.HaxeConn(addr, s), _1 : null };
                case "udp", "udp4", "udp6":
                    throw "unimplemented network: " + network;
                case "ip", "ip4", "ip6":
                    throw "unimplemented network: " + network;
                case "unix", "unixgram", "unixpacket":
                    throw "unimplemented network: " + network;
                default:
                    throw "unimplemented network: " + network;
            };
        } #else throw "Dialer dialContext only implemented on sys targets" #end;
    }
    @:keep
    @:tdfield
    static public function dial( _d:go.Ref<go._internal.net.Net_dialer.Dialer>, _network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.net.Net_dialer.Dialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L433"
        return _d.dialContext(go._internal.context.Context_background.background(), _network?.__copy__(), _address?.__copy__());
    }
    @:keep
    @:tdfield
    static public function setMultipathTCP( _d:go.Ref<go._internal.net.Net_dialer.Dialer>, _use:Bool):Void {
        @:recv var _d:go.Ref<go._internal.net.Net_dialer.Dialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L347"
        (go.Go.pointer((@:checkr _d ?? throw "null pointer dereference")._mptcpStatus) : go._internal.net.Net_t_mptcpstatuspointer.T_mptcpStatusPointer)._set(_use);
    }
    @:keep
    @:tdfield
    static public function multipathTCP( _d:go.Ref<go._internal.net.Net_dialer.Dialer>):Bool {
        @:recv var _d:go.Ref<go._internal.net.Net_dialer.Dialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L337"
        return (go.Go.pointer((@:checkr _d ?? throw "null pointer dereference")._mptcpStatus) : go._internal.net.Net_t_mptcpstatuspointer.T_mptcpStatusPointer)._get();
    }
    @:keep
    @:tdfield
    static public function _fallbackDelay( _d:go.Ref<go._internal.net.Net_dialer.Dialer>):go._internal.time.Time_duration.Duration {
        @:recv var _d:go.Ref<go._internal.net.Net_dialer.Dialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L221"
        if (((@:checkr _d ?? throw "null pointer dereference").fallbackDelay > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L222"
            return (@:checkr _d ?? throw "null pointer dereference").fallbackDelay;
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L224"
            return (300000000i64 : go._internal.time.Time_duration.Duration);
        };
    }
    @:keep
    @:tdfield
    static public function _resolver( _d:go.Ref<go._internal.net.Net_dialer.Dialer>):go.Ref<go._internal.net.Net_resolver.Resolver> {
        @:recv var _d:go.Ref<go._internal.net.Net_dialer.Dialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L190"
        if (({
            final value = (@:checkr _d ?? throw "null pointer dereference").resolver;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L191"
            return (@:checkr _d ?? throw "null pointer dereference").resolver;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L193"
        return go._internal.net.Net_defaultresolver.defaultResolver;
    }
    @:keep
    @:tdfield
    static public function _deadline( _d:go.Ref<go._internal.net.Net_dialer.Dialer>, _ctx:go._internal.context.Context_context.Context, _now:go._internal.time.Time_time.Time):go._internal.time.Time_time.Time {
        @:recv var _d:go.Ref<go._internal.net.Net_dialer.Dialer> = _d;
        var _earliest = ({} : go._internal.time.Time_time.Time);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L180"
        if ((@:checkr _d ?? throw "null pointer dereference").timeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
            _earliest = _now.add((@:checkr _d ?? throw "null pointer dereference").timeout)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L183"
        {
            var __tmp__ = _ctx.deadline(), _d:go._internal.time.Time_time.Time = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                _earliest = go._internal.net.Net__minnonzerotime._minNonzeroTime(_earliest?.__copy__(), _d?.__copy__())?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L186"
        return _earliest = go._internal.net.Net__minnonzerotime._minNonzeroTime(_earliest?.__copy__(), (@:checkr _d ?? throw "null pointer dereference").deadline?.__copy__())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _dualStack( _d:go.Ref<go._internal.net.Net_dialer.Dialer>):Bool {
        @:recv var _d:go.Ref<go._internal.net.Net_dialer.Dialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L161"
        return ((@:checkr _d ?? throw "null pointer dereference").fallbackDelay >= (0i64 : go._internal.time.Time_duration.Duration) : Bool);
    }
}
