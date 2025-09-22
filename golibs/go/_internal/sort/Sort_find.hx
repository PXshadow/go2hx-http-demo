package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function find(_n:go.GoInt, _cmp:go.GoInt -> go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; } {
        var _i = (0 : go.GoInt), _found = false;
        var __tv0 = (0 : go.GoInt), __tv1 = (_n : go.GoInt);
var _j = __tv1, _i = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L104"
        while ((_i < _j : Bool)) {
            var _h = ((((_i + _j : go.GoInt) : go.GoUInt) >> (1i64 : go.GoUInt64) : go.GoUInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L107"
            if ((_cmp(_h) > (0 : go.GoInt) : Bool)) {
                _i = (_h + (1 : go.GoInt) : go.GoInt);
            } else {
                _j = _h;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L114"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _i, _1 : ((_i < _n : Bool) && (_cmp(_i) == (0 : go.GoInt)) : Bool) };
            _i = __tmp__._0;
            _found = __tmp__._1;
            __tmp__;
        };
    }
