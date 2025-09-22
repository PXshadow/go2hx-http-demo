package go._internal.math.bits;
function rotateLeft32(_x:go.GoUInt32, _k:go.GoInt):go.GoUInt32 {
        {};
        var _s = ((_k : go.GoUInt) & (31u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L210"
        return ((_x << _s : go.GoUInt32) | (_x >> (((32u32 : go.GoUInt) - _s : go.GoUInt)) : go.GoUInt32) : go.GoUInt32);
    }
