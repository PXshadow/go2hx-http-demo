package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function search(_n:go.GoInt, _f:go.GoInt -> Bool):go.GoInt {
        var __tv0 = (0 : go.GoInt), __tv1 = (_n : go.GoInt);
var _j = __tv1, _i = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L62"
        while ((_i < _j : Bool)) {
            var _h = ((((_i + _j : go.GoInt) : go.GoUInt) >> (1i64 : go.GoUInt64) : go.GoUInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L65"
            if (!_f(_h)) {
                _i = (_h + (1 : go.GoInt) : go.GoInt);
            } else {
                _j = _h;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L72"
        return _i;
    }
