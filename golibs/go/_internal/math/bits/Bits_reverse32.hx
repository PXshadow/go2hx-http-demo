package go._internal.math.bits;
function reverse32(_x:go.GoUInt32):go.GoUInt32 {
        {};
        _x = (((_x >> (1i64 : go.GoUInt64) : go.GoUInt32) & (1431655765u32 : go.GoUInt32) : go.GoUInt32) | ((_x & (1431655765u32 : go.GoUInt32) : go.GoUInt32) << (1i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
        _x = (((_x >> (2i64 : go.GoUInt64) : go.GoUInt32) & (858993459u32 : go.GoUInt32) : go.GoUInt32) | ((_x & (858993459u32 : go.GoUInt32) : go.GoUInt32) << (2i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
        _x = (((_x >> (4i64 : go.GoUInt64) : go.GoUInt32) & (252645135u32 : go.GoUInt32) : go.GoUInt32) | ((_x & (252645135u32 : go.GoUInt32) : go.GoUInt32) << (4i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L249"
        return go._internal.math.bits.Bits_reversebytes32.reverseBytes32(_x);
    }
