package go._internal.math;
import go._internal.math.bits.Bits;
function _split(_b:go.GoUInt64):{ var _0 : go.GoUInt32; var _1 : go.GoInt32; var _2 : go.GoUInt64; } {
        var _sign = (0 : go.GoUInt32), _exp = (0 : go.GoInt32), _mantissa = (0 : go.GoUInt64);
        _sign = ((_b >> (63i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32);
        _exp = (((_b >> (52i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt32) & (2047 : go.GoInt32) : go.GoInt32);
        _mantissa = (_b & (4503599627370495i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L81"
        if (_exp == ((0 : go.GoInt32))) {
            var _shift = ((go._internal.math.bits.Bits_leadingzeros64.leadingZeros64(_mantissa) - (11 : go.GoInt) : go.GoInt) : go.GoUInt);
            _mantissa = (_mantissa << (_shift) : go.GoUInt64);
            _exp = ((1 : go.GoInt32) - (_shift : go.GoInt32) : go.GoInt32);
        } else {
            _mantissa = (_mantissa | ((4503599627370496i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L90"
        return { _0 : _sign, _1 : _exp, _2 : _mantissa };
    }
