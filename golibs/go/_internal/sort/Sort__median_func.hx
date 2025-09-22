package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _median_func(_data:go._internal.sort.Sort_t_lessswap.T_lessSwap, _a:go.GoInt, _b:go.GoInt, _c:go.GoInt, _swaps:go.Pointer<go.GoInt>):go.GoInt {
        {
            var __tmp__ = go._internal.sort.Sort__order2_func._order2_func(_data?.__copy__(), _a, _b, _swaps);
            _a = @:tmpset0 __tmp__._0;
            _b = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.sort.Sort__order2_func._order2_func(_data?.__copy__(), _b, _c, _swaps);
            _b = @:tmpset0 __tmp__._0;
            _c = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.sort.Sort__order2_func._order2_func(_data?.__copy__(), _a, _b, _swaps);
            _a = @:tmpset0 __tmp__._0;
            _b = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L311"
        return _b;
    }
