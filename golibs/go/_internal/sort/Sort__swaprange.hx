package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _swapRange(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _b:go.GoInt, _n:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L330"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L331"
                _data.swap((_a + _i : go.GoInt), (_b + _i : go.GoInt));
                _i++;
            };
        };
    }
