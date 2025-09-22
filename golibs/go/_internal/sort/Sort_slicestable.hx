package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function sliceStable(_x:go.AnyInterface, _less:(go.GoInt, go.GoInt) -> Bool):Void {
        var _rv = (go._internal.internal.reflectlite.Reflectlite_valueof.valueOf(_x)?.__copy__() : go._internal.internal.reflectlite.Reflectlite_value.Value);
        var _swap = (go._internal.internal.reflectlite.Reflectlite_swapper.swapper(_x) : (go.GoInt, go.GoInt) -> Void);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/slice.go#L38"
        go._internal.sort.Sort__stable_func._stable_func((new go._internal.sort.Sort_t_lessswap.T_lessSwap(_less, _swap) : go._internal.sort.Sort_t_lessswap.T_lessSwap), _rv.len());
    }
