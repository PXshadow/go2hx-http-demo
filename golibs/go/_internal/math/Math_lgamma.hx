package go._internal.math;
import go._internal.math.bits.Bits;
function lgamma(_x:go.GoFloat64):{ var _0 : go.GoFloat64; var _1 : go.GoInt; } {
        var _lgamma = (0 : go.GoFloat64), _sign = (0 : go.GoInt);
        {};
        _sign = (1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L189"
        if (go._internal.math.Math_isnan.isNaN(_x)) {
            _lgamma = _x;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L192"
            return { _0 : _lgamma, _1 : _sign };
        } else if (go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt))) {
            _lgamma = _x;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L195"
            return { _0 : _lgamma, _1 : _sign };
        } else if (_x == ((0 : go.GoFloat64))) {
            _lgamma = go._internal.math.Math_inf.inf((1 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L198"
            return { _0 : _lgamma, _1 : _sign };
        };
        var _neg = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L202"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _neg = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L207"
        if ((_x < (8.470329472543003e-22 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L208"
            if (_neg) {
                _sign = (-1 : go.GoInt);
            };
            _lgamma = -go._internal.math.Math_log.log(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L212"
            return { _0 : _lgamma, _1 : _sign };
        };
        var _nadj:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L215"
        if (_neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L216"
            if ((_x >= (4.503599627370496e+15 : go.GoFloat64) : Bool)) {
                _lgamma = go._internal.math.Math_inf.inf((1 : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L218"
                return { _0 : _lgamma, _1 : _sign };
            };
            var _t = (go._internal.math.Math__sinpi._sinPi(_x) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L221"
            if (_t == ((0 : go.GoFloat64))) {
                _lgamma = go._internal.math.Math_inf.inf((1 : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L223"
                return { _0 : _lgamma, _1 : _sign };
            };
            _nadj = go._internal.math.Math_log.log(((3.141592653589793 : go.GoFloat64) / go._internal.math.Math_abs.abs((_t * _x : go.GoFloat64)) : go.GoFloat64));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L226"
            if ((_t < (0 : go.GoFloat64) : Bool)) {
                _sign = (-1 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L231"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                if (((_x == (1 : go.GoFloat64)) || (_x == (2 : go.GoFloat64)) : Bool)) {
                    _lgamma = (0 : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L234"
                    return { _0 : _lgamma, _1 : _sign };
                    break;
                } else if ((_x < (2 : go.GoFloat64) : Bool)) {
                    var _y:go.GoFloat64 = (0 : go.GoFloat64);
                    var _i:go.GoInt = (0 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L238"
                    if ((_x <= (0.9 : go.GoFloat64) : Bool)) {
                        _lgamma = -go._internal.math.Math_log.log(_x);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L240"
                        if ((_x >= (0.7316321449683623 : go.GoFloat64) : Bool)) {
                            _y = ((1 : go.GoFloat64) - _x : go.GoFloat64);
                            _i = (0 : go.GoInt);
                        } else if ((_x >= (0.19163214496836226 : go.GoFloat64) : Bool)) {
                            _y = (_x - (0.46163214496836225 : go.GoFloat64) : go.GoFloat64);
                            _i = (1 : go.GoInt);
                        } else {
                            _y = _x;
                            _i = (2 : go.GoInt);
                        };
                    } else {
                        _lgamma = (0 : go.GoFloat64);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L253"
                        if ((_x >= (1.7316321449683623 : go.GoFloat64) : Bool)) {
                            _y = ((2 : go.GoFloat64) - _x : go.GoFloat64);
                            _i = (0 : go.GoInt);
                        } else if ((_x >= (1.1916321449683622 : go.GoFloat64) : Bool)) {
                            _y = (_x - (1.4616321449683622 : go.GoFloat64) : go.GoFloat64);
                            _i = (1 : go.GoInt);
                        } else {
                            _y = (_x - (1 : go.GoFloat64) : go.GoFloat64);
                            _i = (2 : go.GoInt);
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L265"
                    {
                        final __value__ = _i;
                        if (__value__ == ((0 : go.GoInt))) {
                            var _z = (_y * _y : go.GoFloat64);
                            var _p1 = (go._internal.math.Math___lgama.__lgamA[(0 : go.GoInt)] + (_z * ((go._internal.math.Math___lgama.__lgamA[(2 : go.GoInt)] + (_z * ((go._internal.math.Math___lgama.__lgamA[(4 : go.GoInt)] + (_z * ((go._internal.math.Math___lgama.__lgamA[(6 : go.GoInt)] + (_z * ((go._internal.math.Math___lgama.__lgamA[(8 : go.GoInt)] + (_z * go._internal.math.Math___lgama.__lgamA[(10 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                            var _p2 = (_z * ((go._internal.math.Math___lgama.__lgamA[(1 : go.GoInt)] + (_z * ((go._internal.math.Math___lgama.__lgamA[(3 : go.GoInt)] + (_z * ((go._internal.math.Math___lgama.__lgamA[(5 : go.GoInt)] + (_z * ((go._internal.math.Math___lgama.__lgamA[(7 : go.GoInt)] + (_z * ((go._internal.math.Math___lgama.__lgamA[(9 : go.GoInt)] + (_z * go._internal.math.Math___lgama.__lgamA[(11 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                            var _p = ((_y * _p1 : go.GoFloat64) + _p2 : go.GoFloat64);
                            _lgamma = (_lgamma + ((_p - ((0.5 : go.GoFloat64) * _y : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                        } else if (__value__ == ((1 : go.GoInt))) {
                            var _z = (_y * _y : go.GoFloat64);
                            var _w = (_z * _y : go.GoFloat64);
                            var _p1 = (go._internal.math.Math___lgamt.__lgamT[(0 : go.GoInt)] + (_w * ((go._internal.math.Math___lgamt.__lgamT[(3 : go.GoInt)] + (_w * ((go._internal.math.Math___lgamt.__lgamT[(6 : go.GoInt)] + (_w * ((go._internal.math.Math___lgamt.__lgamT[(9 : go.GoInt)] + (_w * go._internal.math.Math___lgamt.__lgamT[(12 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                            var _p2 = (go._internal.math.Math___lgamt.__lgamT[(1 : go.GoInt)] + (_w * ((go._internal.math.Math___lgamt.__lgamT[(4 : go.GoInt)] + (_w * ((go._internal.math.Math___lgamt.__lgamT[(7 : go.GoInt)] + (_w * ((go._internal.math.Math___lgamt.__lgamT[(10 : go.GoInt)] + (_w * go._internal.math.Math___lgamt.__lgamT[(13 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                            var _p3 = (go._internal.math.Math___lgamt.__lgamT[(2 : go.GoInt)] + (_w * ((go._internal.math.Math___lgamt.__lgamT[(5 : go.GoInt)] + (_w * ((go._internal.math.Math___lgamt.__lgamT[(8 : go.GoInt)] + (_w * ((go._internal.math.Math___lgamt.__lgamT[(11 : go.GoInt)] + (_w * go._internal.math.Math___lgamt.__lgamT[(14 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                            var _p = ((_z * _p1 : go.GoFloat64) - (((-3.638676997039505e-18 : go.GoFloat64) - (_w * ((_p2 + (_y * _p3 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                            _lgamma = (_lgamma + (((-0.12148629053584961 : go.GoFloat64) + _p : go.GoFloat64)) : go.GoFloat64);
                        } else if (__value__ == ((2 : go.GoInt))) {
                            var _p1 = (_y * ((go._internal.math.Math___lgamu.__lgamU[(0 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamu.__lgamU[(1 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamu.__lgamU[(2 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamu.__lgamU[(3 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamu.__lgamU[(4 : go.GoInt)] + (_y * go._internal.math.Math___lgamu.__lgamU[(5 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                            var _p2 = ((1 : go.GoFloat64) + (_y * ((go._internal.math.Math___lgamv.__lgamV[(1 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamv.__lgamV[(2 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamv.__lgamV[(3 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamv.__lgamV[(4 : go.GoInt)] + (_y * go._internal.math.Math___lgamv.__lgamV[(5 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                            _lgamma = (_lgamma + ((((-0.5 : go.GoFloat64) * _y : go.GoFloat64) + (_p1 / _p2 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                        };
                    };
                    break;
                } else if ((_x < (8 : go.GoFloat64) : Bool)) {
                    var _i = (_x : go.GoInt);
                    var _y = (_x - (_i : go.GoFloat64) : go.GoFloat64);
                    var _p = (_y * ((go._internal.math.Math___lgams.__lgamS[(0 : go.GoInt)] + (_y * ((go._internal.math.Math___lgams.__lgamS[(1 : go.GoInt)] + (_y * ((go._internal.math.Math___lgams.__lgamS[(2 : go.GoInt)] + (_y * ((go._internal.math.Math___lgams.__lgamS[(3 : go.GoInt)] + (_y * ((go._internal.math.Math___lgams.__lgamS[(4 : go.GoInt)] + (_y * ((go._internal.math.Math___lgams.__lgamS[(5 : go.GoInt)] + (_y * go._internal.math.Math___lgams.__lgamS[(6 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                    var _q = ((1 : go.GoFloat64) + (_y * ((go._internal.math.Math___lgamr.__lgamR[(1 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamr.__lgamR[(2 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamr.__lgamR[(3 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamr.__lgamR[(4 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamr.__lgamR[(5 : go.GoInt)] + (_y * go._internal.math.Math___lgamr.__lgamR[(6 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                    _lgamma = (((0.5 : go.GoFloat64) * _y : go.GoFloat64) + (_p / _q : go.GoFloat64) : go.GoFloat64);
                    var _z = (1 : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L292"
                    {
                        var __switchIndex__ = -1;
                        var __run__ = true;
                        while (__run__) {
                            __run__ = false;
                            {
                                final __value__ = _i;
                                if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (7 : go.GoInt)))) {
                                    _z = (_z * ((_y + (6 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L295"
                                    @:fallthrough {
                                        __switchIndex__ = 1;
                                        __run__ = true;
                                        continue;
                                    };
                                    break;
                                } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (6 : go.GoInt)))) {
                                    _z = (_z * ((_y + (5 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L298"
                                    @:fallthrough {
                                        __switchIndex__ = 2;
                                        __run__ = true;
                                        continue;
                                    };
                                    break;
                                } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == (5 : go.GoInt)))) {
                                    _z = (_z * ((_y + (4 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L301"
                                    @:fallthrough {
                                        __switchIndex__ = 3;
                                        __run__ = true;
                                        continue;
                                    };
                                    break;
                                } else if (__switchIndex__ == 3 || (__switchIndex__ == -1 && (__value__ == (4 : go.GoInt)))) {
                                    _z = (_z * ((_y + (3 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L304"
                                    @:fallthrough {
                                        __switchIndex__ = 4;
                                        __run__ = true;
                                        continue;
                                    };
                                    break;
                                } else if (__switchIndex__ == 4 || (__switchIndex__ == -1 && (__value__ == (3 : go.GoInt)))) {
                                    _z = (_z * ((_y + (2 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                                    _lgamma = (_lgamma + (go._internal.math.Math_log.log(_z)) : go.GoFloat64);
                                    break;
                                    break;
                                };
                            };
                            break;
                        };
                    };
                    break;
                } else if ((_x < (2.8823037615171174e+17 : go.GoFloat64) : Bool)) {
                    var _t = (go._internal.math.Math_log.log(_x) : go.GoFloat64);
                    var _z = ((1 : go.GoFloat64) / _x : go.GoFloat64);
                    var _y = (_z * _z : go.GoFloat64);
                    var _w = (go._internal.math.Math___lgamw.__lgamW[(0 : go.GoInt)] + (_z * ((go._internal.math.Math___lgamw.__lgamW[(1 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamw.__lgamW[(2 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamw.__lgamW[(3 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamw.__lgamW[(4 : go.GoInt)] + (_y * ((go._internal.math.Math___lgamw.__lgamW[(5 : go.GoInt)] + (_y * go._internal.math.Math___lgamw.__lgamW[(6 : go.GoInt)] : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
                    _lgamma = ((((_x - (0.5 : go.GoFloat64) : go.GoFloat64)) * ((_t - (1 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) + _w : go.GoFloat64);
                    break;
                } else {
                    _lgamma = (_x * ((go._internal.math.Math_log.log(_x) - (1 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L318"
        if (_neg) {
            _lgamma = (_nadj - _lgamma : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L321"
        return { _0 : _lgamma, _1 : _sign };
    }
