package go._internal.math.bits;
function add(_x:go.GoUInt, _y:go.GoUInt, _carry:go.GoUInt):{ var _0 : go.GoUInt; var _1 : go.GoUInt; } {
        var _sum = (0 : go.GoUInt), _carryOut = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L361"
        if (true) {
            var __tmp__ = go._internal.math.bits.Bits_add32.add32((_x : go.GoUInt32), (_y : go.GoUInt32), (_carry : go.GoUInt32)), _s32:go.GoUInt32 = __tmp__._0, _c32:go.GoUInt32 = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L363"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.GoUInt; } = { _0 : (_s32 : go.GoUInt), _1 : (_c32 : go.GoUInt) };
                _sum = __tmp__._0;
                _carryOut = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.math.bits.Bits_add64.add64((_x : go.GoUInt64), (_y : go.GoUInt64), (_carry : go.GoUInt64)), _s64:go.GoUInt64 = __tmp__._0, _c64:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L366"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.GoUInt; } = { _0 : (_s64 : go.GoUInt), _1 : (_c64 : go.GoUInt) };
            _sum = __tmp__._0;
            _carryOut = __tmp__._1;
            __tmp__;
        };
    }
