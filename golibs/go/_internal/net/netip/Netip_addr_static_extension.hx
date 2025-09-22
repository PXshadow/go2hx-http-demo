package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.net.netip.Netip.Addr_asInterface) class Addr_static_extension {
    @:keep
    @:tdfield
    static public function unmarshalBinary( _ip:go.Ref<go._internal.net.netip.Netip_addr.Addr>, _b:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _ip:go.Ref<go._internal.net.netip.Netip_addr.Addr> = _ip;
        var _n = (_b.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1007"
        if (_n == ((0 : go.GoInt))) {
            {
                var __tmp__ = (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr);
                var x = (_ip : go._internal.net.netip.Netip_addr.Addr);
                x._addr = __tmp__?._addr;
                x._z = __tmp__?._z;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1010"
            return (null : go.Error);
        } else if (_n == ((4 : go.GoInt))) {
            {
                var __tmp__ = go._internal.net.netip.Netip_addrfrom4.addrFrom4((_b : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__();
                var x = (_ip : go._internal.net.netip.Netip_addr.Addr);
                x._addr = __tmp__?._addr;
                x._z = __tmp__?._z;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1013"
            return (null : go.Error);
        } else if (_n == ((16 : go.GoInt))) {
            {
                var __tmp__ = go._internal.net.netip.Netip_addrfrom16.addrFrom16((_b : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__();
                var x = (_ip : go._internal.net.netip.Netip_addr.Addr);
                x._addr = __tmp__?._addr;
                x._z = __tmp__?._z;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1016"
            return (null : go.Error);
        } else if ((_n > (16 : go.GoInt) : Bool)) {
            {
                var __tmp__ = go._internal.net.netip.Netip_addrfrom16.addrFrom16(((_b.__slice__(0, (16 : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoArray<go.GoUInt8>)?.__copy__()).withZone(((_b.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__())?.__copy__();
                var x = (_ip : go._internal.net.netip.Netip_addr.Addr);
                x._addr = __tmp__?._addr;
                x._z = __tmp__?._z;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1019"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1021"
        return go._internal.errors.Errors_new_.new_(("unexpected slice size" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _ip:go._internal.net.netip.Netip_addr.Addr):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1000"
        return { _0 : _ip._marshalBinaryWithTrailingBytes((0 : go.GoInt)), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _marshalBinaryWithTrailingBytes( _ip:go._internal.net.netip.Netip_addr.Addr, _trailingBytes:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        var _b:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L979"
        {
            final __value__ = _ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {
                _b = (new go.Slice<go.GoUInt8>((_trailingBytes : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            } else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                _b = (new go.Slice<go.GoUInt8>(((4 : go.GoInt) + _trailingBytes : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L984"
                go._internal.net.netip.Netip__beputuint32._bePutUint32(_b, (_ip._addr._lo : go.GoUInt32));
            } else {
                var _z = (_ip.zone()?.__copy__() : go.GoString);
                _b = (new go.Slice<go.GoUInt8>((((16 : go.GoInt) + (_z.length) : go.GoInt) + _trailingBytes : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L988"
                go._internal.net.netip.Netip__beputuint64._bePutUint64((_b.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>), _ip._addr._hi);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L989"
                go._internal.net.netip.Netip__beputuint64._bePutUint64((_b.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), _ip._addr._lo);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L990"
                (_b.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_z);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L992"
        return _b;
    }
    @:keep
    @:tdfield
    static public function unmarshalText( _ip:go.Ref<go._internal.net.netip.Netip_addr.Addr>, _text:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _ip:go.Ref<go._internal.net.netip.Netip_addr.Addr> = _ip;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L968"
        if ((_text.length) == ((0 : go.GoInt))) {
            {
                var __tmp__ = (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr);
                var x = (_ip : go._internal.net.netip.Netip_addr.Addr);
                x._addr = __tmp__?._addr;
                x._z = __tmp__?._z;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L970"
            return (null : go.Error);
        };
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = go._internal.net.netip.Netip_parseaddr.parseAddr((_text : go.GoString)?.__copy__());
            var x = _ip;
            x._addr = @:tmpset0 __tmp__._0?.__copy__()?._addr;
            x._z = @:tmpset0 __tmp__._0?.__copy__()?._z;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L974"
        return _err;
    }
    @:keep
    @:tdfield
    static public function marshalText( _ip:go._internal.net.netip.Netip_addr.Addr):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L938"
        {
            final __value__ = _ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L940"
                return { _0 : ((go.Go.str() : go.GoString) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
            } else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                var _max = (("255.255.255.255" : go.GoString).length : go.GoInt);
                var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _max).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L944"
                return { _0 : _ip._appendTo4(_b), _1 : (null : go.Error) };
            } else {
                var _max = (("ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff%enp5s0" : go.GoString).length : go.GoInt);
                var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _max).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L948"
                if (_ip.is4In6()) {
                    _b = (_b.__append__(...((("::ffff:" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _b = _ip.unmap()._appendTo4(_b);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L951"
                    {
                        var _z = (_ip.zone()?.__copy__() : go.GoString);
                        if (_z != ((go.Go.str() : go.GoString))) {
                            _b = (_b.__append__((37 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                            _b = (_b.__append__(...(_z : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L955"
                    return { _0 : _b, _1 : (null : go.Error) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L957"
                return { _0 : _ip._appendTo6(_b), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function stringExpanded( _ip:go._internal.net.netip.Netip_addr.Addr):go.GoString {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L910"
        {
            final __value__ = _ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0) || __value__ == (go._internal.net.netip.Netip__z4._z4)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L912"
                return (_ip.string() : go.GoString)?.__copy__();
            };
        };
        {};
        var _ret = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (39 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L917"
        {
            var _i = ((0 : go.GoUInt8) : go.GoUInt8);
            while ((_i < (8 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L918"
                if ((_i > (0 : go.GoUInt8) : Bool)) {
                    _ret = (_ret.__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                };
_ret = go._internal.net.netip.Netip__appendhexpad._appendHexPad(_ret, _ip._v6u16(_i));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L925"
        if (_ip._z != (go._internal.net.netip.Netip__z6noz._z6noz)) {
            _ret = (_ret.__append__((37 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _ret = (_ret.__append__(...(_ip.zone() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L931"
        return (_ret : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _appendTo6( _ip:go._internal.net.netip.Netip_addr.Addr, _ret:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        var __tv0 = ((255 : go.GoUInt8) : go.GoUInt8), __tv1 = ((255 : go.GoUInt8) : go.GoUInt8);
var _zeroEnd = __tv1, _zeroStart = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L875"
        {
            var _i = ((0 : go.GoUInt8) : go.GoUInt8);
            while ((_i < (8 : go.GoUInt8) : Bool)) {
                var _j = (_i : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L877"
                while (((_j < (8 : go.GoUInt8) : Bool) && (_ip._v6u16(_j) == (0 : go.GoUInt16)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L878"
                    _j++;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L880"
                {
                    var _l = (_j - _i : go.GoUInt8);
                    if (((_l >= (2 : go.GoUInt8) : Bool) && (_l > (_zeroEnd - _zeroStart : go.GoUInt8) : Bool) : Bool)) {
                        {
                            final __tmp__0 = _i;
                            final __tmp__1 = _j;
                            _zeroStart = @:binopAssign __tmp__0;
                            _zeroEnd = @:binopAssign __tmp__1;
                        };
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L885"
        {
            var _i = ((0 : go.GoUInt8) : go.GoUInt8);
            while ((_i < (8 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L886"
                if (_i == (_zeroStart)) {
                    _ret = (_ret.__append__((58 : go.GoUInt8), (58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    _i = _zeroEnd;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L889"
                    if ((_i >= (8 : go.GoUInt8) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L890"
                        break;
                    };
                } else if ((_i > (0 : go.GoUInt8) : Bool)) {
                    _ret = (_ret.__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                };
_ret = go._internal.net.netip.Netip__appendhex._appendHex(_ret, _ip._v6u16(_i));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L899"
        if (_ip._z != (go._internal.net.netip.Netip__z6noz._z6noz)) {
            _ret = (_ret.__append__((37 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _ret = (_ret.__append__(...(_ip.zone() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L903"
        return _ret;
    }
    @:keep
    @:tdfield
    static public function _string6( _ip:go._internal.net.netip.Netip_addr.Addr):go.GoString {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        {};
        var _ret = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (46 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _ret = _ip._appendTo6(_ret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L870"
        return (_ret : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _appendTo4( _ip:go._internal.net.netip.Netip_addr.Addr, _ret:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        _ret = go._internal.net.netip.Netip__appenddecimal._appendDecimal(_ret, _ip._v4((0 : go.GoUInt8)));
        _ret = (_ret.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _ret = go._internal.net.netip.Netip__appenddecimal._appendDecimal(_ret, _ip._v4((1 : go.GoUInt8)));
        _ret = (_ret.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _ret = go._internal.net.netip.Netip__appenddecimal._appendDecimal(_ret, _ip._v4((2 : go.GoUInt8)));
        _ret = (_ret.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _ret = go._internal.net.netip.Netip__appenddecimal._appendDecimal(_ret, _ip._v4((3 : go.GoUInt8)));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L851"
        return _ret;
    }
    @:keep
    @:tdfield
    static public function _string4( _ip:go._internal.net.netip.Netip_addr.Addr):go.GoString {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        {};
        var _ret = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (15 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _ret = _ip._appendTo4(_ret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L840"
        return (_ret : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function appendTo( _ip:go._internal.net.netip.Netip_addr.Addr, _b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L777"
        {
            final __value__ = _ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L779"
                return _b;
            } else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L781"
                return _ip._appendTo4(_b);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L783"
                if (_ip.is4In6()) {
                    _b = (_b.__append__(...((("::ffff:" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _b = _ip.unmap()._appendTo4(_b);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L786"
                    {
                        var _z = (_ip.zone()?.__copy__() : go.GoString);
                        if (_z != ((go.Go.str() : go.GoString))) {
                            _b = (_b.__append__((37 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                            _b = (_b.__append__(...(_z : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L790"
                    return _b;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L792"
                return _ip._appendTo6(_b);
            };
        };
    }
    @:keep
    @:tdfield
    static public function string( _ip:go._internal.net.netip.Netip_addr.Addr):go.GoString {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L756"
        {
            final __value__ = _ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L758"
                return ("invalid IP" : go.GoString);
            } else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L760"
                return _ip._string4()?.__copy__();
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L762"
                if (_ip.is4In6()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L763"
                    {
                        var _z = (_ip.zone()?.__copy__() : go.GoString);
                        if (_z != ((go.Go.str() : go.GoString))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L764"
                            return (((("::ffff:" : go.GoString) + _ip.unmap()._string4()?.__copy__() : go.GoString) + ("%" : go.GoString)?.__copy__() : go.GoString) + _z?.__copy__() : go.GoString)?.__copy__();
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L766"
                            return (("::ffff:" : go.GoString) + _ip.unmap()._string4()?.__copy__() : go.GoString)?.__copy__();
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L769"
                return _ip._string6()?.__copy__();
            };
        };
    }
    @:keep
    @:tdfield
    static public function prev( _ip:go._internal.net.netip.Netip_addr.Addr):go._internal.net.netip.Netip_addr.Addr {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L732"
        if (_ip.is4()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L733"
            if ((_ip._addr._lo : go.GoUInt32) == ((0u32 : go.GoUInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L734"
                return (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr);
            };
        } else if (_ip._addr._isZero()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L737"
            return (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr);
        };
        _ip._addr = _ip._addr._subOne()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L740"
        return _ip?.__copy__();
    }
    @:keep
    @:tdfield
    static public function next( _ip:go._internal.net.netip.Netip_addr.Addr):go._internal.net.netip.Netip_addr.Addr {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        _ip._addr = _ip._addr._addOne()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L715"
        if (_ip.is4()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L716"
            if ((_ip._addr._lo : go.GoUInt32) == ((0u32 : go.GoUInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L718"
                return (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr);
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L721"
            if (_ip._addr._isZero()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L723"
                return (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L726"
        return _ip?.__copy__();
    }
    @:keep
    @:tdfield
    static public function asSlice( _ip:go._internal.net.netip.Netip_addr.Addr):go.Slice<go.GoUInt8> {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L696"
        {
            final __value__ = _ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L698"
                return (null : go.Slice<go.GoUInt8>);
            } else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                var _ret:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L701"
                go._internal.net.netip.Netip__beputuint32._bePutUint32((_ret.__slice__(0) : go.Slice<go.GoUInt8>), (_ip._addr._lo : go.GoUInt32));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L702"
                return (_ret.__slice__(0) : go.Slice<go.GoUInt8>);
            } else {
                var _ret:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L705"
                go._internal.net.netip.Netip__beputuint64._bePutUint64((_ret.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>), _ip._addr._hi);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L706"
                go._internal.net.netip.Netip__beputuint64._bePutUint64((_ret.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), _ip._addr._lo);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L707"
                return (_ret.__slice__(0) : go.Slice<go.GoUInt8>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function as4( _ip:go._internal.net.netip.Netip_addr.Addr):go.GoArray<go.GoUInt8> {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        var _a4 = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L684"
        if (((_ip._z == go._internal.net.netip.Netip__z4._z4) || _ip.is4In6() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L685"
            go._internal.net.netip.Netip__beputuint32._bePutUint32((_a4.__slice__(0) : go.Slice<go.GoUInt8>), (_ip._addr._lo : go.GoUInt32));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L686"
            return _a4 = _a4?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L688"
        if (_ip._z == (go._internal.net.netip.Netip__z0._z0)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L689"
            throw new go.AnyInterface(("As4 called on IP zero value" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L691"
        throw new go.AnyInterface(("As4 called on IPv6 address" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function as16( _ip:go._internal.net.netip.Netip_addr.Addr):go.GoArray<go.GoUInt8> {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        var _a16 = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L675"
        go._internal.net.netip.Netip__beputuint64._bePutUint64((_a16.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>), _ip._addr._hi);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L676"
        go._internal.net.netip.Netip__beputuint64._bePutUint64((_a16.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), _ip._addr._lo);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L677"
        return _a16 = _a16?.__copy__();
    }
    @:keep
    @:tdfield
    static public function prefix( _ip:go._internal.net.netip.Netip_addr.Addr, _b:go.GoInt):{ var _0 : go._internal.net.netip.Netip_prefix.Prefix; var _1 : go.Error; } {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L643"
        if ((_b < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L644"
            return { _0 : (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), _1 : go._internal.errors.Errors_new_.new_(("negative Prefix bits" : go.GoString)) };
        };
        var _effectiveBits = (_b : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L647"
        {
            final __value__ = _ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L649"
                return { _0 : (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), _1 : (null : go.Error) };
            } else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L651"
                if ((_b > (32 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L652"
                    return { _0 : (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), _1 : go._internal.errors.Errors_new_.new_(((("prefix length " : go.GoString) + go._internal.internal.itoa.Itoa_itoa.itoa(_b)?.__copy__() : go.GoString) + (" too large for IPv4" : go.GoString)?.__copy__() : go.GoString)?.__copy__()) };
                };
                _effectiveBits = (_effectiveBits + ((96 : go.GoInt)) : go.GoInt);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L656"
                if ((_b > (128 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L657"
                    return { _0 : (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), _1 : go._internal.errors.Errors_new_.new_(((("prefix length " : go.GoString) + go._internal.internal.itoa.Itoa_itoa.itoa(_b)?.__copy__() : go.GoString) + (" too large for IPv6" : go.GoString)?.__copy__() : go.GoString)?.__copy__()) };
                };
            };
        };
        _ip._addr = _ip._addr._and(go._internal.net.netip.Netip__mask6._mask6(_effectiveBits)?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L661"
        return { _0 : go._internal.net.netip.Netip_prefixfrom.prefixFrom(_ip?.__copy__(), _b)?.__copy__(), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function isUnspecified( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L634"
        return ((new go.AnyInterface(_ip, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr)) == new go.AnyInterface(go._internal.net.netip.Netip_ipv4unspecified.iPv4Unspecified(), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr))) || (new go.AnyInterface(_ip, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr)) == new go.AnyInterface(go._internal.net.netip.Netip_ipv6unspecified.iPv6Unspecified(), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr))) : Bool);
    }
    @:keep
    @:tdfield
    static public function isPrivate( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L612"
        if (_ip.is4()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L615"
            return ((_ip._v4((0 : go.GoUInt8)) == ((10 : go.GoUInt8)) || (((_ip._v4((0 : go.GoUInt8)) == (172 : go.GoUInt8)) && ((_ip._v4((1 : go.GoUInt8)) & (240 : go.GoUInt8) : go.GoUInt8) == (16 : go.GoUInt8)) : Bool)) : Bool) || (((_ip._v4((0 : go.GoUInt8)) == (192 : go.GoUInt8)) && (_ip._v4((1 : go.GoUInt8)) == (168 : go.GoUInt8)) : Bool)) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L620"
        if (_ip.is6()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L623"
            return (_ip._v6((0 : go.GoUInt8)) & (254 : go.GoUInt8) : go.GoUInt8) == ((252 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L626"
        return false;
    }
    @:keep
    @:tdfield
    static public function isGlobalUnicast( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L589"
        if (_ip._z == (go._internal.net.netip.Netip__z0._z0)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L591"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L596"
        if ((_ip.is4() && (((new go.AnyInterface(_ip, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr)) == new go.AnyInterface(go._internal.net.netip.Netip_ipv4unspecified.iPv4Unspecified(), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr))) || (new go.AnyInterface(_ip, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr)) == new go.AnyInterface(go._internal.net.netip.Netip_addrfrom4.addrFrom4((new go.GoArray<go.GoUInt8>(4, 4, ...[(255 : go.GoUInt8), (255 : go.GoUInt8), (255 : go.GoUInt8), (255 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__()), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr))) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L597"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L600"
        return (((new go.AnyInterface(_ip, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr)) != new go.AnyInterface(go._internal.net.netip.Netip_ipv6unspecified.iPv6Unspecified(), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr)) && !_ip.isLoopback() : Bool) && !_ip.isMulticast() : Bool) && !_ip.isLinkLocalUnicast() : Bool);
    }
    @:keep
    @:tdfield
    static public function isLinkLocalMulticast( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L568"
        if (_ip.is4()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L569"
            return ((_ip._v4((0 : go.GoUInt8)) == ((224 : go.GoUInt8)) && _ip._v4((1 : go.GoUInt8)) == ((0 : go.GoUInt8)) : Bool) && (_ip._v4((2 : go.GoUInt8)) == (0 : go.GoUInt8)) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L573"
        if (_ip.is6()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L574"
            return (_ip._v6u16((0 : go.GoUInt8)) & (65295 : go.GoUInt16) : go.GoUInt16) == ((65282 : go.GoUInt16));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L576"
        return false;
    }
    @:keep
    @:tdfield
    static public function isInterfaceLocalMulticast( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L558"
        if (_ip.is6()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L559"
            return (_ip._v6u16((0 : go.GoUInt8)) & (65295 : go.GoUInt16) : go.GoUInt16) == ((65281 : go.GoUInt16));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L561"
        return false;
    }
    @:keep
    @:tdfield
    static public function isMulticast( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L542"
        if (_ip.is4()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L543"
            return (_ip._v4((0 : go.GoUInt8)) & (240 : go.GoUInt8) : go.GoUInt8) == ((224 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L547"
        if (_ip.is6()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L548"
            return (_ip._addr._hi >> (56i64 : go.GoUInt64) : go.GoUInt64) == ((255i64 : go.GoUInt64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L550"
        return false;
    }
    @:keep
    @:tdfield
    static public function isLoopback( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L527"
        if (_ip.is4()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L528"
            return _ip._v4((0 : go.GoUInt8)) == ((127 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L532"
        if (_ip.is6()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L533"
            return ((_ip._addr._hi == (0i64 : go.GoUInt64)) && (_ip._addr._lo == (1i64 : go.GoUInt64)) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L535"
        return false;
    }
    @:keep
    @:tdfield
    static public function isLinkLocalUnicast( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L512"
        if (_ip.is4()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L513"
            return ((_ip._v4((0 : go.GoUInt8)) == (169 : go.GoUInt8)) && (_ip._v4((1 : go.GoUInt8)) == (254 : go.GoUInt8)) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L517"
        if (_ip.is6()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L518"
            return (_ip._v6u16((0 : go.GoUInt8)) & (65472 : go.GoUInt16) : go.GoUInt16) == ((65152 : go.GoUInt16));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L520"
        return false;
    }
    @:keep
    @:tdfield
    static public function _hasZone( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L505"
        return ((_ip._z != (go._internal.net.netip.Netip__z0._z0) && _ip._z != (go._internal.net.netip.Netip__z4._z4) : Bool) && (_ip._z != go._internal.net.netip.Netip__z6noz._z6noz) : Bool);
    }
    @:keep
    @:tdfield
    static public function _withoutZone( _ip:go._internal.net.netip.Netip_addr.Addr):go._internal.net.netip.Netip_addr.Addr {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L496"
        if (!_ip.is6()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L497"
            return _ip?.__copy__();
        };
        _ip._z = go._internal.net.netip.Netip__z6noz._z6noz;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L500"
        return _ip?.__copy__();
    }
    @:keep
    @:tdfield
    static public function withZone( _ip:go._internal.net.netip.Netip_addr.Addr, _zone:go.GoString):go._internal.net.netip.Netip_addr.Addr {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L482"
        if (!_ip.is6()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L483"
            return _ip?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L485"
        if (_zone == ((go.Go.str() : go.GoString))) {
            _ip._z = go._internal.net.netip.Netip__z6noz._z6noz;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L487"
            return _ip?.__copy__();
        };
        _ip._z = go._internal.internal.intern.Intern_getbystring.getByString(_zone?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L490"
        return _ip?.__copy__();
    }
    @:keep
    @:tdfield
    static public function unmap( _ip:go._internal.net.netip.Netip_addr.Addr):go._internal.net.netip.Netip_addr.Addr {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L472"
        if (_ip.is4In6()) {
            _ip._z = go._internal.net.netip.Netip__z4._z4;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L475"
        return _ip?.__copy__();
    }
    @:keep
    @:tdfield
    static public function is6( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L464"
        return ((_ip._z != go._internal.net.netip.Netip__z0._z0) && (_ip._z != go._internal.net.netip.Netip__z4._z4) : Bool);
    }
    @:keep
    @:tdfield
    static public function is4In6( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L458"
        return ((_ip.is6() && _ip._addr._hi == ((0i64 : go.GoUInt64)) : Bool) && ((_ip._addr._lo >> (32i64 : go.GoUInt64) : go.GoUInt64) == (65535i64 : go.GoUInt64)) : Bool);
    }
    @:keep
    @:tdfield
    static public function is4( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L453"
        return _ip._z == (go._internal.net.netip.Netip__z4._z4);
    }
    @:keep
    @:tdfield
    static public function less( _ip:go._internal.net.netip.Netip_addr.Addr, _ip2:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L447"
        return _ip.compare(_ip2?.__copy__()) == ((-1 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function compare( _ip:go._internal.net.netip.Netip_addr.Addr, _ip2:go._internal.net.netip.Netip_addr.Addr):go.GoInt {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        var __tv0 = (_ip.bitLen() : go.GoInt), __tv1 = (_ip2.bitLen() : go.GoInt);
var _f2 = __tv1, _f1 = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L412"
        if ((_f1 < _f2 : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L413"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L415"
        if ((_f1 > _f2 : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L416"
            return (1 : go.GoInt);
        };
        var __tv0 = (_ip._addr._hi : go.GoUInt64), __tv1 = (_ip2._addr._hi : go.GoUInt64);
var _hi2 = __tv1, _hi1 = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L419"
        if ((_hi1 < _hi2 : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L420"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L422"
        if ((_hi1 > _hi2 : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L423"
            return (1 : go.GoInt);
        };
        var __tv0 = (_ip._addr._lo : go.GoUInt64), __tv1 = (_ip2._addr._lo : go.GoUInt64);
var _lo2 = __tv1, _lo1 = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L426"
        if ((_lo1 < _lo2 : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L427"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L429"
        if ((_lo1 > _lo2 : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L430"
            return (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L432"
        if (_ip.is6()) {
            var __tv0 = (_ip.zone()?.__copy__() : go.GoString), __tv1 = (_ip2.zone()?.__copy__() : go.GoString);
var _zb = __tv1, _za = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L434"
            if ((_za < _zb : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L435"
                return (-1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L437"
            if ((_za > _zb : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L438"
                return (1 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L441"
        return (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function zone( _ip:go._internal.net.netip.Netip_addr.Addr):go.GoString {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L400"
        if (({
            final value = _ip._z;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L401"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_ip._z.get(), go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString), _1 : true };
        } catch(__exception__) {
            { _0 : ("" : go.GoString), _1 : false };
        }, _zone = __tmp__._0, __0 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L404"
        return _zone?.__copy__();
    }
    @:keep
    @:tdfield
    static public function bitLen( _ip:go._internal.net.netip.Netip_addr.Addr):go.GoInt {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L389"
        {
            final __value__ = _ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L391"
                return (0 : go.GoInt);
            } else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L393"
                return (32 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L395"
        return (128 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function isValid( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L381"
        return _ip._z != (go._internal.net.netip.Netip__z0._z0);
    }
    @:keep
    @:tdfield
    static public function _isZero( _ip:go._internal.net.netip.Netip_addr.Addr):Bool {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L375"
        return _ip._z == (go._internal.net.netip.Netip__z0._z0);
    }
    @:keep
    @:tdfield
    static public function _v6u16( _ip:go._internal.net.netip.Netip_addr.Addr, _i:go.GoUInt8):go.GoUInt16 {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L364"
        return (((_ip._addr._halves()[((((_i / (4 : go.GoUInt8) : go.GoUInt8)) % (2 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]).value >> (((((3 : go.GoUInt8) - (_i % (4 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8)) * (16 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt64) : go.GoUInt16);
    }
    @:keep
    @:tdfield
    static public function _v6( _ip:go._internal.net.netip.Netip_addr.Addr, _i:go.GoUInt8):go.GoUInt8 {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L358"
        return (((_ip._addr._halves()[((((_i / (8 : go.GoUInt8) : go.GoUInt8)) % (2 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]).value >> (((((7 : go.GoUInt8) - (_i % (8 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8)) * (8 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt64) : go.GoUInt8);
    }
    @:keep
    @:tdfield
    static public function _v4( _ip:go._internal.net.netip.Netip_addr.Addr, _i:go.GoUInt8):go.GoUInt8 {
        @:recv var _ip:go._internal.net.netip.Netip_addr.Addr = _ip?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L352"
        return ((_ip._addr._lo >> (((((3 : go.GoUInt8) - _i : go.GoUInt8)) * (8 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt64) : go.GoUInt8);
    }
}
