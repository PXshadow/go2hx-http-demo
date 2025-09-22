package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function _absInt32(_i:go.GoInt32):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L24"
        if ((_i < (0 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L25"
            return (-_i : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/normal.go#L27"
        return (_i : go.GoUInt32);
    }
