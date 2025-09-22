package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _medianAdjacent_func(_data:go._internal.sort.Sort_t_lessswap.T_lessSwap, _a:go.GoInt, _swaps:go.Pointer<go.GoInt>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L316"
        return go._internal.sort.Sort__median_func._median_func(_data?.__copy__(), (_a - (1 : go.GoInt) : go.GoInt), _a, (_a + (1 : go.GoInt) : go.GoInt), _swaps);
    }
