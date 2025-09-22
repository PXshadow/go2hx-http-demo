package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
@:keep @:allow(go._internal.strconv.Strconv.T_decimal_asInterface) class T_decimal_static_extension {
    @:keep
    @:tdfield
    static public function roundedInteger( _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>):go.GoUInt64 {
        @:recv var _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L400"
        if (((@:checkr _a ?? throw "null pointer dereference")._dp > (20 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L401"
            return (-1i64 : go.GoUInt64);
        };
        var _i:go.GoInt = (0 : go.GoInt);
        var _n = ((0i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L405"
        {
            _i = (0 : go.GoInt);
            while (((_i < (@:checkr _a ?? throw "null pointer dereference")._dp : Bool) && (_i < (@:checkr _a ?? throw "null pointer dereference")._nd : Bool) : Bool)) {
                _n = ((_n * (10i64 : go.GoUInt64) : go.GoUInt64) + (((@:checkr _a ?? throw "null pointer dereference")._d[(_i : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8) : go.GoUInt64) : go.GoUInt64);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L408"
        while ((_i < (@:checkr _a ?? throw "null pointer dereference")._dp : Bool)) {
            _n = (_n * ((10i64 : go.GoUInt64)) : go.GoUInt64);
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L411"
        if (go._internal.strconv.Strconv__shouldroundup._shouldRoundUp(_a, (@:checkr _a ?? throw "null pointer dereference")._dp)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L412"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L414"
        return _n;
    }
    @:keep
    @:tdfield
    static public function roundUp( _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _nd:go.GoInt):Void {
        @:recv var _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L376"
        if (((_nd < (0 : go.GoInt) : Bool) || (_nd >= (@:checkr _a ?? throw "null pointer dereference")._nd : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L377"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L381"
        {
            var _i = (_nd - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                var _c = ((@:checkr _a ?? throw "null pointer dereference")._d[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L383"
                if ((_c < (57 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L384"
                    (@:checkr _a ?? throw "null pointer dereference")._d[(_i : go.GoInt)]++;
                    (@:checkr _a ?? throw "null pointer dereference")._nd = (_i + (1 : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L386"
                    return;
                };
                _i--;
            };
        };
        (@:checkr _a ?? throw "null pointer dereference")._d[(0 : go.GoInt)] = (49 : go.GoUInt8);
        (@:checkr _a ?? throw "null pointer dereference")._nd = (1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L394"
        (@:checkr _a ?? throw "null pointer dereference")._dp++;
    }
    @:keep
    @:tdfield
    static public function roundDown( _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _nd:go.GoInt):Void {
        @:recv var _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L367"
        if (((_nd < (0 : go.GoInt) : Bool) || (_nd >= (@:checkr _a ?? throw "null pointer dereference")._nd : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L368"
            return;
        };
        (@:checkr _a ?? throw "null pointer dereference")._nd = _nd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L371"
        go._internal.strconv.Strconv__trim._trim(_a);
    }
    @:keep
    @:tdfield
    static public function round( _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _nd:go.GoInt):Void {
        @:recv var _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L355"
        if (((_nd < (0 : go.GoInt) : Bool) || (_nd >= (@:checkr _a ?? throw "null pointer dereference")._nd : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L356"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L358"
        if (go._internal.strconv.Strconv__shouldroundup._shouldRoundUp(_a, _nd)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L359"
            _a.roundUp(_nd);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L361"
            _a.roundDown(_nd);
        };
    }
    @:keep
    @:tdfield
    static public function shift( _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _k:go.GoInt):Void {
        @:recv var _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L316"
        if ((@:checkr _a ?? throw "null pointer dereference")._nd == ((0 : go.GoInt))) {} else if ((_k > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L320"
            while ((_k > (28 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L321"
                go._internal.strconv.Strconv__leftshift._leftShift(_a, (28u32 : go.GoUInt));
                _k = (_k - ((28 : go.GoInt)) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L324"
            go._internal.strconv.Strconv__leftshift._leftShift(_a, (_k : go.GoUInt));
        } else if ((_k < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L326"
            while ((_k < (-28 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L327"
                go._internal.strconv.Strconv__rightshift._rightShift(_a, (28u32 : go.GoUInt));
                _k = (_k + ((28 : go.GoInt)) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L330"
            go._internal.strconv.Strconv__rightshift._rightShift(_a, (-_k : go.GoUInt));
        };
    }
    @:keep
    @:tdfield
    static public function assign( _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _v:go.GoUInt64):Void {
        @:recv var _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal> = _a;
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(24, 24).__setNumber32__();
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L86"
        while ((_v > (0i64 : go.GoUInt64) : Bool)) {
            var _v1 = (_v / (10i64 : go.GoUInt64) : go.GoUInt64);
            _v = (_v - (((10i64 : go.GoUInt64) * _v1 : go.GoUInt64)) : go.GoUInt64);
            _buf[(_n : go.GoInt)] = ((_v + (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L90"
            _n++;
            _v = _v1;
        };
        (@:checkr _a ?? throw "null pointer dereference")._nd = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L96"
        {
            _n--;
            while ((_n >= (0 : go.GoInt) : Bool)) {
                (@:checkr _a ?? throw "null pointer dereference")._d[((@:checkr _a ?? throw "null pointer dereference")._nd : go.GoInt)] = _buf[(_n : go.GoInt)];
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L98"
                (@:checkr _a ?? throw "null pointer dereference")._nd++;
                _n--;
            };
        };
        (@:checkr _a ?? throw "null pointer dereference")._dp = (@:checkr _a ?? throw "null pointer dereference")._nd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L101"
        go._internal.strconv.Strconv__trim._trim(_a);
    }
    @:keep
    @:tdfield
    static public function string( _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>):go.GoString {
        @:recv var _a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal> = _a;
        var _n = ((10 : go.GoInt) + (@:checkr _a ?? throw "null pointer dereference")._nd : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L24"
        if (((@:checkr _a ?? throw "null pointer dereference")._dp > (0 : go.GoInt) : Bool)) {
            _n = (_n + ((@:checkr _a ?? throw "null pointer dereference")._dp) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L27"
        if (((@:checkr _a ?? throw "null pointer dereference")._dp < (0 : go.GoInt) : Bool)) {
            _n = (_n + (-(@:checkr _a ?? throw "null pointer dereference")._dp) : go.GoInt);
        };
        var _buf = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _w = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L33"
        if ((@:checkr _a ?? throw "null pointer dereference")._nd == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L35"
            return ("0" : go.GoString);
        } else if (((@:checkr _a ?? throw "null pointer dereference")._dp <= (0 : go.GoInt) : Bool)) {
            _buf[(_w : go.GoInt)] = (48 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L40"
            _w++;
            _buf[(_w : go.GoInt)] = (46 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L42"
            _w++;
            _w = (_w + (go._internal.strconv.Strconv__digitzero._digitZero((_buf.__slice__(_w, (_w + -(@:checkr _a ?? throw "null pointer dereference")._dp : go.GoInt)) : go.Slice<go.GoUInt8>))) : go.GoInt);
            _w = (_w + ((_buf.__slice__(_w) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _a ?? throw "null pointer dereference")._d.__slice__((0 : go.GoInt), (@:checkr _a ?? throw "null pointer dereference")._nd) : go.Slice<go.GoUInt8>))) : go.GoInt);
        } else if (((@:checkr _a ?? throw "null pointer dereference")._dp < (@:checkr _a ?? throw "null pointer dereference")._nd : Bool)) {
            _w = (_w + ((_buf.__slice__(_w) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _a ?? throw "null pointer dereference")._d.__slice__((0 : go.GoInt), (@:checkr _a ?? throw "null pointer dereference")._dp) : go.Slice<go.GoUInt8>))) : go.GoInt);
            _buf[(_w : go.GoInt)] = (46 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L50"
            _w++;
            _w = (_w + ((_buf.__slice__(_w) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _a ?? throw "null pointer dereference")._d.__slice__((@:checkr _a ?? throw "null pointer dereference")._dp, (@:checkr _a ?? throw "null pointer dereference")._nd) : go.Slice<go.GoUInt8>))) : go.GoInt);
        } else {
            _w = (_w + ((_buf.__slice__(_w) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _a ?? throw "null pointer dereference")._d.__slice__((0 : go.GoInt), (@:checkr _a ?? throw "null pointer dereference")._nd) : go.Slice<go.GoUInt8>))) : go.GoInt);
            _w = (_w + (go._internal.strconv.Strconv__digitzero._digitZero((_buf.__slice__(_w, ((_w + (@:checkr _a ?? throw "null pointer dereference")._dp : go.GoInt) - (@:checkr _a ?? throw "null pointer dereference")._nd : go.GoInt)) : go.Slice<go.GoUInt8>))) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L58"
        return ((_buf.__slice__((0 : go.GoInt), _w) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _floatBits( _d:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>):{ var _0 : go.GoUInt64; var _1 : Bool; } {
        @:recv var _d:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal> = _d;
        var _b = (0 : go.GoUInt64), _overflow = false;
        var _bits_142:go.GoUInt64 = (0 : go.GoUInt64);
        var _n_141:go.GoInt = (0 : go.GoInt);
        var _n_140:go.GoInt = (0 : go.GoInt);
        var _n_139:go.GoInt = (0 : go.GoInt);
        var _mant_138:go.GoUInt64 = (0 : go.GoUInt64);
        var _exp_137:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L319"
                    if ((@:checkr _d ?? throw "null pointer dereference")._nd == ((0 : go.GoInt))) {
                        _gotoNext = 2740967i64;
                    } else {
                        _gotoNext = 2741160i64;
                    };
                } else if (__value__ == (2740967i64)) {
                    _mant_138 = (0i64 : go.GoUInt64);
                    _exp_137 = (@:checkr _flt ?? throw "null pointer dereference")._bias;
                    _gotoNext = 2742369i64;
                } else if (__value__ == (2741160i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L328"
                    if (((@:checkr _d ?? throw "null pointer dereference")._dp > (310 : go.GoInt) : Bool)) {
                        _gotoNext = 2741174i64;
                    } else {
                        _gotoNext = 2741196i64;
                    };
                } else if (__value__ == (2741174i64)) {
                    _gotoNext = 2742284i64;
                } else if (__value__ == (2741196i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L331"
                    if (((@:checkr _d ?? throw "null pointer dereference")._dp < (-330 : go.GoInt) : Bool)) {
                        _gotoNext = 2741211i64;
                    } else {
                        _gotoNext = 2741320i64;
                    };
                } else if (__value__ == (2741211i64)) {
                    _mant_138 = (0i64 : go.GoUInt64);
                    _exp_137 = (@:checkr _flt ?? throw "null pointer dereference")._bias;
                    _gotoNext = 2742369i64;
                } else if (__value__ == (2741320i64)) {
                    _exp_137 = (0 : go.GoInt);
                    0i64;
                    _gotoNext = 2741329i64;
                } else if (__value__ == (2741329i64)) {
                    //"file:///#L0"
                    if (((@:checkr _d ?? throw "null pointer dereference")._dp > (0 : go.GoInt) : Bool)) {
                        _gotoNext = 2741342i64;
                    } else {
                        _gotoNext = 2741457i64;
                    };
                } else if (__value__ == (2741342i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L342"
                    if (((@:checkr _d ?? throw "null pointer dereference")._dp >= (go._internal.strconv.Strconv__powtab._powtab.length) : Bool)) {
                        _gotoNext = 2741381i64;
                    } else {
                        _gotoNext = 2741402i64;
                    };
                } else if (__value__ == (2741381i64)) {
                    _n_139 = (27 : go.GoInt);
                    _gotoNext = 2741430i64;
                } else if (__value__ == (2741402i64)) {
                    _gotoNext = 2741402i64;
                    _n_139 = go._internal.strconv.Strconv__powtab._powtab[((@:checkr _d ?? throw "null pointer dereference")._dp : go.GoInt)];
                    0i64;
                    _gotoNext = 2741430i64;
                } else if (__value__ == (2741430i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L347"
                    _d.shift(-_n_139);
                    _exp_137 = (_exp_137 + (_n_139) : go.GoInt);
                    _gotoNext = 2741329i64;
                } else if (__value__ == (2741457i64)) {
                    0i64;
                    _gotoNext = 2741457i64;
                    //"file:///#L0"
                    if ((((@:checkr _d ?? throw "null pointer dereference")._dp < (0 : go.GoInt) : Bool) || ((@:checkr _d ?? throw "null pointer dereference")._dp == ((0 : go.GoInt)) && ((@:checkr _d ?? throw "null pointer dereference")._d[(0 : go.GoInt)] < (53 : go.GoUInt8) : Bool) : Bool) : Bool)) {
                        _gotoNext = 2741499i64;
                    } else {
                        _gotoNext = 2741676i64;
                    };
                } else if (__value__ == (2741499i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L352"
                    if ((-(@:checkr _d ?? throw "null pointer dereference")._dp >= (go._internal.strconv.Strconv__powtab._powtab.length) : Bool)) {
                        _gotoNext = 2741539i64;
                    } else {
                        _gotoNext = 2741560i64;
                    };
                } else if (__value__ == (2741539i64)) {
                    _n_140 = (27 : go.GoInt);
                    _gotoNext = 2741589i64;
                } else if (__value__ == (2741560i64)) {
                    _gotoNext = 2741560i64;
                    _n_140 = go._internal.strconv.Strconv__powtab._powtab[(-(@:checkr _d ?? throw "null pointer dereference")._dp : go.GoInt)];
                    0i64;
                    _gotoNext = 2741589i64;
                } else if (__value__ == (2741589i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L357"
                    _d.shift(_n_140);
                    _exp_137 = (_exp_137 - (_n_140) : go.GoInt);
                    _gotoNext = 2741457i64;
                } else if (__value__ == (2741676i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L362"
                    _exp_137--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L367"
                    if ((_exp_137 < ((@:checkr _flt ?? throw "null pointer dereference")._bias + (1 : go.GoInt) : go.GoInt) : Bool)) {
                        _gotoNext = 2741827i64;
                    } else {
                        _gotoNext = 2741885i64;
                    };
                } else if (__value__ == (2741827i64)) {
                    _n_141 = (((@:checkr _flt ?? throw "null pointer dereference")._bias + (1 : go.GoInt) : go.GoInt) - _exp_137 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L369"
                    _d.shift(-_n_141);
                    _exp_137 = (_exp_137 + (_n_141) : go.GoInt);
                    _gotoNext = 2741885i64;
                } else if (__value__ == (2741885i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L373"
                    if (((_exp_137 - (@:checkr _flt ?? throw "null pointer dereference")._bias : go.GoInt) >= (((1 : go.GoInt) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoInt) - (1 : go.GoInt) : go.GoInt) : Bool)) {
                        _gotoNext = 2741921i64;
                    } else {
                        _gotoNext = 2741977i64;
                    };
                } else if (__value__ == (2741921i64)) {
                    _gotoNext = 2742284i64;
                } else if (__value__ == (2741977i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L378"
                    _d.shift((((1u32 : go.GoUInt) + (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt) : go.GoInt));
                    _mant_138 = _d.roundedInteger();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L382"
                    if (_mant_138 == (((2i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64))) {
                        _gotoNext = 2742113i64;
                    } else {
                        _gotoNext = 2742220i64;
                    };
                } else if (__value__ == (2742113i64)) {
                    _mant_138 = (_mant_138 >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L384"
                    _exp_137++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L385"
                    if (((_exp_137 - (@:checkr _flt ?? throw "null pointer dereference")._bias : go.GoInt) >= (((1 : go.GoInt) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoInt) - (1 : go.GoInt) : go.GoInt) : Bool)) {
                        _gotoNext = 2742174i64;
                    } else {
                        _gotoNext = 2742220i64;
                    };
                } else if (__value__ == (2742174i64)) {
                    _gotoNext = 2742284i64;
                } else if (__value__ == (2742220i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L391"
                    if ((_mant_138 & (((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64)) : go.GoUInt64) == ((0i64 : go.GoUInt64))) {
                        _gotoNext = 2742251i64;
                    } else {
                        _gotoNext = 2742274i64;
                    };
                } else if (__value__ == (2742251i64)) {
                    _exp_137 = (@:checkr _flt ?? throw "null pointer dereference")._bias;
                    _gotoNext = 2742274i64;
                } else if (__value__ == (2742274i64)) {
                    _gotoNext = 2742369i64;
                } else if (__value__ == (2742284i64)) {
                    _mant_138 = (0i64 : go.GoUInt64);
                    _exp_137 = ((((1 : go.GoInt) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoInt) - (1 : go.GoInt) : go.GoInt) + (@:checkr _flt ?? throw "null pointer dereference")._bias : go.GoInt);
                    _overflow = true;
                    _gotoNext = 2742369i64;
                } else if (__value__ == (2742369i64)) {
                    _bits_142 = (_mant_138 & ((((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
                    _bits_142 = (_bits_142 | ((((((_exp_137 - (@:checkr _flt ?? throw "null pointer dereference")._bias : go.GoInt)) & ((((1 : go.GoInt) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoInt) - (1 : go.GoInt) : go.GoInt)) : go.GoInt) : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64)) : go.GoUInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L406"
                    if ((@:checkr _d ?? throw "null pointer dereference")._neg) {
                        _gotoNext = 2742516i64;
                    } else {
                        _gotoNext = 2742565i64;
                    };
                } else if (__value__ == (2742516i64)) {
                    _bits_142 = (_bits_142 | ((((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoUInt64)) : go.GoUInt64);
                    _gotoNext = 2742565i64;
                } else if (__value__ == (2742565i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L409"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : Bool; } = { _0 : _bits_142, _1 : _overflow };
                        _b = __tmp__._0;
                        _overflow = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function _set( _b:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _s:go.GoString):Bool {
        @:recv var _b:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal> = _b;
        var _ok = false;
        var _i = (0 : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._neg = false;
        (@:checkr _b ?? throw "null pointer dereference")._trunc = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L80"
        if ((_i >= (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L81"
            return _ok;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L83"
        if (_s[(_i : go.GoInt)] == ((43 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L85"
            _i++;
        } else if (_s[(_i : go.GoInt)] == ((45 : go.GoUInt8))) {
            (@:checkr _b ?? throw "null pointer dereference")._neg = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L88"
            _i++;
        };
        var _sawdot = (false : Bool);
        var _sawdigits = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L94"
        while ((_i < (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L95"
            if (_s[(_i : go.GoInt)] == ((95 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L98"
                {
                    _i++;
                    continue;
                };
            } else if (_s[(_i : go.GoInt)] == ((46 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L100"
                if (_sawdot) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L101"
                    return _ok;
                };
                _sawdot = true;
                (@:checkr _b ?? throw "null pointer dereference")._dp = (@:checkr _b ?? throw "null pointer dereference")._nd;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L105"
                {
                    _i++;
                    continue;
                };
            } else if ((((48 : go.GoUInt8) <= _s[(_i : go.GoInt)] : Bool) && (_s[(_i : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool)) {
                _sawdigits = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L109"
                if (((_s[(_i : go.GoInt)] == (48 : go.GoUInt8)) && ((@:checkr _b ?? throw "null pointer dereference")._nd == (0 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L110"
                    (@:checkr _b ?? throw "null pointer dereference")._dp--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L111"
                    {
                        _i++;
                        continue;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L113"
                if (((@:checkr _b ?? throw "null pointer dereference")._nd < ((@:checkr _b ?? throw "null pointer dereference")._d.length) : Bool)) {
                    (@:checkr _b ?? throw "null pointer dereference")._d[((@:checkr _b ?? throw "null pointer dereference")._nd : go.GoInt)] = _s[(_i : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L115"
                    (@:checkr _b ?? throw "null pointer dereference")._nd++;
                } else if (_s[(_i : go.GoInt)] != ((48 : go.GoUInt8))) {
                    (@:checkr _b ?? throw "null pointer dereference")._trunc = true;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L119"
                {
                    _i++;
                    continue;
                };
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L121"
            break;
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L123"
        if (!_sawdigits) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L124"
            return _ok;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L126"
        if (!_sawdot) {
            (@:checkr _b ?? throw "null pointer dereference")._dp = (@:checkr _b ?? throw "null pointer dereference")._nd;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L135"
        if (((_i < (_s.length) : Bool) && (go._internal.strconv.Strconv__lower._lower(_s[(_i : go.GoInt)]) == (101 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L136"
            _i++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L137"
            if ((_i >= (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L138"
                return _ok;
            };
            var _esign = (1 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L141"
            if (_s[(_i : go.GoInt)] == ((43 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L142"
                _i++;
            } else if (_s[(_i : go.GoInt)] == ((45 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L144"
                _i++;
                _esign = (-1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L147"
            if ((((_i >= (_s.length) : Bool) || (_s[(_i : go.GoInt)] < (48 : go.GoUInt8) : Bool) : Bool) || (_s[(_i : go.GoInt)] > (57 : go.GoUInt8) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L148"
                return _ok;
            };
            var _e = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L151"
            while (((_i < (_s.length) : Bool) && (((((48 : go.GoUInt8) <= _s[(_i : go.GoInt)] : Bool) && (_s[(_i : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool) || (_s[(_i : go.GoInt)] == (95 : go.GoUInt8)) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L152"
                if (_s[(_i : go.GoInt)] == ((95 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L154"
                    {
                        _i++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L156"
                if ((_e < (10000 : go.GoInt) : Bool)) {
                    _e = (((_e * (10 : go.GoInt) : go.GoInt) + (_s[(_i : go.GoInt)] : go.GoInt) : go.GoInt) - (48 : go.GoInt) : go.GoInt);
                };
                _i++;
            };
            (@:checkr _b ?? throw "null pointer dereference")._dp = ((@:checkr _b ?? throw "null pointer dereference")._dp + ((_e * _esign : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L163"
        if (_i != ((_s.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L164"
            return _ok;
        };
        _ok = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L168"
        return _ok;
    }
}
