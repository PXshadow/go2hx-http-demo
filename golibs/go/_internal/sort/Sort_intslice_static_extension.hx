package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.sort.Sort.IntSlice_asInterface) class IntSlice_static_extension {
    @:keep
    @:tdfield
    static public function sort( _x:go._internal.sort.Sort_intslice.IntSlice):Void {
        @:recv var _x:go._internal.sort.Sort_intslice.IntSlice = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L125"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(_x, _internal.gotype.Gotype___type__godot_internaldotsortdotsort_intslicedotintslice.__type__godot_internaldotsortdotSort_intslicedotIntSlice));
    }
    @:keep
    @:tdfield
    static public function swap( _x:go._internal.sort.Sort_intslice.IntSlice, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _x:go._internal.sort.Sort_intslice.IntSlice = _x;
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
    static public function less( _x:go._internal.sort.Sort_intslice.IntSlice, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _x:go._internal.sort.Sort_intslice.IntSlice = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L121"
        return (_x[(_i : go.GoInt)] < _x[(_j : go.GoInt)] : Bool);
    }
    @:keep
    @:tdfield
    static public function len( _x:go._internal.sort.Sort_intslice.IntSlice):go.GoInt {
        @:recv var _x:go._internal.sort.Sort_intslice.IntSlice = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L120"
        return (_x.length);
    }
    @:keep
    @:tdfield
    static public function search( _p:go._internal.sort.Sort_intslice.IntSlice, _x:go.GoInt):go.GoInt {
        @:recv var _p:go._internal.sort.Sort_intslice.IntSlice = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L144"
        return go._internal.sort.Sort_searchints.searchInts(_p, _x);
    }
}
