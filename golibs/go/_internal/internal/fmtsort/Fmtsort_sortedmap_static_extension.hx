package go._internal.internal.fmtsort;
import go._internal.sort.Sort;
import go._internal.reflect.Reflect;
@:keep @:allow(go._internal.internal.fmtsort.Fmtsort.SortedMap_asInterface) class SortedMap_static_extension {
    @:keep
    @:tdfield
    static public function swap( _o:go.Ref<go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap>, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _o:go.Ref<go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap> = _o;
        {
            final __tmp__0 = (@:checkr _o ?? throw "null pointer dereference").key[(_j : go.GoInt)];
            final __tmp__1 = (@:checkr _o ?? throw "null pointer dereference").key[(_i : go.GoInt)];
            final __tmp__2 = (@:checkr _o ?? throw "null pointer dereference").key;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = (@:checkr _o ?? throw "null pointer dereference").key;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
        {
            final __tmp__0 = (@:checkr _o ?? throw "null pointer dereference").value[(_j : go.GoInt)];
            final __tmp__1 = (@:checkr _o ?? throw "null pointer dereference").value[(_i : go.GoInt)];
            final __tmp__2 = (@:checkr _o ?? throw "null pointer dereference").value;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = (@:checkr _o ?? throw "null pointer dereference").value;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function less( _o:go.Ref<go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap>, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _o:go.Ref<go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L27"
        return (go._internal.internal.fmtsort.Fmtsort__compare._compare((@:checkr _o ?? throw "null pointer dereference").key[(_i : go.GoInt)], (@:checkr _o ?? throw "null pointer dereference").key[(_j : go.GoInt)]) < (0 : go.GoInt) : Bool);
    }
    @:keep
    @:tdfield
    static public function len( _o:go.Ref<go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap>):go.GoInt {
        @:recv var _o:go.Ref<go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L26"
        return ((@:checkr _o ?? throw "null pointer dereference").key.length);
    }
}
