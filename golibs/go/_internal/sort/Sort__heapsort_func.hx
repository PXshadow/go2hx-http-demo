package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _heapSort_func(_data:go._internal.sort.Sort_t_lessswap.T_lessSwap, _a:go.GoInt, _b:go.GoInt):Void {
        var _first = (_a : go.GoInt);
        var _lo = (0 : go.GoInt);
        var _hi = (_b - _a : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L44"
        {
            var _i = (((_hi - (1 : go.GoInt) : go.GoInt)) / (2 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L45"
                go._internal.sort.Sort__siftdown_func._siftDown_func(_data.__copy__(), _i, _hi, _first);
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L49"
        {
            var _i = (_hi - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L50"
                _data.swap(_first, (_first + _i : go.GoInt));
//"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L51"
                go._internal.sort.Sort__siftdown_func._siftDown_func(_data.__copy__(), _lo, _i, _first);
                _i--;
            };
        };
    }
