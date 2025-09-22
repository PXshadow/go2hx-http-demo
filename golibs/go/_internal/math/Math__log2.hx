package go._internal.math;
import go._internal.math.bits.Bits;
function _log2(_x:go.GoFloat64):go.GoFloat64 {
        var __tmp__ = go._internal.math.Math_frexp.frexp(_x), _frac:go.GoFloat64 = __tmp__._0, _exp:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log10.go#L33"
        if (_frac == ((0.5 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log10.go#L34"
            return ((_exp - (1 : go.GoInt) : go.GoInt) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log10.go#L36"
        return ((go._internal.math.Math_log.log(_frac) * (1.4426950408889634 : go.GoFloat64) : go.GoFloat64) + (_exp : go.GoFloat64) : go.GoFloat64);
    }
