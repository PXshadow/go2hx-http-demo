package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function sort(_data:go._internal.sort.Sort_interface.Interface):Void {
        var _n = (_data.len() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L47"
        if ((_n <= (1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L48"
            return;
        };
        var _limit = (go._internal.math.bits.Bits_len.len((_n : go.GoUInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L51"
        go._internal.sort.Sort__pdqsort._pdqsort(_data, (0 : go.GoInt), _n, _limit);
    }
