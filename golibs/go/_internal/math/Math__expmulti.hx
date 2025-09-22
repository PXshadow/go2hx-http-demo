package go._internal.math;
import go._internal.math.bits.Bits;
function _expmulti(_hi:go.GoFloat64, _lo:go.GoFloat64, _k:go.GoInt):go.GoFloat64 {
        {};
        var _r = (_hi - _lo : go.GoFloat64);
        var _t = (_r * _r : go.GoFloat64);
        var _c = (_r - (_t * (((0.16666666666666666 : go.GoFloat64) + (_t * (((-0.0027777777777015593 : go.GoFloat64) + (_t * (((6.613756321437934e-05 : go.GoFloat64) + (_t * (((-1.6533902205465252e-06 : go.GoFloat64) + (_t * (4.1381367970572385e-08 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        var _y = ((1 : go.GoFloat64) - ((((_lo - (((_r * _c : go.GoFloat64)) / (((2 : go.GoFloat64) - _c : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) - _hi : go.GoFloat64)) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/exp.go#L202"
        return go._internal.math.Math_ldexp.ldexp(_y, _k);
    }
