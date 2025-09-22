package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function searchStrings(_a:go.Slice<go.GoString>, _x:go.GoString):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L140"
        return go._internal.sort.Sort_search.search((_a.length), function(_i:go.GoInt):Bool {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L140"
            return (_a[(_i : go.GoInt)] >= _x : Bool);
        });
    }
