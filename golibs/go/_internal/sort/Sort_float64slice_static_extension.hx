package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.sort.Sort.Float64Slice_asInterface) class Float64Slice_static_extension {
    @:keep
    @:tdfield
    static public function sort( _x:go._internal.sort.Sort_float64slice.Float64Slice):Void {
        @:recv var _x:go._internal.sort.Sort_float64slice.Float64Slice = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L148"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(_x, _internal.gotype.Gotype___type__godot_internaldotsortdotsort_float64slicedotfloat64slice.__type__godot_internaldotsortdotSort_float64slicedotFloat64Slice));
    }
    @:keep
    @:tdfield
    static public function swap( _x:go._internal.sort.Sort_float64slice.Float64Slice, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _x:go._internal.sort.Sort_float64slice.Float64Slice = _x;
        {
            final __tmp__0 = _x[(_j : go.GoInt)];
            final __tmp__1 = _x[(_i : go.GoInt)];
            final __tmp__2 = _x;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = _x;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function less( _x:go._internal.sort.Sort_float64slice.Float64Slice, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _x:go._internal.sort.Sort_float64slice.Float64Slice = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L139"
        return ((_x[(_i : go.GoInt)] < _x[(_j : go.GoInt)] : Bool) || ((go._internal.sort.Sort__isnan._isNaN(_x[(_i : go.GoInt)]) && !go._internal.sort.Sort__isnan._isNaN(_x[(_j : go.GoInt)]) : Bool)) : Bool);
    }
    @:keep
    @:tdfield
    static public function len( _x:go._internal.sort.Sort_float64slice.Float64Slice):go.GoInt {
        @:recv var _x:go._internal.sort.Sort_float64slice.Float64Slice = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L131"
        return (_x.length);
    }
    @:keep
    @:tdfield
    static public function search( _p:go._internal.sort.Sort_float64slice.Float64Slice, _x:go.GoFloat64):go.GoInt {
        @:recv var _p:go._internal.sort.Sort_float64slice.Float64Slice = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L147"
        return go._internal.sort.Sort_searchfloat64s.searchFloat64s(_p, _x);
    }
}
