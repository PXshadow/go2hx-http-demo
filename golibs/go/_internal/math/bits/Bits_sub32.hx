package go._internal.math.bits;
function sub32(_x:go.GoUInt32, _y:go.GoUInt32, _borrow:go.GoUInt32):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } {
        var _diff = (0 : go.GoUInt32), _borrowOut = (0 : go.GoUInt32);
        _diff = ((_x - _y : go.GoUInt32) - _borrow : go.GoUInt32);
        _borrowOut = ((((((-1 ^ _x) & _y : go.GoUInt32)) | (((-1 ^ (_x ^ _y : go.GoUInt32)) & _diff : go.GoUInt32)) : go.GoUInt32)) >> (31i64 : go.GoUInt64) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L423"
        return { _0 : _diff, _1 : _borrowOut };
    }
