package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function initializedOffset(_off:go.GoInt, _align:go.GoUInt8, _ptrSize:go.GoUInt8, _twoWordAlignSlices:Bool):go._internal.internal.abi.Abi_offset.Offset {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L71"
        go._internal.internal.abi.Abi__assertisapoweroftwo._assertIsAPowerOfTwo(_align);
        var _o0 = (go._internal.internal.abi.Abi_newoffset.newOffset(_ptrSize, _twoWordAlignSlices)?.__copy__() : go._internal.internal.abi.Abi_offset.Offset);
        _o0._off = (_off : go.GoUInt64);
        _o0._align = _align;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L75"
        return _o0?.__copy__();
    }
