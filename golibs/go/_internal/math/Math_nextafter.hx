package go._internal.math;
import go._internal.math.bits.Bits;
function nextafter(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        var _r = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/nextafter.go#L38"
        if ((go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isnan.isNaN(_y) : Bool)) {
            _r = go._internal.math.Math_nan.naN();
        } else if (_x == (_y)) {
            _r = _x;
        } else if (_x == ((0 : go.GoFloat64))) {
            _r = go._internal.math.Math_copysign.copysign(go._internal.math.Math_float64frombits.float64frombits((1i64 : go.GoUInt64)), _y);
        } else if (((_y > _x : Bool)) == ((_x > (0 : go.GoFloat64) : Bool))) {
            _r = go._internal.math.Math_float64frombits.float64frombits((go._internal.math.Math_float64bits.float64bits(_x) + (1i64 : go.GoUInt64) : go.GoUInt64));
        } else {
            _r = go._internal.math.Math_float64frombits.float64frombits((go._internal.math.Math_float64bits.float64bits(_x) - (1i64 : go.GoUInt64) : go.GoUInt64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/nextafter.go#L50"
        return _r;
    }
