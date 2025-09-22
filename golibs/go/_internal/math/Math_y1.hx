package go._internal.math;
import go._internal.math.bits.Bits;
function y1(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L172"
        if (((_x < (0 : go.GoFloat64) : Bool) || go._internal.math.Math_isnan.isNaN(_x) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L174"
            return go._internal.math.Math_nan.naN();
        } else if (go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L176"
            return (0 : go.GoFloat64);
        } else if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L178"
            return go._internal.math.Math_inf.inf((-1 : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L181"
        if ((_x >= (2 : go.GoFloat64) : Bool)) {
            var __tmp__ = go._internal.math.Math_sincos.sincos(_x), _s:go.GoFloat64 = __tmp__._0, _c:go.GoFloat64 = __tmp__._1;
            var _ss = (-_s - _c : go.GoFloat64);
            var _cc = (_s - _c : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L187"
            if ((_x < (8.988465674311579e+307 : go.GoFloat64) : Bool)) {
                var _z = (go._internal.math.Math_cos.cos((_x + _x : go.GoFloat64)) : go.GoFloat64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L189"
                if (((_s * _c : go.GoFloat64) > (0 : go.GoFloat64) : Bool)) {
                    _cc = (_z / _ss : go.GoFloat64);
                } else {
                    _ss = (_z / _cc : go.GoFloat64);
                };
            };
            var _z:go.GoFloat64 = (0 : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L207"
            if ((_x > (6.80564733841877e+38 : go.GoFloat64) : Bool)) {
                _z = (((0.5641895835477563 : go.GoFloat64) * _ss : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
            } else {
                var _u = (go._internal.math.Math__pone._pone(_x) : go.GoFloat64);
                var _v = (go._internal.math.Math__qone._qone(_x) : go.GoFloat64);
                _z = (((0.5641895835477563 : go.GoFloat64) * (((_u * _ss : go.GoFloat64) + (_v * _cc : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L214"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L216"
        if ((_x <= (5.551115123125783e-17 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L217"
            return ((-0.6366197723675814 : go.GoFloat64) / _x : go.GoFloat64);
        };
        var _z = (_x * _x : go.GoFloat64);
        var _u = ((-0.19605709064623894 : go.GoFloat64) + (_z * (((0.05044387166398113 : go.GoFloat64) + (_z * (((-0.0019125689587576355 : go.GoFloat64) + (_z * (((2.352526005616105e-05 : go.GoFloat64) + (_z * (-9.190991580398789e-08 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        var _v = ((1 : go.GoFloat64) + (_z * (((0.01991673182366499 : go.GoFloat64) + (_z * (((0.00020255258102513517 : go.GoFloat64) + (_z * (((1.3560880109751623e-06 : go.GoFloat64) + (_z * (((6.227414523646215e-09 : go.GoFloat64) + (_z * (1.6655924620799208e-11 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L222"
        return ((_x * ((_u / _v : go.GoFloat64)) : go.GoFloat64) + ((0.6366197723675814 : go.GoFloat64) * (((go._internal.math.Math_j1.j1(_x) * go._internal.math.Math_log.log(_x) : go.GoFloat64) - ((1 : go.GoFloat64) / _x : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
    }
