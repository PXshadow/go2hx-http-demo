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
@:keep @:allow(go._internal.net.Net.IP_asInterface) class IP_static_extension {
    @:keep
    @:tdfield
    static public function _matchAddrFamily( _ip:go._internal.net.Net_ip.IP, _x:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L373"
        return ((_ip.to4() != null && _x.to4() != null : Bool) || (((_ip.to16() != null && _ip.to4() == null : Bool) && _x.to16() != null : Bool) && _x.to4() == null : Bool) : Bool);
    }
    @:keep
    @:tdfield
    static public function equal( _ip:go._internal.net.Net_ip.IP, _x:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L360"
        if ((_ip.length) == ((_x.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L361"
            return go._internal.internal.bytealg.Bytealg_equal.equal(_ip, _x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L363"
        if (((_ip.length == (4 : go.GoInt)) && (_x.length == (16 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L364"
            return (go._internal.internal.bytealg.Bytealg_equal.equal((_x.__slice__((0 : go.GoInt), (12 : go.GoInt)) : go._internal.net.Net_ip.IP), go._internal.net.Net__v4inv6prefix._v4InV6Prefix) && go._internal.internal.bytealg.Bytealg_equal.equal(_ip, (_x.__slice__((12 : go.GoInt)) : go._internal.net.Net_ip.IP)) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L366"
        if (((_ip.length == (16 : go.GoInt)) && (_x.length == (4 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L367"
            return (go._internal.internal.bytealg.Bytealg_equal.equal((_ip.__slice__((0 : go.GoInt), (12 : go.GoInt)) : go._internal.net.Net_ip.IP), go._internal.net.Net__v4inv6prefix._v4InV6Prefix) && go._internal.internal.bytealg.Bytealg_equal.equal((_ip.__slice__((12 : go.GoInt)) : go._internal.net.Net_ip.IP), _x) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L369"
        return false;
    }
    @:keep
    @:tdfield
    static public function unmarshalText( _ip:go.Ref<go._internal.net.Net_ip.IP>, _text:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _ip:go.Ref<go._internal.net.Net_ip.IP> = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L343"
        if ((_text.length) == ((0 : go.GoInt))) {
            @:_1 (_ip : go._internal.net.Net_ip.IP).__setData__(null);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L345"
            return (null : go.Error);
        };
        var _s = ((_text : go.GoString)?.__copy__() : go.GoString);
        var _x = (go._internal.net.Net_parseip.parseIP(_s?.__copy__()) : go._internal.net.Net_ip.IP);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L349"
        if (_x == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L350"
            return go.Go.asInterface((go.Go.setRef(({ type : ("IP address" : go.GoString), text : _s?.__copy__() } : go._internal.net.Net_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_parseerrordotparseerror.__type__godot_internaldotnetdotNet_parseerrordotParseError })) : go.Ref<go._internal.net.Net_parseerror.ParseError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_parseerrordotparseerror.__type__godot_internaldotnetdotNet_parseerrordotParseError }));
        };
        @:_1 (_ip : go._internal.net.Net_ip.IP).__setData__(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L353"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalText( _ip:go._internal.net.Net_ip.IP):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L331"
        if ((_ip.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L332"
            return { _0 : ((go.Go.str() : go.GoString) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L334"
        if (((_ip.length != (4 : go.GoInt)) && (_ip.length != (16 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L335"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("invalid IP address" : go.GoString), addr : go._internal.net.Net__hexstring._hexString(_ip)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L337"
        return { _0 : ((_ip.string() : go.GoString) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function string( _ip:go._internal.net.Net_ip.IP):go.GoString {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L296"
        if ((_ip.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L297"
            return ("<nil>" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L300"
        if (((_ip.length != (4 : go.GoInt)) && (_ip.length != (16 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L301"
            return (("?" : go.GoString) + go._internal.net.Net__hexstring._hexString(_ip)?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L304"
        {
            var _p4 = (_ip.to4() : go._internal.net.Net_ip.IP);
            if ((_p4.length) == ((4 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L305"
                return (go._internal.net.netip.Netip_addrfrom4.addrFrom4((_p4 : go.GoArray<go.GoUInt8>)?.__copy__()).string() : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L307"
        return (go._internal.net.netip.Netip_addrfrom16.addrFrom16((_ip : go.GoArray<go.GoUInt8>)?.__copy__()).string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function mask( _ip:go._internal.net.Net_ip.IP, _mask:go._internal.net.Net_ipmask.IPMask):go._internal.net.Net_ip.IP {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L272"
        if ((((_mask.length) == ((16 : go.GoInt)) && (_ip.length) == ((4 : go.GoInt)) : Bool) && go._internal.net.Net__allff._allFF((_mask.__slice__(0, (12 : go.GoInt)) : go._internal.net.Net_ipmask.IPMask)) : Bool)) {
            _mask = (_mask.__slice__((12 : go.GoInt)) : go._internal.net.Net_ipmask.IPMask);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L275"
        if ((((_mask.length) == ((4 : go.GoInt)) && (_ip.length) == ((16 : go.GoInt)) : Bool) && go._internal.internal.bytealg.Bytealg_equal.equal((_ip.__slice__(0, (12 : go.GoInt)) : go._internal.net.Net_ip.IP), go._internal.net.Net__v4inv6prefix._v4InV6Prefix) : Bool)) {
            _ip = (_ip.__slice__((12 : go.GoInt)) : go._internal.net.Net_ip.IP);
        };
        var _n = (_ip.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L279"
        if (_n != ((_mask.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L280"
            return null;
        };
        var _out = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.net.Net_ip.IP);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L283"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                _out[(_i : go.GoInt)] = (_ip[(_i : go.GoInt)] & _mask[(_i : go.GoInt)] : go.GoUInt8);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L286"
        return _out;
    }
    @:keep
    @:tdfield
    static public function defaultMask( _ip:go._internal.net.Net_ip.IP):go._internal.net.Net_ipmask.IPMask {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L248"
        {
            _ip = _ip.to4();
            if (_ip == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L249"
                return null;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L251"
        if ((_ip[(0 : go.GoInt)] < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L253"
            return go._internal.net.Net__classamask._classAMask;
        } else if ((_ip[(0 : go.GoInt)] < (192 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L255"
            return go._internal.net.Net__classbmask._classBMask;
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L257"
            return go._internal.net.Net__classcmask._classCMask;
        };
    }
    @:keep
    @:tdfield
    static public function to16( _ip:go._internal.net.Net_ip.IP):go._internal.net.Net_ip.IP {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L228"
        if ((_ip.length) == ((4 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L229"
            return go._internal.net.Net_ipv4.iPv4(_ip[(0 : go.GoInt)], _ip[(1 : go.GoInt)], _ip[(2 : go.GoInt)], _ip[(3 : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L231"
        if ((_ip.length) == ((16 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L232"
            return _ip;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L234"
        return null;
    }
    @:keep
    @:tdfield
    static public function to4( _ip:go._internal.net.Net_ip.IP):go._internal.net.Net_ip.IP {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L213"
        if ((_ip.length) == ((4 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L214"
            return _ip;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L216"
        if (((((_ip.length) == ((16 : go.GoInt)) && go._internal.net.Net__iszeros._isZeros((_ip.__slice__((0 : go.GoInt), (10 : go.GoInt)) : go._internal.net.Net_ip.IP)) : Bool) && _ip[(10 : go.GoInt)] == ((255 : go.GoUInt8)) : Bool) && (_ip[(11 : go.GoInt)] == (255 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L220"
            return (_ip.__slice__((12 : go.GoInt), (16 : go.GoInt)) : go._internal.net.Net_ip.IP);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L222"
        return null;
    }
    @:keep
    @:tdfield
    static public function isGlobalUnicast( _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L192"
        return ((((((((_ip.length == (4 : go.GoInt)) || (_ip.length == (16 : go.GoInt)) : Bool)) && !_ip.equal(go._internal.net.Net_ipv4bcast.iPv4bcast) : Bool) && !_ip.isUnspecified() : Bool) && !_ip.isLoopback() : Bool) && !_ip.isMulticast() : Bool) && !_ip.isLinkLocalUnicast() : Bool);
    }
    @:keep
    @:tdfield
    static public function isLinkLocalUnicast( _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L177"
        {
            var _ip4 = (_ip.to4() : go._internal.net.Net_ip.IP);
            if (_ip4 != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L178"
                return ((_ip4[(0 : go.GoInt)] == (169 : go.GoUInt8)) && (_ip4[(1 : go.GoInt)] == (254 : go.GoUInt8)) : Bool);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L180"
        return (((_ip.length) == ((16 : go.GoInt)) && _ip[(0 : go.GoInt)] == ((254 : go.GoUInt8)) : Bool) && ((_ip[(1 : go.GoInt)] & (192 : go.GoUInt8) : go.GoUInt8) == (128 : go.GoUInt8)) : Bool);
    }
    @:keep
    @:tdfield
    static public function isLinkLocalMulticast( _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L168"
        {
            var _ip4 = (_ip.to4() : go._internal.net.Net_ip.IP);
            if (_ip4 != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L169"
                return ((_ip4[(0 : go.GoInt)] == ((224 : go.GoUInt8)) && _ip4[(1 : go.GoInt)] == ((0 : go.GoUInt8)) : Bool) && (_ip4[(2 : go.GoInt)] == (0 : go.GoUInt8)) : Bool);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L171"
        return (((_ip.length) == ((16 : go.GoInt)) && _ip[(0 : go.GoInt)] == ((255 : go.GoUInt8)) : Bool) && ((_ip[(1 : go.GoInt)] & (15 : go.GoUInt8) : go.GoUInt8) == (2 : go.GoUInt8)) : Bool);
    }
    @:keep
    @:tdfield
    static public function isInterfaceLocalMulticast( _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L162"
        return (((_ip.length) == ((16 : go.GoInt)) && _ip[(0 : go.GoInt)] == ((255 : go.GoUInt8)) : Bool) && ((_ip[(1 : go.GoInt)] & (15 : go.GoUInt8) : go.GoUInt8) == (1 : go.GoUInt8)) : Bool);
    }
    @:keep
    @:tdfield
    static public function isMulticast( _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L153"
        {
            var _ip4 = (_ip.to4() : go._internal.net.Net_ip.IP);
            if (_ip4 != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L154"
                return (_ip4[(0 : go.GoInt)] & (240 : go.GoUInt8) : go.GoUInt8) == ((224 : go.GoUInt8));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L156"
        return ((_ip.length == (16 : go.GoInt)) && (_ip[(0 : go.GoInt)] == (255 : go.GoUInt8)) : Bool);
    }
    @:keep
    @:tdfield
    static public function isPrivate( _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L135"
        {
            var _ip4 = (_ip.to4() : go._internal.net.Net_ip.IP);
            if (_ip4 != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L142"
                return ((_ip4[(0 : go.GoInt)] == ((10 : go.GoUInt8)) || (((_ip4[(0 : go.GoInt)] == (172 : go.GoUInt8)) && ((_ip4[(1 : go.GoInt)] & (240 : go.GoUInt8) : go.GoUInt8) == (16 : go.GoUInt8)) : Bool)) : Bool) || (((_ip4[(0 : go.GoInt)] == (192 : go.GoUInt8)) && (_ip4[(1 : go.GoInt)] == (168 : go.GoUInt8)) : Bool)) : Bool);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L148"
        return ((_ip.length == (16 : go.GoInt)) && ((_ip[(0 : go.GoInt)] & (254 : go.GoUInt8) : go.GoUInt8) == (252 : go.GoUInt8)) : Bool);
    }
    @:keep
    @:tdfield
    static public function isLoopback( _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L126"
        {
            var _ip4 = (_ip.to4() : go._internal.net.Net_ip.IP);
            if (_ip4 != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L127"
                return _ip4[(0 : go.GoInt)] == ((127 : go.GoUInt8));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L129"
        return _ip.equal(go._internal.net.Net_ipv6loopback.iPv6loopback);
    }
    @:keep
    @:tdfield
    static public function isUnspecified( _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _ip:go._internal.net.Net_ip.IP = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L121"
        return (_ip.equal(go._internal.net.Net_ipv4zero.iPv4zero) || _ip.equal(go._internal.net.Net_ipv6unspecified.iPv6unspecified) : Bool);
    }
}
