package go._internal.math;
import go._internal.math.bits.Bits;
function pow10(_n:go.GoInt):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow10.go#L32"
        if ((((0 : go.GoInt) <= _n : Bool) && (_n <= (308 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow10.go#L33"
            return (go._internal.math.Math__pow10postab32._pow10postab32[(((_n : go.GoUInt) / (32u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] * go._internal.math.Math__pow10tab._pow10tab[(((_n : go.GoUInt) % (32u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow10.go#L36"
        if ((((-323 : go.GoInt) <= _n : Bool) && (_n <= (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow10.go#L37"
            return (go._internal.math.Math__pow10negtab32._pow10negtab32[(((-_n : go.GoUInt) / (32u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] / go._internal.math.Math__pow10tab._pow10tab[(((-_n : go.GoUInt) % (32u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow10.go#L41"
        if ((_n > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow10.go#L42"
            return go._internal.math.Math_inf.inf((1 : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow10.go#L46"
        return (0 : go.GoFloat64);
    }
