package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function _seedrand(_x:go.GoInt32):go.GoInt32 {
        {};
        var _hi = (_x / (44488 : go.GoInt32) : go.GoInt32);
        var _lo = (_x % (44488 : go.GoInt32) : go.GoInt32);
        _x = (((48271 : go.GoInt32) * _lo : go.GoInt32) - ((3399 : go.GoInt32) * _hi : go.GoInt32) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L197"
        if ((_x < (0 : go.GoInt32) : Bool)) {
            _x = (_x + ((2147483647 : go.GoInt32)) : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rng.go#L200"
        return _x;
    }
