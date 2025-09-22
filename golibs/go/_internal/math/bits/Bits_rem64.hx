package go._internal.math.bits;
function rem64(_hi:go.GoUInt64, _lo:go.GoUInt64, _y:go.GoUInt64):go.GoUInt64 {
        var __tmp__ = go._internal.math.bits.Bits_div64.div64((_hi % _y : go.GoUInt64), _lo, _y), __0:go.GoUInt64 = __tmp__._0, _rem:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L598"
        return _rem;
    }
