package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function sliceIsSorted(_x:go.AnyInterface, _less:(go.GoInt, go.GoInt) -> Bool):Bool {
        var _rv = (go._internal.internal.reflectlite.Reflectlite_valueof.valueOf(_x)?.__copy__() : go._internal.internal.reflectlite.Reflectlite_value.Value);
        var _n = (_rv.len() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/slice.go#L46"
        {
            var _i = (_n - (1 : go.GoInt) : go.GoInt);
            while ((_i > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/slice.go#L47"
                if (_less(_i, (_i - (1 : go.GoInt) : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/sort/slice.go#L48"
                    return false;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/slice.go#L51"
        return true;
    }
