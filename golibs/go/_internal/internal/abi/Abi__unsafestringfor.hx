package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function _unsafeStringFor(_b:go.Pointer<go.GoUInt8>, _l:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/unsafestring_go120.go#L13"
        return (go._internal.unsafe.Unsafe_string.string(_b, _l) : go.GoString)?.__copy__();
    }
