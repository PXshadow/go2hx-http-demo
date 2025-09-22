package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function xORBytes(_dst:go.Slice<go.GoUInt8>, _x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):go.GoInt {
        var _n = (_x.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor.go#L13"
        if (((_y.length) < _n : Bool)) {
            _n = (_y.length);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor.go#L16"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor.go#L17"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor.go#L19"
        if ((_n > (_dst.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor.go#L20"
            throw new go.AnyInterface(("subtle.XORBytes: dst too short" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor.go#L22"
        go._internal.crypto.subtle.Subtle__xorbytes._xorBytes(go.Go.pointer(_dst[(0 : go.GoInt)]), go.Go.pointer(_x[(0 : go.GoInt)]), go.Go.pointer(_y[(0 : go.GoInt)]), _n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor.go#L23"
        return _n;
    }
