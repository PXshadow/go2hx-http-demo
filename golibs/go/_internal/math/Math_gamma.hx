package go._internal.math;
import go._internal.math.bits.Bits;
function gamma(_x:go.GoFloat64):go.GoFloat64 {
        var _d_123:go.GoFloat64 = (0 : go.GoFloat64);
        var _ip_118:go.GoInt64 = (0 : go.GoInt64);
        var _q_113:go.GoFloat64 = (0 : go.GoFloat64);
        var _z_124:go.GoFloat64 = (0 : go.GoFloat64);
        var _absz_122:go.GoFloat64 = (0 : go.GoFloat64);
        var _y2_116:go.GoFloat64 = (0 : go.GoFloat64);
        var euler_112 = (0.5772156649015329f64 : go.GoFloat64);
        var _z_119:go.GoFloat64 = (0 : go.GoFloat64);
        var _sq2_121:go.GoFloat64 = (0 : go.GoFloat64);
        var _sq1_120:go.GoFloat64 = (0 : go.GoFloat64);
        var _signgam_117:go.GoInt = (0 : go.GoInt);
        var _y1_115:go.GoFloat64 = (0 : go.GoFloat64);
        var _p_114:go.GoFloat64 = (0 : go.GoFloat64);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 190027i64;
                } else if (__value__ == (190027i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L134"
                    if (((go._internal.math.Math__isnegint._isNegInt(_x) || go._internal.math.Math_isinf.isInf(_x, (-1 : go.GoInt)) : Bool) || go._internal.math.Math_isnan.isNaN(_x) : Bool)) {
                        _gotoNext = 190037i64;
                    } else if (go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt))) {
                        _gotoNext = 190099i64;
                    } else if (_x == ((0 : go.GoFloat64))) {
                        _gotoNext = 190134i64;
                    } else {
                        _gotoNext = 190207i64;
                    };
                } else if (__value__ == (190037i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L136"
                    return go._internal.math.Math_nan.naN();
                    _gotoNext = 190207i64;
                } else if (__value__ == (190099i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L138"
                    return go._internal.math.Math_inf.inf((1 : go.GoInt));
                    _gotoNext = 190207i64;
                } else if (__value__ == (190134i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L140"
                    if (go._internal.math.Math_signbit.signbit(_x)) {
                        _gotoNext = 190163i64;
                    } else {
                        _gotoNext = 190189i64;
                    };
                } else if (__value__ == (190163i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L141"
                    return go._internal.math.Math_inf.inf((-1 : go.GoInt));
                    _gotoNext = 190189i64;
                } else if (__value__ == (190189i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L143"
                    return go._internal.math.Math_inf.inf((1 : go.GoInt));
                    _gotoNext = 190207i64;
                } else if (__value__ == (190207i64)) {
                    _q_113 = go._internal.math.Math_abs.abs(_x);
                    _p_114 = go._internal.math.Math_floor.floor(_q_113);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L147"
                    if ((_q_113 > (33 : go.GoFloat64) : Bool)) {
                        _gotoNext = 190245i64;
                    } else {
                        _gotoNext = 190893i64;
                    };
                } else if (__value__ == (190245i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L148"
                    if ((_x >= (0 : go.GoFloat64) : Bool)) {
                        _gotoNext = 190259i64;
                    } else {
                        _gotoNext = 190509i64;
                    };
                } else if (__value__ == (190259i64)) {
                    {
                        var __tmp__ = go._internal.math.Math__stirling._stirling(_x);
                        _y1_115 = @:tmpset0 __tmp__._0;
                        _y2_116 = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L150"
                    return (_y1_115 * _y2_116 : go.GoFloat64);
                    _gotoNext = 190509i64;
                } else if (__value__ == (190509i64)) {
                    _signgam_117 = (1 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L156"
                    {
                        _ip_118 = (_p_114 : go.GoInt64);
                        if ((_ip_118 & (1i64 : go.GoInt64) : go.GoInt64) == ((0i64 : go.GoInt64))) {
                            _gotoNext = 190553i64;
                        } else {
                            _gotoNext = 190577i64;
                        };
                    };
                } else if (__value__ == (190553i64)) {
                    _signgam_117 = (-1 : go.GoInt);
                    _gotoNext = 190577i64;
                } else if (__value__ == (190577i64)) {
                    _z_119 = (_q_113 - _p_114 : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L160"
                    if ((_z_119 > (0.5 : go.GoFloat64) : Bool)) {
                        _gotoNext = 190601i64;
                    } else {
                        _gotoNext = 190635i64;
                    };
                } else if (__value__ == (190601i64)) {
                    _p_114 = (_p_114 + (1 : go.GoFloat64) : go.GoFloat64);
                    _z_119 = (_q_113 - _p_114 : go.GoFloat64);
                    _gotoNext = 190635i64;
                } else if (__value__ == (190635i64)) {
                    _z_119 = (_q_113 * go._internal.math.Math_sin.sin(((3.141592653589793 : go.GoFloat64) * _z_119 : go.GoFloat64)) : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L165"
                    if (_z_119 == ((0 : go.GoFloat64))) {
                        _gotoNext = 190665i64;
                    } else {
                        _gotoNext = 190696i64;
                    };
                } else if (__value__ == (190665i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L166"
                    return go._internal.math.Math_inf.inf(_signgam_117);
                    _gotoNext = 190696i64;
                } else if (__value__ == (190696i64)) {
                    {
                        var __tmp__ = go._internal.math.Math__stirling._stirling(_q_113);
                        _sq1_120 = @:tmpset0 __tmp__._0;
                        _sq2_121 = @:tmpset0 __tmp__._1;
                    };
                    _absz_122 = go._internal.math.Math_abs.abs(_z_119);
                    _d_123 = ((_absz_122 * _sq1_120 : go.GoFloat64) * _sq2_121 : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L171"
                    if (go._internal.math.Math_isinf.isInf(_d_123, (0 : go.GoInt))) {
                        _gotoNext = 190778i64;
                    } else {
                        _gotoNext = 190818i64;
                    };
                } else if (__value__ == (190778i64)) {
                    _z_119 = ((((3.141592653589793 : go.GoFloat64) / _absz_122 : go.GoFloat64) / _sq1_120 : go.GoFloat64) / _sq2_121 : go.GoFloat64);
                    _gotoNext = 190840i64;
                } else if (__value__ == (190818i64)) {
                    _gotoNext = 190818i64;
                    _z_119 = ((3.141592653589793 : go.GoFloat64) / _d_123 : go.GoFloat64);
                    0i64;
                    _gotoNext = 190840i64;
                } else if (__value__ == (190840i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L176"
                    return ((_signgam_117 : go.GoFloat64) * _z_119 : go.GoFloat64);
                    _gotoNext = 190893i64;
                } else if (__value__ == (190893i64)) {
                    _z_124 = (1 : go.GoFloat64);
                    0i64;
                    _gotoNext = 190903i64;
                } else if (__value__ == (190903i64)) {
                    //"file:///#L0"
                    if ((_x >= (3 : go.GoFloat64) : Bool)) {
                        _gotoNext = 190914i64;
                    } else {
                        _gotoNext = 190944i64;
                    };
                } else if (__value__ == (190914i64)) {
                    _x = (_x - (1 : go.GoFloat64) : go.GoFloat64);
                    _z_124 = (_z_124 * _x : go.GoFloat64);
                    _gotoNext = 190903i64;
                } else if (__value__ == (190944i64)) {
                    0i64;
                    _gotoNext = 190944i64;
                    //"file:///#L0"
                    if ((_x < (0 : go.GoFloat64) : Bool)) {
                        _gotoNext = 190954i64;
                    } else {
                        _gotoNext = 191020i64;
                    };
                } else if (__value__ == (190954i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L186"
                    if ((_x > (-1e-09 : go.GoFloat64) : Bool)) {
                        _gotoNext = 190972i64;
                    } else {
                        _gotoNext = 190994i64;
                    };
                } else if (__value__ == (190972i64)) {
                    _gotoNext = 191350i64;
                } else if (__value__ == (190994i64)) {
                    _z_124 = (_z_124 / _x : go.GoFloat64);
                    _x = (_x + (1 : go.GoFloat64) : go.GoFloat64);
                    _gotoNext = 190944i64;
                } else if (__value__ == (191020i64)) {
                    0i64;
                    _gotoNext = 191020i64;
                    //"file:///#L0"
                    if ((_x < (2 : go.GoFloat64) : Bool)) {
                        _gotoNext = 191030i64;
                    } else {
                        _gotoNext = 191096i64;
                    };
                } else if (__value__ == (191030i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L193"
                    if ((_x < (1e-09 : go.GoFloat64) : Bool)) {
                        _gotoNext = 191047i64;
                    } else {
                        _gotoNext = 191069i64;
                    };
                } else if (__value__ == (191047i64)) {
                    _gotoNext = 191350i64;
                } else if (__value__ == (191069i64)) {
                    _z_124 = (_z_124 / _x : go.GoFloat64);
                    _x = (_x + (1 : go.GoFloat64) : go.GoFloat64);
                    _gotoNext = 191020i64;
                } else if (__value__ == (191096i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L200"
                    if (_x == ((2 : go.GoFloat64))) {
                        _gotoNext = 191106i64;
                    } else {
                        _gotoNext = 191124i64;
                    };
                } else if (__value__ == (191106i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L201"
                    return _z_124;
                    _gotoNext = 191124i64;
                } else if (__value__ == (191124i64)) {
                    _x = (_x - (2 : go.GoFloat64) : go.GoFloat64);
                    _p_114 = (((((((((((((((((_x * go._internal.math.Math___gamp.__gamP[(0 : go.GoInt)] : go.GoFloat64) + go._internal.math.Math___gamp.__gamP[(1 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamp.__gamP[(2 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamp.__gamP[(3 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamp.__gamP[(4 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamp.__gamP[(5 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamp.__gamP[(6 : go.GoInt)] : go.GoFloat64);
                    _q_113 = ((((((((((((((((((((_x * go._internal.math.Math___gamq.__gamQ[(0 : go.GoInt)] : go.GoFloat64) + go._internal.math.Math___gamq.__gamQ[(1 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamq.__gamQ[(2 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamq.__gamQ[(3 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamq.__gamQ[(4 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamq.__gamQ[(5 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamq.__gamQ[(6 : go.GoInt)] : go.GoFloat64)) * _x : go.GoFloat64) + go._internal.math.Math___gamq.__gamQ[(7 : go.GoInt)] : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L207"
                    return ((_z_124 * _p_114 : go.GoFloat64) / _q_113 : go.GoFloat64);
                    _gotoNext = 191350i64;
                } else if (__value__ == (191350i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L210"
                    if (_x == ((0 : go.GoFloat64))) {
                        _gotoNext = 191368i64;
                    } else {
                        _gotoNext = 191390i64;
                    };
                } else if (__value__ == (191368i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L211"
                    return go._internal.math.Math_inf.inf((1 : go.GoInt));
                    _gotoNext = 191390i64;
                } else if (__value__ == (191390i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L213"
                    return (_z_124 / (((((1 : go.GoFloat64) + ((0.5772156649015329 : go.GoFloat64) * _x : go.GoFloat64) : go.GoFloat64)) * _x : go.GoFloat64)) : go.GoFloat64);
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
