package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _order2(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _b:go.GoInt, _swaps:go.Pointer<go.GoInt>):{ var _0 : go.GoInt; var _1 : go.GoInt; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L299"
        if (_data.less(_b, _a)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L300"
            _swaps.value++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L301"
            return { _0 : _b, _1 : _a };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L303"
        return { _0 : _a, _1 : _b };
    }
