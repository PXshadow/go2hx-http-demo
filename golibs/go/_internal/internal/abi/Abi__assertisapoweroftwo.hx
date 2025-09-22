package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function _assertIsAPowerOfTwo(_x:go.GoUInt8):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L60"
        if (_x == ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L61"
            throw new go.AnyInterface(("Zero is not a power of two" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L63"
        if ((_x & -_x : go.GoUInt8) == (_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L64"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L66"
        throw new go.AnyInterface(("Not a power of two" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
