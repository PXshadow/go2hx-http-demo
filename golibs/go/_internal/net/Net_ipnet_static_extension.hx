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
@:keep @:allow(go._internal.net.Net.IPNet_asInterface) class IPNet_static_extension {
    @:keep
    @:tdfield
    static public function string( _n:go.Ref<go._internal.net.Net_ipnet.IPNet>):go.GoString {
        @:recv var _n:go.Ref<go._internal.net.Net_ipnet.IPNet> = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L475"
        if (({
            final value = _n;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L476"
            return ("<nil>" : go.GoString);
        };
        var __tmp__ = go._internal.net.Net__networknumberandmask._networkNumberAndMask(_n), _nn:go._internal.net.Net_ip.IP = __tmp__._0, _m:go._internal.net.Net_ipmask.IPMask = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L479"
        if (((_nn == null) || (_m == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L480"
            return ("<nil>" : go.GoString);
        };
        var _l = (go._internal.net.Net__simplemasklength._simpleMaskLength(_m) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L483"
        if (_l == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L484"
            return (((_nn.string() : go.GoString) + ("/" : go.GoString)?.__copy__() : go.GoString) + (_m.string() : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L486"
        return (((_nn.string() : go.GoString) + ("/" : go.GoString)?.__copy__() : go.GoString) + go._internal.internal.itoa.Itoa_uitoa.uitoa((_l : go.GoUInt))?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function network( _n:go.Ref<go._internal.net.Net_ipnet.IPNet>):go.GoString {
        @:recv var _n:go.Ref<go._internal.net.Net_ipnet.IPNet> = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L466"
        return ("ip+net" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function contains( _n:go.Ref<go._internal.net.Net_ipnet.IPNet>, _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _n:go.Ref<go._internal.net.Net_ipnet.IPNet> = _n;
        var __tmp__ = go._internal.net.Net__networknumberandmask._networkNumberAndMask(_n), _nn:go._internal.net.Net_ip.IP = __tmp__._0, _m:go._internal.net.Net_ipmask.IPMask = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L450"
        {
            var _x = (_ip.to4() : go._internal.net.Net_ip.IP);
            if (_x != null) {
                _ip = _x;
            };
        };
        var _l = (_ip.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L454"
        if (_l != ((_nn.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L455"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L457"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _l : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L458"
                if ((_nn[(_i : go.GoInt)] & _m[(_i : go.GoInt)] : go.GoUInt8) != ((_ip[(_i : go.GoInt)] & _m[(_i : go.GoInt)] : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L459"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L462"
        return true;
    }
}
