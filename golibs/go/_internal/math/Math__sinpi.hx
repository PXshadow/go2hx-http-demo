package go._internal.math;
import go._internal.math.bits.Bits;
function _sinPi(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L330"
        if ((_x < (0.25 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L331"
            return -go._internal.math.Math_sin.sin(((3.141592653589793 : go.GoFloat64) * _x : go.GoFloat64));
        };
        var _z = (go._internal.math.Math_floor.floor(_x) : go.GoFloat64);
        var _n:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L337"
        if (_z != (_x)) {
            _x = go._internal.math.Math_mod.mod(_x, (2 : go.GoFloat64));
            _n = ((_x * (4 : go.GoFloat64) : go.GoFloat64) : go.GoInt);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L341"
            if ((_x >= (9.007199254740992e+15 : go.GoFloat64) : Bool)) {
                _x = (0 : go.GoFloat64);
                _n = (0 : go.GoInt);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L345"
                if ((_x < (4.503599627370496e+15 : go.GoFloat64) : Bool)) {
                    _z = (_x + (4.503599627370496e+15 : go.GoFloat64) : go.GoFloat64);
                };
                _n = (((1i64 : go.GoUInt64) & go._internal.math.Math_float64bits.float64bits(_z) : go.GoUInt64) : go.GoInt);
                _x = (_n : go.GoFloat64);
                _n = (_n << ((2i64 : go.GoUInt64)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L353"
        {
            final __value__ = _n;
            if (__value__ == ((0 : go.GoInt))) {
                _x = go._internal.math.Math_sin.sin(((3.141592653589793 : go.GoFloat64) * _x : go.GoFloat64));
            } else if (__value__ == ((1 : go.GoInt)) || __value__ == ((2 : go.GoInt))) {
                _x = go._internal.math.Math_cos.cos(((3.141592653589793 : go.GoFloat64) * (((0.5 : go.GoFloat64) - _x : go.GoFloat64)) : go.GoFloat64));
            } else if (__value__ == ((3 : go.GoInt)) || __value__ == ((4 : go.GoInt))) {
                _x = go._internal.math.Math_sin.sin(((3.141592653589793 : go.GoFloat64) * (((1 : go.GoFloat64) - _x : go.GoFloat64)) : go.GoFloat64));
            } else if (__value__ == ((5 : go.GoInt)) || __value__ == ((6 : go.GoInt))) {
                _x = -go._internal.math.Math_cos.cos(((3.141592653589793 : go.GoFloat64) * ((_x - (1.5 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64));
            } else {
                _x = go._internal.math.Math_sin.sin(((3.141592653589793 : go.GoFloat64) * ((_x - (2 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/lgamma.go#L365"
        return -_x;
    }
