package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _addMulVVW(_z:go.Slice<go.GoUInt>, _x:go.Slice<go.GoUInt>, _y:go.GoUInt):go.GoUInt {
        var _carry = (0 : go.GoUInt);
        _x[((_z.length) - (1 : go.GoInt) : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L674"
        if (_z != null) for (_i => _ in _z) {
            var __tmp__ = go._internal.math.bits.Bits_mul.mul(_x[(_i : go.GoInt)], _y), _hi:go.GoUInt = __tmp__._0, _lo:go.GoUInt = __tmp__._1;
            var __tmp__ = go._internal.math.bits.Bits_add.add(_lo, _z[(_i : go.GoInt)], (0u32 : go.GoUInt)), _lo:go.GoUInt = __tmp__._0, _c:go.GoUInt = __tmp__._1;
            {
                var __tmp__ = go._internal.math.bits.Bits_add.add(_hi, (0u32 : go.GoUInt), _c);
                _hi = @:tmpset0 __tmp__._0;
            };
            {
                var __tmp__ = go._internal.math.bits.Bits_add.add(_lo, _carry, (0u32 : go.GoUInt));
                _lo = @:tmpset0 __tmp__._0;
                _c = @:tmpset0 __tmp__._1;
            };
            {
                var __tmp__ = go._internal.math.bits.Bits_add.add(_hi, (0u32 : go.GoUInt), _c);
                _hi = @:tmpset0 __tmp__._0;
            };
            _carry = _hi;
            _z[(_i : go.GoInt)] = _lo;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L685"
        return _carry;
    }
