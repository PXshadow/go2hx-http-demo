package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function float64sAreSorted(_x:go.Slice<go.GoFloat64>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L187"
        return go._internal.sort.Sort_issorted.isSorted(go.Go.asInterface((_x : go._internal.sort.Sort_float64slice.Float64Slice), _internal.gotype.Gotype___type__godot_internaldotsortdotsort_float64slicedotfloat64slice.__type__godot_internaldotsortdotSort_float64slicedotFloat64Slice));
    }
