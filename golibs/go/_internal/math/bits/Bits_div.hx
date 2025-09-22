package go._internal.math.bits;
function div(_hi:go.GoUInt, _lo:go.GoUInt, _y:go.GoUInt):{ var _0 : go.GoUInt; var _1 : go.GoUInt; } {
        var _quo = (0 : go.GoUInt), _rem = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L493"
        if (true) {
            var __tmp__ = go._internal.math.bits.Bits_div32.div32((_hi : go.GoUInt32), (_lo : go.GoUInt32), (_y : go.GoUInt32)), _q:go.GoUInt32 = __tmp__._0, _r:go.GoUInt32 = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L495"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.GoUInt; } = { _0 : (_q : go.GoUInt), _1 : (_r : go.GoUInt) };
                _quo = __tmp__._0;
                _rem = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.math.bits.Bits_div64.div64((_hi : go.GoUInt64), (_lo : go.GoUInt64), (_y : go.GoUInt64)), _q:go.GoUInt64 = __tmp__._0, _r:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L498"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.GoUInt; } = { _0 : (_q : go.GoUInt), _1 : (_r : go.GoUInt) };
            _quo = __tmp__._0;
            _rem = __tmp__._1;
            __tmp__;
        };
    }
