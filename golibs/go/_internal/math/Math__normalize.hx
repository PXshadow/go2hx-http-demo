package go._internal.math;
import go._internal.math.bits.Bits;
function _normalize(_x:go.GoFloat64):{ var _0 : go.GoFloat64; var _1 : go.GoInt; } {
        var _y = (0 : go.GoFloat64), _exp = (0 : go.GoInt);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits.go#L58"
        if ((go._internal.math.Math_abs.abs(_x) < (2.2250738585072014e-308 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits.go#L59"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; } = { _0 : (_x * (4.503599627370496e+15 : go.GoFloat64) : go.GoFloat64), _1 : (-52 : go.GoInt) };
                _y = __tmp__._0;
                _exp = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits.go#L61"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; } = { _0 : _x, _1 : (0 : go.GoInt) };
            _y = __tmp__._0;
            _exp = __tmp__._1;
            __tmp__;
        };
    }
