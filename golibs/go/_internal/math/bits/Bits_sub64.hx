package go._internal.math.bits;
function sub64(_x:go.GoUInt64, _y:go.GoUInt64, _borrow:go.GoUInt64):{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } {
        var _diff = (0 : go.GoUInt64), _borrowOut = (0 : go.GoUInt64);
        _diff = ((_x - _y : go.GoUInt64) - _borrow : go.GoUInt64);
        _borrowOut = ((((((-1 ^ _x) & _y : go.GoUInt64)) | (((-1 ^ (_x ^ _y : go.GoUInt64)) & _diff : go.GoUInt64)) : go.GoUInt64)) >> (63i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L435"
        return { _0 : _diff, _1 : _borrowOut };
    }
