package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function _xorBytes(_dstb:go.Pointer<go.GoUInt8>, _xb:go.Pointer<go.GoUInt8>, _yb:go.Pointer<go.GoUInt8>, _n:go.GoInt):Void {
        var _dst = go._internal.unsafe.Unsafe_slice.slice(_dstb, _n);
        var _x = go._internal.unsafe.Unsafe_slice.slice(_xb, _n);
        var _y = go._internal.unsafe.Unsafe_slice.slice(_yb, _n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L28"
        if ((false || go._internal.crypto.subtle.Subtle__aligned._aligned(_dstb, _xb, _yb) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L29"
            go._internal.crypto.subtle.Subtle__xorloop._xorLoop(go._internal.crypto.subtle.Subtle__words._words(_dst), go._internal.crypto.subtle.Subtle__words._words(_x), go._internal.crypto.subtle.Subtle__words._words(_y));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L30"
            if (((new go.GoUIntptr(_n) : go.GoUIntptr) % (new go.GoUIntptr(4) : go.GoUIntptr) : go.GoUIntptr) == ((new go.GoUIntptr(0) : go.GoUIntptr))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L31"
                return;
            };
            var _done = (_n & ((((new go.GoUIntptr(3) : go.GoUIntptr) : go.GoInt) ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt);
            _dst = (_dst.__slice__(_done) : go.Slice<go.GoUInt8>);
            _x = (_x.__slice__(_done) : go.Slice<go.GoUInt8>);
            _y = (_y.__slice__(_done) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L38"
        go._internal.crypto.subtle.Subtle__xorloop._xorLoop(_dst, _x, _y);
    }
