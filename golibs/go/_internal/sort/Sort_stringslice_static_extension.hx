package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.sort.Sort.StringSlice_asInterface) class StringSlice_static_extension {
    @:keep
    @:tdfield
    static public function sort( _x:go._internal.sort.Sort_stringslice.StringSlice):Void {
        @:recv var _x:go._internal.sort.Sort_stringslice.StringSlice = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L158"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(_x, _internal.gotype.Gotype___type__godot_internaldotsortdotsort_stringslicedotstringslice.__type__godot_internaldotsortdotSort_stringslicedotStringSlice));
    }
    @:keep
    @:tdfield
    static public function swap( _x:go._internal.sort.Sort_stringslice.StringSlice, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _x:go._internal.sort.Sort_stringslice.StringSlice = _x;
        {
            final __tmp__0 = _x[(_j : go.GoInt)]?.__copy__();
            final __tmp__1 = _x[(_i : go.GoInt)]?.__copy__();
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
    static public function less( _x:go._internal.sort.Sort_stringslice.StringSlice, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _x:go._internal.sort.Sort_stringslice.StringSlice = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L154"
        return (_x[(_i : go.GoInt)] < _x[(_j : go.GoInt)] : Bool);
    }
    @:keep
    @:tdfield
    static public function len( _x:go._internal.sort.Sort_stringslice.StringSlice):go.GoInt {
        @:recv var _x:go._internal.sort.Sort_stringslice.StringSlice = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L153"
        return (_x.length);
    }
    @:keep
    @:tdfield
    static public function search( _p:go._internal.sort.Sort_stringslice.StringSlice, _x:go.GoString):go.GoInt {
        @:recv var _p:go._internal.sort.Sort_stringslice.StringSlice = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/search.go#L150"
        return go._internal.sort.Sort_searchstrings.searchStrings(_p, _x?.__copy__());
    }
}
