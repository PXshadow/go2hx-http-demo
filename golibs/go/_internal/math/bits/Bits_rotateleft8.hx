package go._internal.math.bits;
function rotateLeft8(_x:go.GoUInt8, _k:go.GoInt):go.GoUInt8 {
        {};
        var _s = ((_k : go.GoUInt) & (7u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L190"
        return ((_x << _s : go.GoUInt8) | (_x >> (((8u32 : go.GoUInt) - _s : go.GoUInt)) : go.GoUInt8) : go.GoUInt8);
    }
