package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function constantTimeCopy(_v:go.GoInt, _x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L45"
        if ((_x.length) != ((_y.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L46"
            throw new go.AnyInterface(("subtle: slices have different lengths" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _xmask = ((_v - (1 : go.GoInt) : go.GoInt) : go.GoUInt8);
        var _ymask = (-1 ^ ((_v - (1 : go.GoInt) : go.GoInt)) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L51"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_x.length) : Bool)) {
                _x[(_i : go.GoInt)] = ((_x[(_i : go.GoInt)] & _xmask : go.GoUInt8) | (_y[(_i : go.GoInt)] & _ymask : go.GoUInt8) : go.GoUInt8);
                _i++;
            };
        };
    }
