package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function shuffle(_n:go.GoInt, _swap:(go.GoInt, go.GoInt) -> Void):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/rand/rand.go#L470"
        go._internal.math.rand.Rand__globalrand._globalRand().shuffle(_n, _swap);
    }
