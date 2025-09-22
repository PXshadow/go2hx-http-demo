package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _divmod1e9(_x:go.GoUInt64):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L562"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L563"
            return { _0 : ((_x / (1000000000i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32), _1 : ((_x % (1000000000i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32) };
        };
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64((_x >> (1i64 : go.GoUInt64) : go.GoUInt64), (-8543223759426509416i64 : go.GoUInt64)), _hi:go.GoUInt64 = __tmp__._0, __0:go.GoUInt64 = __tmp__._1;
        var _q = (_hi >> (28i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L568"
        return { _0 : (_q : go.GoUInt32), _1 : ((_x - (_q * (1000000000i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) : go.GoUInt32) };
    }
