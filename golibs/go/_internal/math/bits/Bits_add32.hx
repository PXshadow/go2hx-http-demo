package go._internal.math.bits;
function add32(_x:go.GoUInt32, _y:go.GoUInt32, _carry:go.GoUInt32):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } {
        var _sum = (0 : go.GoUInt32), _carryOut = (0 : go.GoUInt32);
        var _sum64 = (((_x : go.GoUInt64) + (_y : go.GoUInt64) : go.GoUInt64) + (_carry : go.GoUInt64) : go.GoUInt64);
        _sum = (_sum64 : go.GoUInt32);
        _carryOut = ((_sum64 >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L378"
        return { _0 : _sum, _1 : _carryOut };
    }
