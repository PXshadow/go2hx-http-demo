package go._internal.math;
import go._internal.math.bits.Bits;
function _isNegInt(_x:go.GoFloat64):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L217"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            var __tmp__ = go._internal.math.Math_modf.modf(_x), __0:go.GoFloat64 = __tmp__._0, _xf:go.GoFloat64 = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L219"
            return _xf == ((0 : go.GoFloat64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/gamma.go#L221"
        return false;
    }
