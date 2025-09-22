package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _medianAdjacent(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _swaps:go.Pointer<go.GoInt>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L316"
        return go._internal.sort.Sort__median._median(_data, (_a - (1 : go.GoInt) : go.GoInt), _a, (_a + (1 : go.GoInt) : go.GoInt), _swaps);
    }
