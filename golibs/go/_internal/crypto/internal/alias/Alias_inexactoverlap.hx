package go._internal.crypto.internal.alias;
function inexactOverlap(_x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/alias/alias.go#L26"
        if ((((_x.length) == ((0 : go.GoInt)) || (_y.length) == ((0 : go.GoInt)) : Bool) || (go.Go.pointer(_x[(0 : go.GoInt)]) == go.Go.pointer(_y[(0 : go.GoInt)])) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/alias/alias.go#L27"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/alias/alias.go#L29"
        return go._internal.crypto.internal.alias.Alias_anyoverlap.anyOverlap(_x, _y);
    }
