package go._internal.math;
import go._internal.math.bits.Bits;
function nextafter32(_x:go.GoFloat32, _y:go.GoFloat32):go.GoFloat32 {
        var _r = (0 : go.GoFloat32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/nextafter.go#L15"
        if ((go._internal.math.Math_isnan.isNaN((_x : go.GoFloat64)) || go._internal.math.Math_isnan.isNaN((_y : go.GoFloat64)) : Bool)) {
            _r = (go._internal.math.Math_nan.naN() : go.GoFloat32);
        } else if (_x == (_y)) {
            _r = _x;
        } else if (_x == ((0 : go.GoFloat64))) {
            _r = (go._internal.math.Math_copysign.copysign((go._internal.math.Math_float32frombits.float32frombits((1u32 : go.GoUInt32)) : go.GoFloat64), (_y : go.GoFloat64)) : go.GoFloat32);
        } else if (((_y > _x : Bool)) == ((_x > (0 : go.GoFloat64) : Bool))) {
            _r = go._internal.math.Math_float32frombits.float32frombits((go._internal.math.Math_float32bits.float32bits(_x) + (1u32 : go.GoUInt32) : go.GoUInt32));
        } else {
            _r = go._internal.math.Math_float32frombits.float32frombits((go._internal.math.Math_float32bits.float32bits(_x) - (1u32 : go.GoUInt32) : go.GoUInt32));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/nextafter.go#L27"
        return _r;
    }
