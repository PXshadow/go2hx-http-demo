package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function commonOffset(_ptrSize:go.GoInt, _twoWordAlignSlices:Bool):go._internal.internal.abi.Abi_offset.Offset {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L166"
        return go._internal.internal.abi.Abi_initializedoffset.initializedOffset(go._internal.internal.abi.Abi_commonsize.commonSize(_ptrSize), (_ptrSize : go.GoUInt8), (_ptrSize : go.GoUInt8), _twoWordAlignSlices)?.__copy__();
    }
