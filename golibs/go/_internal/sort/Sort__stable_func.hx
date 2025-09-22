package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _stable_func(_data:go._internal.sort.Sort_t_lessswap.T_lessSwap, _n:go.GoInt):Void {
        var _blockSize = (20 : go.GoInt);
        var __tv0 = (0 : go.GoInt), __tv1 = (_blockSize : go.GoInt);
var _b = __tv1, _a = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L338"
        while ((_b <= _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L339"
            go._internal.sort.Sort__insertionsort_func._insertionSort_func(_data?.__copy__(), _a, _b);
            _a = _b;
            _b = (_b + (_blockSize) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L343"
        go._internal.sort.Sort__insertionsort_func._insertionSort_func(_data?.__copy__(), _a, _n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L345"
        while ((_blockSize < _n : Bool)) {
            {
                final __tmp__0 = (0 : go.GoInt);
                final __tmp__1 = ((2 : go.GoInt) * _blockSize : go.GoInt);
                _a = @:binopAssign __tmp__0;
                _b = @:binopAssign __tmp__1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L347"
            while ((_b <= _n : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L348"
                go._internal.sort.Sort__symmerge_func._symMerge_func(_data?.__copy__(), _a, (_a + _blockSize : go.GoInt), _b);
                _a = _b;
                _b = (_b + (((2 : go.GoInt) * _blockSize : go.GoInt)) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L352"
            {
                var _m = (_a + _blockSize : go.GoInt);
                if ((_m < _n : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L353"
                    go._internal.sort.Sort__symmerge_func._symMerge_func(_data?.__copy__(), _a, _m, _n);
                };
            };
            _blockSize = (_blockSize * ((2 : go.GoInt)) : go.GoInt);
        };
    }
