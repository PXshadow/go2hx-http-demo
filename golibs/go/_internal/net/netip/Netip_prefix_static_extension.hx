package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.net.netip.Netip.Prefix_asInterface) class Prefix_static_extension {
    @:keep
    @:tdfield
    static public function string( _p:go._internal.net.netip.Netip_prefix.Prefix):go.GoString {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1478"
        if (!_p.isValid()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1479"
            return ("invalid Prefix" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1481"
        return (((_p._ip.string() : go.GoString) + ("/" : go.GoString)?.__copy__() : go.GoString) + go._internal.internal.itoa.Itoa_itoa.itoa(_p.bits())?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function unmarshalBinary( _p:go.Ref<go._internal.net.netip.Netip_prefix.Prefix>, _b:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _p:go.Ref<go._internal.net.netip.Netip_prefix.Prefix> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1464"
        if (((_b.length) < (1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1465"
            return go._internal.errors.Errors_new_.new_(("unexpected slice size" : go.GoString));
        };
        var _addr:go._internal.net.netip.Netip_addr.Addr = ({} : go._internal.net.netip.Netip_addr.Addr);
        var _err = (_addr.unmarshalBinary((_b.__slice__(0, ((_b.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1469"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1470"
            return _err;
        };
        {
            var __tmp__ = go._internal.net.netip.Netip_prefixfrom.prefixFrom(_addr?.__copy__(), (_b[((_b.length) - (1 : go.GoInt) : go.GoInt)] : go.GoInt))?.__copy__();
            var x = (_p : go._internal.net.netip.Netip_prefix.Prefix);
            x._ip = __tmp__?._ip;
            x._bitsPlusOne = __tmp__?._bitsPlusOne;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1473"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _p:go._internal.net.netip.Netip_prefix.Prefix):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        var _b = _p.addr()._withoutZone()._marshalBinaryWithTrailingBytes((1 : go.GoInt));
        _b[((_b.length) - (1 : go.GoInt) : go.GoInt)] = (_p.bits() : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1458"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function unmarshalText( _p:go.Ref<go._internal.net.netip.Netip_prefix.Prefix>, _text:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _p:go.Ref<go._internal.net.netip.Netip_prefix.Prefix> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1443"
        if ((_text.length) == ((0 : go.GoInt))) {
            {
                var __tmp__ = (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix);
                var x = (_p : go._internal.net.netip.Netip_prefix.Prefix);
                x._ip = __tmp__?._ip;
                x._bitsPlusOne = __tmp__?._bitsPlusOne;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1445"
            return (null : go.Error);
        };
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = go._internal.net.netip.Netip_parseprefix.parsePrefix((_text : go.GoString)?.__copy__());
            var x = _p;
            x._ip = @:tmpset0 __tmp__._0?.__copy__()?._ip;
            x._bitsPlusOne = @:tmpset0 __tmp__._0?.__copy__()?._bitsPlusOne;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1449"
        return _err;
    }
    @:keep
    @:tdfield
    static public function marshalText( _p:go._internal.net.netip.Netip_prefix.Prefix):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        var _max:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1427"
        {
            final __value__ = _p._ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {} else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                _max = ((("255.255.255.255/32" : go.GoString) : go.GoString).length);
            } else {
                _max = ((("ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff%enp5s0/128" : go.GoString) : go.GoString).length);
            };
        };
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _max).__setNumber32__() : go.Slice<go.GoUInt8>);
        _b = _p.appendTo(_b);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1436"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function appendTo( _p:go._internal.net.netip.Netip_prefix.Prefix, _b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1398"
        if (_p._isZero()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1399"
            return _b;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1401"
        if (!_p.isValid()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1402"
            return (_b.__append__(...((("invalid Prefix" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1406"
        if (_p._ip._z == (go._internal.net.netip.Netip__z4._z4)) {
            _b = _p._ip._appendTo4(_b);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1409"
            if (_p._ip.is4In6()) {
                _b = (_b.__append__(...((("::ffff:" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                _b = _p._ip.unmap()._appendTo4(_b);
            } else {
                _b = _p._ip._appendTo6(_b);
            };
        };
        _b = (_b.__append__((47 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = go._internal.net.netip.Netip__appenddecimal._appendDecimal(_b, (_p.bits() : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1419"
        return _b;
    }
    @:keep
    @:tdfield
    static public function overlaps( _p:go._internal.net.netip.Netip_prefix.Prefix, _o:go._internal.net.netip.Netip_prefix.Prefix):Bool {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1362"
        if ((!_p.isValid() || !_o.isValid() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1363"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1365"
        if (new go.AnyInterface(_p, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_prefixdotprefix.__type__godot_internaldotnetdotnetipdotNetip_prefixdotPrefix)) == new go.AnyInterface(_o, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_prefixdotprefix.__type__godot_internaldotnetdotnetipdotNetip_prefixdotPrefix))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1366"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1368"
        if (_p._ip.is4() != (_o._ip.is4())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1369"
            return false;
        };
        var _minBits:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1372"
        {
            var __tv0 = (_p.bits() : go.GoInt), __tv1 = (_o.bits() : go.GoInt);
var _ob = __tv1, _pb = __tv0;
            if ((_pb < _ob : Bool)) {
                _minBits = _pb;
            } else {
                _minBits = _ob;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1377"
        if (_minBits == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1378"
            return true;
        };
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1385"
        {
            {
                var __tmp__ = _p._ip.prefix(_minBits);
                _p = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1386"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1388"
        {
            {
                var __tmp__ = _o._ip.prefix(_minBits);
                _o = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1389"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1391"
        return new go.AnyInterface(_p._ip, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr)) == new go.AnyInterface(_o._ip, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr));
    }
    @:keep
    @:tdfield
    static public function contains( _p:go._internal.net.netip.Netip_prefix.Prefix, _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1332"
        if ((!_p.isValid() || _ip._hasZone() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1333"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1335"
        {
            var __tv0 = (_p._ip.bitLen() : go.GoInt), __tv1 = (_ip.bitLen() : go.GoInt);
var _f2 = __tv1, _f1 = __tv0;
            if (((_f1 == ((0 : go.GoInt)) || _f2 == ((0 : go.GoInt)) : Bool) || (_f1 != _f2) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1336"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1338"
        if (_ip.is4()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1347"
            return ((((_ip._addr._lo ^ _p._ip._addr._lo : go.GoUInt64)) >> (((((32 : go.GoInt) - _p.bits() : go.GoInt)) & (63 : go.GoInt) : go.GoInt)) : go.GoUInt64) : go.GoUInt32) == ((0u32 : go.GoUInt32));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1352"
            return _ip._addr._xor(_p._ip._addr?.__copy__())._and(go._internal.net.netip.Netip__mask6._mask6(_p.bits())?.__copy__())._isZero();
        };
    }
    @:keep
    @:tdfield
    static public function masked( _p:go._internal.net.netip.Netip_prefix.Prefix):go._internal.net.netip.Netip_prefix.Prefix {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        var __tmp__ = _p._ip.prefix(_p.bits()), _m:go._internal.net.netip.Netip_prefix.Prefix = __tmp__._0, __0:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1321"
        return _m?.__copy__();
    }
    @:keep
    @:tdfield
    static public function isSingleIP( _p:go._internal.net.netip.Netip_prefix.Prefix):Bool {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1267"
        return (_p.isValid() && (_p.bits() == _p._ip.bitLen()) : Bool);
    }
    @:keep
    @:tdfield
    static public function _isZero( _p:go._internal.net.netip.Netip_prefix.Prefix):Bool {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1264"
        return new go.AnyInterface(_p, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_prefixdotprefix.__type__godot_internaldotnetdotnetipdotNetip_prefixdotPrefix)) == new go.AnyInterface((new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_prefixdotprefix.__type__godot_internaldotnetdotnetipdotNetip_prefixdotPrefix));
    }
    @:keep
    @:tdfield
    static public function isValid( _p:go._internal.net.netip.Netip_prefix.Prefix):Bool {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1262"
        return (_p._bitsPlusOne > (0 : go.GoUInt8) : Bool);
    }
    @:keep
    @:tdfield
    static public function bits( _p:go._internal.net.netip.Netip_prefix.Prefix):go.GoInt {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1257"
        return ((_p._bitsPlusOne : go.GoInt) - (1 : go.GoInt) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function addr( _p:go._internal.net.netip.Netip_prefix.Prefix):go._internal.net.netip.Netip_addr.Addr {
        @:recv var _p:go._internal.net.netip.Netip_prefix.Prefix = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1252"
        return _p._ip?.__copy__();
    }
}
