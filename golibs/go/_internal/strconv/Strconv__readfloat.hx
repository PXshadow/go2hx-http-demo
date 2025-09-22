package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _readFloat(_s:go.GoString):{ var _0 : go.GoUInt64; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; var _4 : Bool; var _5 : go.GoInt; var _6 : Bool; } {
        var _mantissa = (0 : go.GoUInt64), _exp = (0 : go.GoInt), _neg = false, _trunc = false, _hex = false, _i = (0 : go.GoInt), _ok = false;
        var _sawdot_129:Bool = false;
        var _maxMantDigits_127:go.GoInt = (0 : go.GoInt);
        var _underscores_125:Bool = false;
        var _esign_135:go.GoInt = (0 : go.GoInt);
        var _c_134:go.GoUInt8 = (0 : go.GoUInt8);
        var _dp_133:go.GoInt = (0 : go.GoInt);
        var _ndMant_132:go.GoInt = (0 : go.GoInt);
        var _loopBreak = false;
        var _nd_131:go.GoInt = (0 : go.GoInt);
        var _sawdigits_130:Bool = false;
        var _e_136:go.GoInt = (0 : go.GoInt);
        var _expChar_128:go.GoUInt8 = (0 : go.GoUInt8);
        var _base_126:go.GoUInt64 = (0 : go.GoUInt64);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _underscores_125 = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L179"
                    if ((_i >= (_s.length) : Bool)) {
                        _gotoNext = 2738603i64;
                    } else {
                        _gotoNext = 2738618i64;
                    };
                } else if (__value__ == (2738603i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L180"
                    return { _0 : _mantissa, _1 : _exp, _2 : _neg, _3 : _trunc, _4 : _hex, _5 : _i, _6 : _ok };
                    _gotoNext = 2738618i64;
                } else if (__value__ == (2738618i64)) {
                    _gotoNext = 2738618i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L182"
                    if (_s[(_i : go.GoInt)] == ((43 : go.GoUInt8))) {
                        _gotoNext = 2738628i64;
                    } else if (_s[(_i : go.GoInt)] == ((45 : go.GoUInt8))) {
                        _gotoNext = 2738653i64;
                    } else {
                        _gotoNext = 2738706i64;
                    };
                } else if (__value__ == (2738628i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L184"
                    _i++;
                    _gotoNext = 2738706i64;
                } else if (__value__ == (2738653i64)) {
                    _neg = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L187"
                    _i++;
                    _gotoNext = 2738706i64;
                } else if (__value__ == (2738706i64)) {
                    _base_126 = (10i64 : go.GoUInt64);
                    _maxMantDigits_127 = (19 : go.GoInt);
                    _expChar_128 = (101 : go.GoUInt8);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L194"
                    if (((((_i + (2 : go.GoInt) : go.GoInt) < (_s.length) : Bool) && _s[(_i : go.GoInt)] == ((48 : go.GoUInt8)) : Bool) && (go._internal.strconv.Strconv__lower._lower(_s[(_i + (1 : go.GoInt) : go.GoInt)]) == (120 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 2738848i64;
                    } else {
                        _gotoNext = 2738949i64;
                    };
                } else if (__value__ == (2738848i64)) {
                    _base_126 = (16i64 : go.GoUInt64);
                    _maxMantDigits_127 = (16 : go.GoInt);
                    _i = (_i + ((2 : go.GoInt)) : go.GoInt);
                    _expChar_128 = (112 : go.GoUInt8);
                    _hex = true;
                    _gotoNext = 2738949i64;
                } else if (__value__ == (2738949i64)) {
                    _sawdot_129 = false;
                    _sawdigits_130 = false;
                    _nd_131 = (0 : go.GoInt);
                    _ndMant_132 = (0 : go.GoInt);
                    _dp_133 = (0 : go.GoInt);
                    _gotoNext = 2739016i64;
                } else if (__value__ == (2739016i64)) {
                    0i64;
                    _loopBreak = false;
                    _gotoNext = 2739023i64;
                } else if (__value__ == (2739023i64)) {
                    //"file:///#L0"
                    if (!_loopBreak && ((_i < (_s.length) : Bool))) {
                        _gotoNext = 2739045i64;
                    } else {
                        _gotoNext = 2739765i64;
                    };
                } else if (__value__ == (2739045i64)) {
                    _gotoNext = 2739049i64;
                } else if (__value__ == (2739049i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L208"
                    {
                        _c_134 = _s[(_i : go.GoInt)];
                        {
                            final __value__ = true;
                            if (__value__ == (_c_134 == (95 : go.GoUInt8))) {
                                _gotoNext = 2739076i64;
                            } else if (__value__ == (_c_134 == (46 : go.GoUInt8))) {
                                _gotoNext = 2739128i64;
                            } else if (__value__ == ((((48 : go.GoUInt8) <= _c_134 : Bool) && (_c_134 <= (57 : go.GoUInt8) : Bool) : Bool))) {
                                _gotoNext = 2739221i64;
                            } else if (__value__ == (((_base_126 == ((16i64 : go.GoUInt64)) && ((97 : go.GoUInt8) <= go._internal.strconv.Strconv__lower._lower(_c_134) : Bool) : Bool) && (go._internal.strconv.Strconv__lower._lower(_c_134) <= (102 : go.GoUInt8) : Bool) : Bool))) {
                                _gotoNext = 2739513i64;
                            } else {
                                _gotoNext = 2739755i64;
                            };
                        };
                    };
                } else if (__value__ == (2739076i64)) {
                    _underscores_125 = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L207"
                    _i++;
                    _gotoNext = 2739023i64;
                } else if (__value__ == (2739128i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L214"
                    if (_sawdot_129) {
                        _gotoNext = 2739156i64;
                    } else {
                        _gotoNext = 2739181i64;
                    };
                } else if (__value__ == (2739156i64)) {
                    _loopBreak = true;
                    _gotoNext = 2739023i64;
                } else if (__value__ == (2739181i64)) {
                    _sawdot_129 = true;
                    _dp_133 = _nd_131;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L207"
                    _i++;
                    _gotoNext = 2739023i64;
                } else if (__value__ == (2739221i64)) {
                    _sawdigits_130 = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L223"
                    if (((_c_134 == (48 : go.GoUInt8)) && (_nd_131 == (0 : go.GoInt)) : Bool)) {
                        _gotoNext = 2739294i64;
                    } else {
                        _gotoNext = 2739350i64;
                    };
                } else if (__value__ == (2739294i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L224"
                    _dp_133--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L207"
                    _i++;
                    _gotoNext = 2739023i64;
                } else if (__value__ == (2739350i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L227"
                    _nd_131++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L228"
                    if ((_ndMant_132 < _maxMantDigits_127 : Bool)) {
                        _gotoNext = 2739384i64;
                    } else if (_c_134 != ((48 : go.GoUInt8))) {
                        _gotoNext = 2739474i64;
                    } else {
                        _gotoNext = 2739501i64;
                    };
                } else if (__value__ == (2739384i64)) {
                    _mantissa = (_mantissa * (_base_126) : go.GoUInt64);
                    _mantissa = (_mantissa + (((_c_134 - (48 : go.GoUInt8) : go.GoUInt8) : go.GoUInt64)) : go.GoUInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L231"
                    _ndMant_132++;
                    _gotoNext = 2739501i64;
                } else if (__value__ == (2739474i64)) {
                    _trunc = true;
                    _gotoNext = 2739501i64;
                } else if (__value__ == (2739501i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L207"
                    _i++;
                    _gotoNext = 2739023i64;
                } else if (__value__ == (2739513i64)) {
                    _sawdigits_130 = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L239"
                    _nd_131++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L240"
                    if ((_ndMant_132 < _maxMantDigits_127 : Bool)) {
                        _gotoNext = 2739625i64;
                    } else {
                        _gotoNext = 2739713i64;
                    };
                } else if (__value__ == (2739625i64)) {
                    _mantissa = (_mantissa * ((16i64 : go.GoUInt64)) : go.GoUInt64);
                    _mantissa = (_mantissa + ((((go._internal.strconv.Strconv__lower._lower(_c_134) - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8) : go.GoUInt64)) : go.GoUInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L243"
                    _ndMant_132++;
                    _gotoNext = 2739740i64;
                } else if (__value__ == (2739713i64)) {
                    _gotoNext = 2739713i64;
                    _trunc = true;
                    0i64;
                    _gotoNext = 2739740i64;
                } else if (__value__ == (2739740i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L207"
                    _i++;
                    _gotoNext = 2739023i64;
                } else if (__value__ == (2739755i64)) {
                    _gotoNext = 2739765i64;
                } else if (__value__ == (2739765i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L251"
                    if (!_sawdigits_130) {
                        _gotoNext = 2739779i64;
                    } else {
                        _gotoNext = 2739794i64;
                    };
                } else if (__value__ == (2739779i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L252"
                    return { _0 : _mantissa, _1 : _exp, _2 : _neg, _3 : _trunc, _4 : _hex, _5 : _i, _6 : _ok };
                    _gotoNext = 2739794i64;
                } else if (__value__ == (2739794i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L254"
                    if (!_sawdot_129) {
                        _gotoNext = 2739805i64;
                    } else {
                        _gotoNext = 2739822i64;
                    };
                } else if (__value__ == (2739805i64)) {
                    _dp_133 = _nd_131;
                    _gotoNext = 2739822i64;
                } else if (__value__ == (2739822i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L258"
                    if (_base_126 == ((16i64 : go.GoUInt64))) {
                        _gotoNext = 2739836i64;
                    } else {
                        _gotoNext = 2740081i64;
                    };
                } else if (__value__ == (2739836i64)) {
                    _dp_133 = (_dp_133 * ((4 : go.GoInt)) : go.GoInt);
                    _ndMant_132 = (_ndMant_132 * ((4 : go.GoInt)) : go.GoInt);
                    _gotoNext = 2740081i64;
                } else if (__value__ == (2740081i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L268"
                    if (((_i < (_s.length) : Bool) && (go._internal.strconv.Strconv__lower._lower(_s[(_i : go.GoInt)]) == _expChar_128) : Bool)) {
                        _gotoNext = 2740121i64;
                    } else if (_base_126 == ((16i64 : go.GoUInt64))) {
                        _gotoNext = 2740554i64;
                    } else {
                        _gotoNext = 2740595i64;
                    };
                } else if (__value__ == (2740121i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L269"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L270"
                    if ((_i >= (_s.length) : Bool)) {
                        _gotoNext = 2740146i64;
                    } else {
                        _gotoNext = 2740164i64;
                    };
                } else if (__value__ == (2740146i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L271"
                    return { _0 : _mantissa, _1 : _exp, _2 : _neg, _3 : _trunc, _4 : _hex, _5 : _i, _6 : _ok };
                    _gotoNext = 2740164i64;
                } else if (__value__ == (2740164i64)) {
                    _esign_135 = (1 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L274"
                    if (_s[(_i : go.GoInt)] == ((43 : go.GoUInt8))) {
                        _gotoNext = 2740192i64;
                    } else if (_s[(_i : go.GoInt)] == ((45 : go.GoUInt8))) {
                        _gotoNext = 2740225i64;
                    } else {
                        _gotoNext = 2740254i64;
                    };
                } else if (__value__ == (2740192i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L275"
                    _i++;
                    _gotoNext = 2740254i64;
                } else if (__value__ == (2740225i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L277"
                    _i++;
                    _esign_135 = (-1 : go.GoInt);
                    _gotoNext = 2740254i64;
                } else if (__value__ == (2740254i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L280"
                    if ((((_i >= (_s.length) : Bool) || (_s[(_i : go.GoInt)] < (48 : go.GoUInt8) : Bool) : Bool) || (_s[(_i : go.GoInt)] > (57 : go.GoUInt8) : Bool) : Bool)) {
                        _gotoNext = 2740297i64;
                    } else {
                        _gotoNext = 2740315i64;
                    };
                } else if (__value__ == (2740297i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L281"
                    return { _0 : _mantissa, _1 : _exp, _2 : _neg, _3 : _trunc, _4 : _hex, _5 : _i, _6 : _ok };
                    _gotoNext = 2740315i64;
                } else if (__value__ == (2740315i64)) {
                    _e_136 = (0 : go.GoInt);
                    0i64;
                    _gotoNext = 2740324i64;
                } else if (__value__ == (2740324i64)) {
                    //"file:///#L0"
                    if (((_i < (_s.length) : Bool) && (((((48 : go.GoUInt8) <= _s[(_i : go.GoInt)] : Bool) && (_s[(_i : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool) || (_s[(_i : go.GoInt)] == (95 : go.GoUInt8)) : Bool)) : Bool)) {
                        _gotoNext = 2740393i64;
                    } else {
                        _gotoNext = 2740516i64;
                    };
                } else if (__value__ == (2740389i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L284"
                    _i++;
                    _gotoNext = 2740324i64;
                } else if (__value__ == (2740393i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L285"
                    if (_s[(_i : go.GoInt)] == ((95 : go.GoUInt8))) {
                        _gotoNext = 2740413i64;
                    } else {
                        _gotoNext = 2740459i64;
                    };
                } else if (__value__ == (2740413i64)) {
                    _underscores_125 = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L284"
                    _i++;
                    _gotoNext = 2740324i64;
                } else if (__value__ == (2740459i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L289"
                    if ((_e_136 < (10000 : go.GoInt) : Bool)) {
                        _gotoNext = 2740472i64;
                    } else {
                        _gotoNext = 2740389i64;
                    };
                } else if (__value__ == (2740472i64)) {
                    _e_136 = (((_e_136 * (10 : go.GoInt) : go.GoInt) + (_s[(_i : go.GoInt)] : go.GoInt) : go.GoInt) - (48 : go.GoInt) : go.GoInt);
                    _gotoNext = 2740389i64;
                } else if (__value__ == (2740516i64)) {
                    _dp_133 = (_dp_133 + ((_e_136 * _esign_135 : go.GoInt)) : go.GoInt);
                    _gotoNext = 2740595i64;
                } else if (__value__ == (2740554i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L296"
                    return { _0 : _mantissa, _1 : _exp, _2 : _neg, _3 : _trunc, _4 : _hex, _5 : _i, _6 : _ok };
                    _gotoNext = 2740595i64;
                } else if (__value__ == (2740595i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L299"
                    if (_mantissa != ((0i64 : go.GoUInt64))) {
                        _gotoNext = 2740612i64;
                    } else {
                        _gotoNext = 2740639i64;
                    };
                } else if (__value__ == (2740612i64)) {
                    _exp = (_dp_133 - _ndMant_132 : go.GoInt);
                    _gotoNext = 2740639i64;
                } else if (__value__ == (2740639i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L303"
                    if ((_underscores_125 && !go._internal.strconv.Strconv__underscoreok._underscoreOK((_s.__slice__(0, _i) : go.GoString)?.__copy__()) : Bool)) {
                        _gotoNext = 2740678i64;
                    } else {
                        _gotoNext = 2740694i64;
                    };
                } else if (__value__ == (2740678i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L304"
                    return { _0 : _mantissa, _1 : _exp, _2 : _neg, _3 : _trunc, _4 : _hex, _5 : _i, _6 : _ok };
                    _gotoNext = 2740694i64;
                } else if (__value__ == (2740694i64)) {
                    _ok = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L308"
                    return { _0 : _mantissa, _1 : _exp, _2 : _neg, _3 : _trunc, _4 : _hex, _5 : _i, _6 : _ok };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
