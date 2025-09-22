package go._internal.math.bits;
function add64(_x:go.GoUInt64, _y:go.GoUInt64, _carry:go.GoUInt64):{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } {
        var _sum = (0 : go.GoUInt64), _carryOut = (0 : go.GoUInt64);
        _sum = ((_x + _y : go.GoUInt64) + _carry : go.GoUInt64);
        _carryOut = (((((_x & _y : go.GoUInt64)) | ((((_x | _y : go.GoUInt64)) & ((_sum ^ (-1i64 : go.GoInt32) : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)) >> (63i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L392"
        return { _0 : _sum, _1 : _carryOut };
    }
