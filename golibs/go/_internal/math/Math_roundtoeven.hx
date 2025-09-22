package go._internal.math;
import go._internal.math.bits.Bits;
function roundToEven(_x:go.GoFloat64):go.GoFloat64 {
        var _bits = (go._internal.math.Math_float64bits.float64bits(_x) : go.GoUInt64);
        var _e = (((_bits >> (52i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt) & (2047u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/floor.go#L134"
        if ((_e >= (1023u32 : go.GoUInt) : Bool)) {
            {};
            _e = (_e - ((1023u32 : go.GoUInt)) : go.GoUInt);
            _bits = (_bits + (((((2251799813685247i64 : go.GoUInt64) + (((_bits >> (((52u32 : go.GoUInt) - _e : go.GoUInt)) : go.GoUInt64)) & (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64)) >> _e : go.GoUInt64)) : go.GoUInt64);
            _bits = (_bits & (((((4503599627370495i64 : go.GoUInt64) >> _e : go.GoUInt64)) ^ (-1i64 : go.GoInt32) : go.GoUInt64)) : go.GoUInt64);
        } else if (((_e == (1022u32 : go.GoUInt)) && ((_bits & (4503599627370495i64 : go.GoUInt64) : go.GoUInt64) != (0i64 : go.GoUInt64)) : Bool)) {
            _bits = ((_bits & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) | (4607182418800017408i64 : go.GoUInt64) : go.GoUInt64);
        } else {
            _bits = (_bits & ((-9223372036854775808i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/floor.go#L150"
        return go._internal.math.Math_float64frombits.float64frombits(_bits);
    }
