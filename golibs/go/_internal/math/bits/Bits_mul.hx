package go._internal.math.bits;
function mul(_x:go.GoUInt, _y:go.GoUInt):{ var _0 : go.GoUInt; var _1 : go.GoUInt; } {
        var _hi = (0 : go.GoUInt), _lo = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L446"
        if (true) {
            var __tmp__ = go._internal.math.bits.Bits_mul32.mul32((_x : go.GoUInt32), (_y : go.GoUInt32)), _h:go.GoUInt32 = __tmp__._0, _l:go.GoUInt32 = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L448"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.GoUInt; } = { _0 : (_h : go.GoUInt), _1 : (_l : go.GoUInt) };
                _hi = __tmp__._0;
                _lo = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64((_x : go.GoUInt64), (_y : go.GoUInt64)), _h:go.GoUInt64 = __tmp__._0, _l:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L451"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.GoUInt; } = { _0 : (_h : go.GoUInt), _1 : (_l : go.GoUInt) };
            _hi = __tmp__._0;
            _lo = __tmp__._1;
            __tmp__;
        };
    }
