package go._internal.math.bits;
function sub(_x:go.GoUInt, _y:go.GoUInt, _borrow:go.GoUInt):{ var _0 : go.GoUInt; var _1 : go.GoUInt; } {
        var _diff = (0 : go.GoUInt), _borrowOut = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L403"
        if (true) {
            var __tmp__ = go._internal.math.bits.Bits_sub32.sub32((_x : go.GoUInt32), (_y : go.GoUInt32), (_borrow : go.GoUInt32)), _d32:go.GoUInt32 = __tmp__._0, _b32:go.GoUInt32 = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L405"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.GoUInt; } = { _0 : (_d32 : go.GoUInt), _1 : (_b32 : go.GoUInt) };
                _diff = __tmp__._0;
                _borrowOut = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.math.bits.Bits_sub64.sub64((_x : go.GoUInt64), (_y : go.GoUInt64), (_borrow : go.GoUInt64)), _d64:go.GoUInt64 = __tmp__._0, _b64:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L408"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.GoUInt; } = { _0 : (_d64 : go.GoUInt), _1 : (_b64 : go.GoUInt) };
            _diff = __tmp__._0;
            _borrowOut = __tmp__._1;
            __tmp__;
        };
    }
