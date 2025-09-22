package go._internal.math;
import go._internal.math.bits.Bits;
function modf(_f:go.GoFloat64):{ var _0 : go.GoFloat64; var _1 : go.GoFloat64; } {
        var _int = (0 : go.GoFloat64), _frac = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L15"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L16"
            return go._internal.math.Math__archmodf._archModf(_f);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L18"
        return go._internal.math.Math__modf._modf(_f);
    }
