package go._internal.math;
import go._internal.math.bits.Bits;
function _tan(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L97"
        if (((_x == (0 : go.GoFloat64)) || go._internal.math.Math_isnan.isNaN(_x) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L99"
            return _x;
        } else if (go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L101"
            return go._internal.math.Math_nan.naN();
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L106"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sign = true;
        };
        var _j:go.GoUInt64 = (0 : go.GoUInt64);
        var _y:go.GoFloat64 = (0 : go.GoFloat64), _z:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L112"
        if ((_x >= (5.36870912e+08 : go.GoFloat64) : Bool)) {
            {
                var __tmp__ = go._internal.math.Math__trigreduce._trigReduce(_x);
                _j = @:tmpset0 __tmp__._0;
                _z = @:tmpset0 __tmp__._1;
            };
        } else {
            _j = ((_x * (1.2732395447351628 : go.GoFloat64) : go.GoFloat64) : go.GoUInt64);
            _y = (_j : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L119"
            if ((_j & (1i64 : go.GoUInt64) : go.GoUInt64) == ((1i64 : go.GoUInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L120"
                _j++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L121"
                _y++;
            };
            _z = (((((_x - (_y * (0.7853981256484985 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) - (_y * (3.774894707930798e-08 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) - (_y * (2.6951514290790595e-15 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64);
        };
        var _zz = (_z * _z : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L128"
        if ((_zz > (1e-14 : go.GoFloat64) : Bool)) {
            _y = (_z + (_z * (((_zz * (((((((go._internal.math.Math___tanp.__tanP[(0 : go.GoInt)] * _zz : go.GoFloat64)) + go._internal.math.Math___tanp.__tanP[(1 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___tanp.__tanP[(2 : go.GoInt)] : go.GoFloat64)) : go.GoFloat64) / (((((((((((_zz + go._internal.math.Math___tanq.__tanQ[(1 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___tanq.__tanQ[(2 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___tanq.__tanQ[(3 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___tanq.__tanQ[(4 : go.GoInt)] : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        } else {
            _y = _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L133"
        if ((_j & (2i64 : go.GoUInt64) : go.GoUInt64) == ((2i64 : go.GoUInt64))) {
            _y = ((-1 : go.GoFloat64) / _y : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L136"
        if (_sign) {
            _y = -_y;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/tan.go#L139"
        return _y;
    }
