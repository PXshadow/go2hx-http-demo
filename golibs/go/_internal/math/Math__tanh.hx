package go._internal.math;
import go._internal.math.bits.Bits;
function _tanh(_x:go.GoFloat64):go.GoFloat64 {
        {};
        var _z = (go._internal.math.Math_abs.abs(_x) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/tanh.go#L85"
        if ((_z > (44.014845965556525 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/tanh.go#L87"
            if ((_x < (0 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/tanh.go#L88"
                return (-1 : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/tanh.go#L90"
            return (1 : go.GoFloat64);
        } else if ((_z >= (0.625 : go.GoFloat64) : Bool)) {
            var _s = (go._internal.math.Math_exp.exp(((2 : go.GoFloat64) * _z : go.GoFloat64)) : go.GoFloat64);
            _z = ((1 : go.GoFloat64) - ((2 : go.GoFloat64) / ((_s + (1 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/tanh.go#L94"
            if ((_x < (0 : go.GoFloat64) : Bool)) {
                _z = -_z;
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/tanh.go#L98"
            if (_x == ((0 : go.GoFloat64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/tanh.go#L99"
                return _x;
            };
            var _s = (_x * _x : go.GoFloat64);
            _z = (_x + (((_x * _s : go.GoFloat64) * ((((((go._internal.math.Math__tanhp._tanhP[(0 : go.GoInt)] * _s : go.GoFloat64) + go._internal.math.Math__tanhp._tanhP[(1 : go.GoInt)] : go.GoFloat64)) * _s : go.GoFloat64) + go._internal.math.Math__tanhp._tanhP[(2 : go.GoInt)] : go.GoFloat64)) : go.GoFloat64) / ((((((((_s + go._internal.math.Math__tanhq._tanhQ[(0 : go.GoInt)] : go.GoFloat64)) * _s : go.GoFloat64) + go._internal.math.Math__tanhq._tanhQ[(1 : go.GoInt)] : go.GoFloat64)) * _s : go.GoFloat64) + go._internal.math.Math__tanhq._tanhQ[(2 : go.GoInt)] : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/tanh.go#L104"
        return _z;
    }
