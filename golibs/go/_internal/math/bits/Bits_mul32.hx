package go._internal.math.bits;
function mul32(_x:go.GoUInt32, _y:go.GoUInt32):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } {
        var _hi = (0 : go.GoUInt32), _lo = (0 : go.GoUInt32);
        var _tmp = ((_x : go.GoUInt64) * (_y : go.GoUInt64) : go.GoUInt64);
        {
            final __tmp__0 = ((_tmp >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32);
            final __tmp__1 = (_tmp : go.GoUInt32);
            _hi = @:binopAssign __tmp__0;
            _lo = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L462"
        return { _0 : _hi, _1 : _lo };
    }
