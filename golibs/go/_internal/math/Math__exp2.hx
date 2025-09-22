package go._internal.math;
import go._internal.math.bits.Bits;
function _exp2(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L159"
        if ((go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L161"
            return _x;
        } else if (go._internal.math.Math_isinf.isInf(_x, (-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L163"
            return (0 : go.GoFloat64);
        } else if ((_x > (1023.9999999999999 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L165"
            return go._internal.math.Math_inf.inf((1 : go.GoInt));
        } else if ((_x < (-1074 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L167"
            return (0 : go.GoFloat64);
        };
        var _k:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L173"
        if ((_x > (0 : go.GoFloat64) : Bool)) {
            _k = ((_x + (0.5 : go.GoFloat64) : go.GoFloat64) : go.GoInt);
        } else if ((_x < (0 : go.GoFloat64) : Bool)) {
            _k = ((_x - (0.5 : go.GoFloat64) : go.GoFloat64) : go.GoInt);
        };
        var _t = (_x - (_k : go.GoFloat64) : go.GoFloat64);
        var _hi = (_t * (0.6931471803691238 : go.GoFloat64) : go.GoFloat64);
        var _lo = (-_t * (1.9082149292705877e-10 : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L184"
        return go._internal.math.Math__expmulti._expmulti(_hi, _lo, _k);
    }
