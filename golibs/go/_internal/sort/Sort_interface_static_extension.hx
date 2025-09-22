package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
@:keep class Interface_static_extension {
    @:interfacetypeffun
    static public function swap(t:go._internal.sort.Sort_interface.Interface, _i:go.GoInt, _j:go.GoInt):Void t.swap(_i, _j);
    @:interfacetypeffun
    static public function less(t:go._internal.sort.Sort_interface.Interface, _i:go.GoInt, _j:go.GoInt):Bool return t.less(_i, _j);
    @:interfacetypeffun
    static public function len(t:go._internal.sort.Sort_interface.Interface):go.GoInt return t.len();
}
