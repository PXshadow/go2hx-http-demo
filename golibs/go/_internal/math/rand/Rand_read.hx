package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L477"
        return go._internal.math.rand.Rand__globalrand._globalRand().read(_p);
    }
