package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.Name_asInterface) class Name_static_extension {
    @:keep
    @:tdfield
    static public function _unpackCompressed( _n:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name>, _msg:go.Slice<go.GoUInt8>, _off:go.GoInt, _allowCompression:Bool):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _n:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name> = _n;
        var loopBreak = false;
        var _name_178:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _ptr_177:go.GoInt = (0 : go.GoInt);
        var _c1_183:go.GoUInt8 = (0 : go.GoUInt8);
        var _v_182:go.GoUInt8 = (0 : go.GoUInt8);
        var _endOff_180:go.GoInt = (0 : go.GoInt);
        var _c_179:go.GoInt = (0 : go.GoInt);
        var _iterator_3235033_181:go.GoInt = (0 : go.GoInt);
        var _newOff_176:go.GoInt = (0 : go.GoInt);
        var _currOff_175:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _currOff_175 = _off;
                    _newOff_176 = _off;
                    _name_178 = ((@:checkr _n ?? throw "null pointer dereference").data.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
                    _gotoNext = 3234620i64;
                } else if (__value__ == (3234620i64)) {
                    0i64;
                    loopBreak = false;
                    _gotoNext = 3234627i64;
                } else if (__value__ == (3234627i64)) {
                    //"file:///#L0"
                    if (!loopBreak) {
                        _gotoNext = 3234631i64;
                    } else {
                        _gotoNext = 3235690i64;
                    };
                } else if (__value__ == (3234631i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2025"
                    if ((_currOff_175 >= (_msg.length) : Bool)) {
                        _gotoNext = 3234658i64;
                    } else {
                        _gotoNext = 3234692i64;
                    };
                } else if (__value__ == (3234658i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2026"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errbaselen._errBaseLen };
                    _gotoNext = 3234692i64;
                } else if (__value__ == (3234692i64)) {
                    _c_179 = (_msg[(_currOff_175 : go.GoInt)] : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2029"
                    _currOff_175++;
                    _gotoNext = 3234729i64;
                } else if (__value__ == (3234729i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2030"
                    {
                        final __value__ = (_c_179 & (192 : go.GoInt) : go.GoInt);
                        if (__value__ == ((0 : go.GoInt))) {
                            _gotoNext = 3234749i64;
                        } else if (__value__ == ((192 : go.GoInt))) {
                            _gotoNext = 3235220i64;
                        } else {
                            _gotoNext = 3235603i64;
                        };
                    };
                } else if (__value__ == (3234749i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2032"
                    if (_c_179 == ((0 : go.GoInt))) {
                        _gotoNext = 3234794i64;
                    } else {
                        _gotoNext = 3234869i64;
                    };
                } else if (__value__ == (3234794i64)) {
                    loopBreak = true;
                    _gotoNext = 3234627i64;
                } else if (__value__ == (3234869i64)) {
                    _endOff_180 = (_currOff_175 + _c_179 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2037"
                    if ((_endOff_180 > (_msg.length) : Bool)) {
                        _gotoNext = 3234915i64;
                    } else {
                        _gotoNext = 3235021i64;
                    };
                } else if (__value__ == (3234915i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2038"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errcalclen._errCalcLen };
                    _gotoNext = 3235021i64;
                } else if (__value__ == (3235021i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2043"
                    if ((0i64 : go.GoInt) < ((_msg.__slice__(_currOff_175, _endOff_180) : go.Slice<go.GoUInt8>).length)) {
                        _gotoNext = 3235119i64;
                    } else {
                        _gotoNext = 3235126i64;
                    };
                } else if (__value__ == (3235025i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2043"
                    _iterator_3235033_181++;
                    _gotoNext = 3235120i64;
                } else if (__value__ == (3235059i64)) {
                    _v_182 = (_msg.__slice__(_currOff_175, _endOff_180) : go.Slice<go.GoUInt8>)[(_iterator_3235033_181 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2044"
                    if (_v_182 == ((46 : go.GoUInt8))) {
                        _gotoNext = 3235077i64;
                    } else {
                        _gotoNext = 3235025i64;
                    };
                } else if (__value__ == (3235077i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2045"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errinvalidname._errInvalidName };
                    _gotoNext = 3235025i64;
                } else if (__value__ == (3235119i64)) {
                    _gotoNext = 3235119i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = (_msg.__slice__(_currOff_175, _endOff_180) : go.Slice<go.GoUInt8>)[(0i64 : go.GoInt)];
                        _iterator_3235033_181 = @:binopAssign __tmp__0;
                        _v_182 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 3235120i64;
                } else if (__value__ == (3235120i64)) {
                    //"file:///#L0"
                    if (_iterator_3235033_181 < ((_msg.__slice__(_currOff_175, _endOff_180) : go.Slice<go.GoUInt8>).length)) {
                        _gotoNext = 3235059i64;
                    } else {
                        _gotoNext = 3235126i64;
                    };
                } else if (__value__ == (3235126i64)) {
                    _name_178 = (_name_178.__append__(...((_msg.__slice__(_currOff_175, _endOff_180) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _name_178 = (_name_178.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    _currOff_175 = _endOff_180;
                    _gotoNext = 3234627i64;
                } else if (__value__ == (3235220i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2053"
                    if (!_allowCompression) {
                        _gotoNext = 3235266i64;
                    } else {
                        _gotoNext = 3235309i64;
                    };
                } else if (__value__ == (3235266i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2054"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errcompressedsrv._errCompressedSRV };
                    _gotoNext = 3235309i64;
                } else if (__value__ == (3235309i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2056"
                    if ((_currOff_175 >= (_msg.length) : Bool)) {
                        _gotoNext = 3235332i64;
                    } else {
                        _gotoNext = 3235372i64;
                    };
                } else if (__value__ == (3235332i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2057"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errinvalidptr._errInvalidPtr };
                    _gotoNext = 3235372i64;
                } else if (__value__ == (3235372i64)) {
                    _c1_183 = _msg[(_currOff_175 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2060"
                    _currOff_175++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2061"
                    if (_ptr_177 == ((0 : go.GoInt))) {
                        _gotoNext = 3235419i64;
                    } else {
                        _gotoNext = 3235510i64;
                    };
                } else if (__value__ == (3235419i64)) {
                    _newOff_176 = _currOff_175;
                    _gotoNext = 3235510i64;
                } else if (__value__ == (3235510i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2065"
                    {
                        _ptr_177++;
                        if ((_ptr_177 > (10 : go.GoInt) : Bool)) {
                            _gotoNext = 3235529i64;
                        } else {
                            _gotoNext = 3235569i64;
                        };
                    };
                } else if (__value__ == (3235529i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2066"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errtoomanyptr._errTooManyPtr };
                    _gotoNext = 3235569i64;
                } else if (__value__ == (3235569i64)) {
                    _currOff_175 = ((((_c_179 ^ (192 : go.GoInt) : go.GoInt)) << (8i64 : go.GoUInt64) : go.GoInt) | (_c1_183 : go.GoInt) : go.GoInt);
                    _gotoNext = 3234627i64;
                } else if (__value__ == (3235603i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2071"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errreserved._errReserved };
                    _gotoNext = 3234627i64;
                } else if (__value__ == (3235690i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2074"
                    if ((_name_178.length) == ((0 : go.GoInt))) {
                        _gotoNext = 3235708i64;
                    } else {
                        _gotoNext = 3235741i64;
                    };
                } else if (__value__ == (3235708i64)) {
                    _name_178 = (_name_178.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    _gotoNext = 3235741i64;
                } else if (__value__ == (3235741i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2077"
                    if (((_name_178.length) > (254 : go.GoInt) : Bool)) {
                        _gotoNext = 3235774i64;
                    } else {
                        _gotoNext = 3235809i64;
                    };
                } else if (__value__ == (3235774i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2078"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errnametoolong._errNameTooLong };
                    _gotoNext = 3235809i64;
                } else if (__value__ == (3235809i64)) {
                    (@:checkr _n ?? throw "null pointer dereference").length_ = (_name_178.length : go.GoUInt8);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2081"
                    if (_ptr_177 == ((0 : go.GoInt))) {
                        _gotoNext = 3235850i64;
                    } else {
                        _gotoNext = 3235875i64;
                    };
                } else if (__value__ == (3235850i64)) {
                    _newOff_176 = _currOff_175;
                    _gotoNext = 3235875i64;
                } else if (__value__ == (3235875i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2084"
                    return { _0 : _newOff_176, _1 : (null : go.Error) };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function _unpack( _n:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name>, _msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _n:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name> = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2005"
        return _n._unpackCompressed(_msg, _off, true);
    }
    @:keep
    @:tdfield
    static public function _pack( _n:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name>, _msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _n:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name> = _n;
        var _oldMsg = _msg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1943"
        if (((@:checkr _n ?? throw "null pointer dereference").length_ > (254 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1944"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errnametoolong._errNameTooLong };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1948"
        if ((((@:checkr _n ?? throw "null pointer dereference").length_ == (0 : go.GoUInt8)) || ((@:checkr _n ?? throw "null pointer dereference").data[(((@:checkr _n ?? throw "null pointer dereference").length_ - (1 : go.GoUInt8) : go.GoUInt8) : go.GoInt)] != (46 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1949"
            return { _0 : _oldMsg, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errnoncanonicalname._errNonCanonicalName };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1953"
        if ((((@:checkr _n ?? throw "null pointer dereference").data[(0 : go.GoInt)] == (46 : go.GoUInt8)) && ((@:checkr _n ?? throw "null pointer dereference").length_ == (1 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1954"
            return { _0 : (_msg.__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1958"
        {
            var __tv0 = (0 : go.GoInt), __tv1 = (0 : go.GoInt);
var _begin = __tv1, _i = __tv0;
            while ((_i < ((@:checkr _n ?? throw "null pointer dereference").length_ : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1960"
                if ((@:checkr _n ?? throw "null pointer dereference").data[(_i : go.GoInt)] == ((46 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1964"
                    if (((_i - _begin : go.GoInt) >= (64 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1965"
                        return { _0 : _oldMsg, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errsegtoolong._errSegTooLong };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1969"
                    if ((_i - _begin : go.GoInt) == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1970"
                        return { _0 : _oldMsg, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errzeroseglen._errZeroSegLen };
                    };
                    _msg = (_msg.__append__(((_i - _begin : go.GoInt) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1975"
                    {
                        var _j = (_begin : go.GoInt);
                        while ((_j < _i : Bool)) {
                            _msg = (_msg.__append__((@:checkr _n ?? throw "null pointer dereference").data[(_j : go.GoInt)]) : go.Slice<go.GoUInt8>);
                            _j++;
                        };
                    };
                    _begin = (_i + (1 : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1980"
                    {
                        _i++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1986"
                if (((((_i == (0 : go.GoInt)) || ((@:checkr _n ?? throw "null pointer dereference").data[(_i - (1 : go.GoInt) : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) && (_compression != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1987"
                    {
                        var __tmp__ = (_compression != null && _compression.__exists__((((@:checkr _n ?? throw "null pointer dereference").data.__slice__(_i) : go.Slice<go.GoUInt8>) : go.GoString).__copy__()) ? { _0 : _compression[(((@:checkr _n ?? throw "null pointer dereference").data.__slice__(_i) : go.Slice<go.GoUInt8>) : go.GoString).__copy__()], _1 : true } : { _0 : (0 : go.GoInt), _1 : false }), _ptr:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
                        if (_ok) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1990"
                            return { _0 : (_msg.__append__((((_ptr >> (8i64 : go.GoUInt64) : go.GoInt) | (192 : go.GoInt) : go.GoInt) : go.GoUInt8), (_ptr : go.GoUInt8)) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1995"
                    if (((_msg.length) <= ((16383 : go.GoUInt16) : go.GoInt) : Bool)) {
                        _compression[(((@:checkr _n ?? throw "null pointer dereference").data.__slice__(_i) : go.Slice<go.GoUInt8>) : go.GoString)] = ((_msg.length) - _compressionOff : go.GoInt);
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2000"
        return { _0 : (_msg.__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function goString( _n:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name>):go.GoString {
        @:recv var _n:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name> = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1930"
        return ((("dnsmessage.MustNewName(\"" : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printstring._printString(((@:checkr _n ?? throw "null pointer dereference").data.__slice__(0, (@:checkr _n ?? throw "null pointer dereference").length_) : go.Slice<go.GoUInt8>))?.__copy__() : go.GoString) + ("\")" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function string( _n:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name):go.GoString {
        @:recv var _n:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1925"
        return ((_n.data.__slice__(0, _n.length_) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
}
