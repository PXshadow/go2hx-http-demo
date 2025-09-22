package go._internal.math;
import go._internal.math.bits.Bits;
function frexp(_f:go.GoFloat64):{ var _0 : go.GoFloat64; var _1 : go.GoInt; } {
        var _frac = (0 : go.GoFloat64), _exp = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/frexp.go#L18"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/frexp.go#L19"
            return go._internal.math.Math__archfrexp._archFrexp(_f);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/frexp.go#L21"
        return go._internal.math.Math__frexp._frexp(_f);
    }
