package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function stringsAreSorted(_x:go.Slice<go.GoString>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L192"
        return go._internal.sort.Sort_issorted.isSorted(go.Go.asInterface((_x : go._internal.sort.Sort_stringslice.StringSlice), _internal.gotype.Gotype___type__godot_internaldotsortdotsort_stringslicedotstringslice.__type__godot_internaldotsortdotSort_stringslicedotStringSlice));
    }
