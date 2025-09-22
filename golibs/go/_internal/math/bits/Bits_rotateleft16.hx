package go._internal.math.bits;
function rotateLeft16(_x:go.GoUInt16, _k:go.GoInt):go.GoUInt16 {
        {};
        var _s = ((_k : go.GoUInt) & (15u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L200"
        return ((_x << _s : go.GoUInt16) | (_x >> (((16u32 : go.GoUInt) - _s : go.GoUInt)) : go.GoUInt16) : go.GoUInt16);
    }
