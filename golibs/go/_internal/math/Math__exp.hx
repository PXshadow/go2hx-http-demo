package go._internal.math;
import go._internal.math.bits.Bits;
function _exp(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L111"
        if ((go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L113"
            return _x;
        } else if (go._internal.math.Math_isinf.isInf(_x, (-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L115"
            return (0 : go.GoFloat64);
        } else if ((_x > (709.782712893384 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L117"
            return go._internal.math.Math_inf.inf((1 : go.GoInt));
        } else if ((_x < (-745.1332191019411 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L119"
            return (0 : go.GoFloat64);
        } else if ((((-3.725290298461914e-09 : go.GoFloat64) < _x : Bool) && (_x < (3.725290298461914e-09 : go.GoFloat64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L121"
            return ((1 : go.GoFloat64) + _x : go.GoFloat64);
        };
        var _k:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L126"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _k = ((((1.4426950408889634 : go.GoFloat64) * _x : go.GoFloat64) - (0.5 : go.GoFloat64) : go.GoFloat64) : go.GoInt);
        } else if ((_x > (0 : go.GoFloat64) : Bool)) {
            _k = ((((1.4426950408889634 : go.GoFloat64) * _x : go.GoFloat64) + (0.5 : go.GoFloat64) : go.GoFloat64) : go.GoInt);
        };
        var _hi = (_x - ((_k : go.GoFloat64) * (0.6931471803691238 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64);
        var _lo = ((_k : go.GoFloat64) * (1.9082149292705877e-10 : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L136"
        return go._internal.math.Math__expmulti._expmulti(_hi, _lo, _k);
    }
