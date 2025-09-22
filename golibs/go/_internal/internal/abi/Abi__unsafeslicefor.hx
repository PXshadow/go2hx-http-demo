package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function _unsafeSliceFor(_b:go.Pointer<go.GoUInt8>, _l:go.GoInt):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/unsafestring_go120.go#L17"
        return go._internal.unsafe.Unsafe_slice.slice(_b, _l);
    }
