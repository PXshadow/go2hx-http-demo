package go._internal.math;
import go._internal.math.bits.Bits;
function y0(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L173"
        if (((_x < (0 : go.GoFloat64) : Bool) || go._internal.math.Math_isnan.isNaN(_x) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L175"
            return go._internal.math.Math_nan.naN();
        } else if (go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L177"
            return (0 : go.GoFloat64);
        } else if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L179"
            return go._internal.math.Math_inf.inf((-1 : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L182"
        if ((_x >= (2 : go.GoFloat64) : Bool)) {
            var __tmp__ = go._internal.math.Math_sincos.sincos(_x), _s:go.GoFloat64 = __tmp__._0, _c:go.GoFloat64 = __tmp__._1;
            var _ss = (_s - _c : go.GoFloat64);
            var _cc = (_s + _c : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L203"
            if ((_x < (8.988465674311579e+307 : go.GoFloat64) : Bool)) {
                var _z = (-go._internal.math.Math_cos.cos((_x + _x : go.GoFloat64)) : go.GoFloat64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L205"
                if (((_s * _c : go.GoFloat64) < (0 : go.GoFloat64) : Bool)) {
                    _cc = (_z / _ss : go.GoFloat64);
                } else {
                    _ss = (_z / _cc : go.GoFloat64);
                };
            };
            var _z:go.GoFloat64 = (0 : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L212"
            if ((_x > (6.80564733841877e+38 : go.GoFloat64) : Bool)) {
                _z = (((0.5641895835477563 : go.GoFloat64) * _ss : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
            } else {
                var _u = (go._internal.math.Math__pzero._pzero(_x) : go.GoFloat64);
                var _v = (go._internal.math.Math__qzero._qzero(_x) : go.GoFloat64);
                _z = (((0.5641895835477563 : go.GoFloat64) * (((_u * _ss : go.GoFloat64) + (_v * _cc : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L219"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L221"
        if ((_x <= (7.450580596923828e-09 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L222"
            return ((-0.07380429510868723 : go.GoFloat64) + ((0.6366197723675814 : go.GoFloat64) * go._internal.math.Math_log.log(_x) : go.GoFloat64) : go.GoFloat64);
        };
        var _z = (_x * _x : go.GoFloat64);
        var _u = ((-0.07380429510868723 : go.GoFloat64) + (_z * (((0.17666645250918112 : go.GoFloat64) + (_z * (((-0.01381856719455969 : go.GoFloat64) + (_z * (((0.00034745343209368365 : go.GoFloat64) + (_z * (((-3.8140705372436416e-06 : go.GoFloat64) + (_z * (((1.9559013703502292e-08 : go.GoFloat64) + (_z * (-3.982051941321034e-11 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        var _v = ((1 : go.GoFloat64) + (_z * (((0.01273048348341237 : go.GoFloat64) + (_z * (((7.600686273503533e-05 : go.GoFloat64) + (_z * (((2.591508518404578e-07 : go.GoFloat64) + (_z * (4.4111031133267547e-10 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L227"
        return ((_u / _v : go.GoFloat64) + (((0.6366197723675814 : go.GoFloat64) * go._internal.math.Math_j0.j0(_x) : go.GoFloat64) * go._internal.math.Math_log.log(_x) : go.GoFloat64) : go.GoFloat64);
    }
