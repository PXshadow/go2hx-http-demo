package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function searchFloat64s(_a:go.Slice<go.GoFloat64>, _x:go.GoFloat64):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L132"
        return go._internal.sort.Sort_search.search((_a.length), function(_i:go.GoInt):Bool {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L132"
            return (_a[(_i : go.GoInt)] >= _x : Bool);
        });
    }
