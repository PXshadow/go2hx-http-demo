package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function newOffset(_ptrSize:go.GoUInt8, _twoWordAlignSlices:Bool):go._internal.internal.abi.Abi_offset.Offset {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L53"
        if (_twoWordAlignSlices) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L54"
            return ({ _off : (0i64 : go.GoUInt64), _align : (1 : go.GoUInt8), _ptrSize : _ptrSize, _sliceAlign : ((2 : go.GoUInt8) * _ptrSize : go.GoUInt8) } : go._internal.internal.abi.Abi_offset.Offset);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L56"
        return ({ _off : (0i64 : go.GoUInt64), _align : (1 : go.GoUInt8), _ptrSize : _ptrSize, _sliceAlign : _ptrSize } : go._internal.internal.abi.Abi_offset.Offset);
    }
