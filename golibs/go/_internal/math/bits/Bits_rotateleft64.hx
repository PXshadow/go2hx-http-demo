package go._internal.math.bits;
function rotateLeft64(_x:go.GoUInt64, _k:go.GoInt):go.GoUInt64 {
        {};
        var _s = ((_k : go.GoUInt) & (63u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L220"
        return ((_x << _s : go.GoUInt64) | (_x >> (((64u32 : go.GoUInt) - _s : go.GoUInt)) : go.GoUInt64) : go.GoUInt64);
    }
