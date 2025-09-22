package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function isSorted(_data:go._internal.sort.Sort_interface.Interface):Bool {
        var _n = (_data.len() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L107"
        {
            var _i = (_n - (1 : go.GoInt) : go.GoInt);
            while ((_i > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L108"
                if (_data.less(_i, (_i - (1 : go.GoInt) : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L109"
                    return false;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L112"
        return true;
    }
