package go._internal.internal.fmtsort;
import go._internal.sort.Sort;
import go._internal.reflect.Reflect;
@:structInit @:using(go._internal.internal.fmtsort.Fmtsort_sortedmap_static_extension.SortedMap_static_extension) @:using(go._internal.internal.fmtsort.Fmtsort_sortedmap_static_extension.SortedMap_static_extension) class SortedMap {
    public var key : go.Slice<go._internal.reflect.Reflect_value.Value> = (null : go.Slice<go._internal.reflect.Reflect_value.Value>);
    public var value : go.Slice<go._internal.reflect.Reflect_value.Value> = (null : go.Slice<go._internal.reflect.Reflect_value.Value>);
    public function new(?key:go.Slice<go._internal.reflect.Reflect_value.Value>, ?value:go.Slice<go._internal.reflect.Reflect_value.Value>) {
        if (key != null) this.key = key;
        if (value != null) this.value = value;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "key", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_valuedotvalue.__type__godot_internaldotreflectdotReflect_valuedotValue }) }, optional : false }, { name : "value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_valuedotvalue.__type__godot_internaldotreflectdotReflect_valuedotValue }) }, optional : false }])));
    public function __copy__() {
        return new SortedMap(key, value);
    }
}
