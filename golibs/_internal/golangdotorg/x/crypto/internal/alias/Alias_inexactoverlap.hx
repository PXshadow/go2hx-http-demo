package _internal.golangdotorg.x.crypto.internal.alias;
import go._internal.reflect.Reflect;
function inexactOverlap(_x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/alias/alias_purego.go#L31"
        if ((((_x.length) == ((0 : go.GoInt)) || (_y.length) == ((0 : go.GoInt)) : Bool) || (go.Go.pointer(_x[(0 : go.GoInt)]) == go.Go.pointer(_y[(0 : go.GoInt)])) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/alias/alias_purego.go#L32"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/alias/alias_purego.go#L34"
        return _internal.golangdotorg.x.crypto.internal.alias.Alias_anyoverlap.anyOverlap(_x, _y);
    }
