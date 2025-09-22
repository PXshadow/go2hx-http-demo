package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.net.netip.Netip.AddrPort_asInterface) class AddrPort_static_extension {
    @:keep
    @:tdfield
    static public function unmarshalBinary( _p:go.Ref<go._internal.net.netip.Netip_addrport.AddrPort>, _b:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _p:go.Ref<go._internal.net.netip.Netip_addrport.AddrPort> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1208"
        if (((_b.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1209"
            return go._internal.errors.Errors_new_.new_(("unexpected slice size" : go.GoString));
        };
        var _addr:go._internal.net.netip.Netip_addr.Addr = ({} : go._internal.net.netip.Netip_addr.Addr);
        var _err = (_addr.unmarshalBinary((_b.__slice__(0, ((_b.length) - (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1213"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1214"
            return _err;
        };
        {
            var __tmp__ = go._internal.net.netip.Netip_addrportfrom.addrPortFrom(_addr?.__copy__(), go._internal.net.netip.Netip__leuint16._leUint16((_b.__slice__(((_b.length) - (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>)))?.__copy__();
            var x = (_p : go._internal.net.netip.Netip_addrport.AddrPort);
            x._ip = __tmp__?._ip;
            x._port = __tmp__?._port;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1217"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _p:go._internal.net.netip.Netip_addrport.AddrPort):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go._internal.net.netip.Netip_addrport.AddrPort = _p?.__copy__();
        var _b = _p.addr()._marshalBinaryWithTrailingBytes((2 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1201"
        go._internal.net.netip.Netip__leputuint16._lePutUint16((_b.__slice__(((_b.length) - (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>), _p.port());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1202"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function unmarshalText( _p:go.Ref<go._internal.net.netip.Netip_addrport.AddrPort>, _text:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _p:go.Ref<go._internal.net.netip.Netip_addrport.AddrPort> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1187"
        if ((_text.length) == ((0 : go.GoInt))) {
            {
                var __tmp__ = (new go._internal.net.netip.Netip_addrport.AddrPort() : go._internal.net.netip.Netip_addrport.AddrPort);
                var x = (_p : go._internal.net.netip.Netip_addrport.AddrPort);
                x._ip = __tmp__?._ip;
                x._port = __tmp__?._port;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1189"
            return (null : go.Error);
        };
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = go._internal.net.netip.Netip_parseaddrport.parseAddrPort((_text : go.GoString)?.__copy__());
            var x = _p;
            x._ip = @:tmpset0 __tmp__._0?.__copy__()?._ip;
            x._port = @:tmpset0 __tmp__._0?.__copy__()?._port;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1193"
        return _err;
    }
    @:keep
    @:tdfield
    static public function marshalText( _p:go._internal.net.netip.Netip_addrport.AddrPort):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _p:go._internal.net.netip.Netip_addrport.AddrPort = _p?.__copy__();
        var _max:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1171"
        {
            final __value__ = _p._ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {} else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                _max = ((("255.255.255.255:65535" : go.GoString) : go.GoString).length);
            } else {
                _max = ((("[ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff%enp5s0]:65535" : go.GoString) : go.GoString).length);
            };
        };
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _max).__setNumber32__() : go.Slice<go.GoUInt8>);
        _b = _p.appendTo(_b);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1180"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function appendTo( _p:go._internal.net.netip.Netip_addrport.AddrPort, _b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _p:go._internal.net.netip.Netip_addrport.AddrPort = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1142"
        {
            final __value__ = _p._ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1144"
                return _b;
            } else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                _b = _p._ip._appendTo4(_b);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1148"
                if (_p._ip.is4In6()) {
                    _b = (_b.__append__(...((("[::ffff:" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _b = _p._ip.unmap()._appendTo4(_b);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1151"
                    {
                        var _z = (_p._ip.zone()?.__copy__() : go.GoString);
                        if (_z != ((go.Go.str() : go.GoString))) {
                            _b = (_b.__append__((37 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                            _b = (_b.__append__(...(_z : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        };
                    };
                } else {
                    _b = (_b.__append__((91 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    _b = _p._ip._appendTo6(_b);
                };
                _b = (_b.__append__((93 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            };
        };
        _b = (_b.__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = go._internal.strconv.Strconv_appenduint.appendUint(_b, (_p._port : go.GoUInt64), (10 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1163"
        return _b;
    }
    @:keep
    @:tdfield
    static public function string( _p:go._internal.net.netip.Netip_addrport.AddrPort):go.GoString {
        @:recv var _p:go._internal.net.netip.Netip_addrport.AddrPort = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1111"
        {
            final __value__ = _p._ip._z;
            if (__value__ == (go._internal.net.netip.Netip__z0._z0)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1113"
                return ("invalid AddrPort" : go.GoString);
            } else if (__value__ == (go._internal.net.netip.Netip__z4._z4)) {
                var _a = _p._ip.as4()?.__copy__();
                var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (21 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1117"
                for (_i => _ in _a.__copy__()) {
                    _buf = go._internal.strconv.Strconv_appenduint.appendUint(_buf, (_a[(_i : go.GoInt)] : go.GoUInt64), (10 : go.GoInt));
                    _buf = (_buf.__append__(("...:" : go.GoString)[(_i : go.GoInt)]) : go.Slice<go.GoUInt8>);
                };
                _buf = go._internal.strconv.Strconv_appenduint.appendUint(_buf, (_p._port : go.GoUInt64), (10 : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1122"
                return (_buf : go.GoString)?.__copy__();
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1125"
                return go._internal.net.netip.Netip__joinhostport._joinHostPort((_p._ip.string() : go.GoString)?.__copy__(), go._internal.internal.itoa.Itoa_itoa.itoa((_p._port : go.GoInt))?.__copy__())?.__copy__();
            };
        };
    }
    @:keep
    @:tdfield
    static public function isValid( _p:go._internal.net.netip.Netip_addrport.AddrPort):Bool {
        @:recv var _p:go._internal.net.netip.Netip_addrport.AddrPort = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1108"
        return _p._ip.isValid();
    }
    @:keep
    @:tdfield
    static public function port( _p:go._internal.net.netip.Netip_addrport.AddrPort):go.GoUInt16 {
        @:recv var _p:go._internal.net.netip.Netip_addrport.AddrPort = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1038"
        return _p._port;
    }
    @:keep
    @:tdfield
    static public function addr( _p:go._internal.net.netip.Netip_addrport.AddrPort):go._internal.net.netip.Netip_addr.Addr {
        @:recv var _p:go._internal.net.netip.Netip_addrport.AddrPort = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1035"
        return _p._ip?.__copy__();
    }
}
