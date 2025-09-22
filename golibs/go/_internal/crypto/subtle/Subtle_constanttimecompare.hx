package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function constantTimeCompare(_x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L14"
        if ((_x.length) != ((_y.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L15"
            return (0 : go.GoInt);
        };
        var _v:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L20"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_x.length) : Bool)) {
                _v = (_v | ((_x[(_i : go.GoInt)] ^ _y[(_i : go.GoInt)] : go.GoUInt8)) : go.GoUInt8);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L24"
        return go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_v, (0 : go.GoUInt8));
    }
