package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _rotate(_data:go._internal.sort.Sort_interface.Interface, _a:go.GoInt, _m:go.GoInt, _b:go.GoInt):Void {
        var _i = (_m - _a : go.GoInt);
        var _j = (_b - _m : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L468"
        while (_i != (_j)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L469"
            if ((_i > _j : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L470"
                go._internal.sort.Sort__swaprange._swapRange(_data, (_m - _i : go.GoInt), _m, _j);
                _i = (_i - (_j) : go.GoInt);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L473"
                go._internal.sort.Sort__swaprange._swapRange(_data, (_m - _i : go.GoInt), ((_m + _j : go.GoInt) - _i : go.GoInt), _i);
                _j = (_j - (_i) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortinterface.go#L478"
        go._internal.sort.Sort__swaprange._swapRange(_data, (_m - _i : go.GoInt), _m, _i);
    }
