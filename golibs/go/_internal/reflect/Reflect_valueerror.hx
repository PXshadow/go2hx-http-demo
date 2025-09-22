package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_valueerror_static_extension.ValueError_static_extension) @:using(go._internal.reflect.Reflect_valueerror_static_extension.ValueError_static_extension) class ValueError {
    public var method : go.GoString = "";
    public var kind : go._internal.reflect.Reflect_kind.Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
    @:splitdeps
    dynamic public function toString():String {
        return "" + method;
    }
    public function new(?method:go.GoString, ?kind:go._internal.reflect.Reflect_kind.Kind, ?toString) {
        if (method != null) this.method = method;
        if (kind != null) this.kind = kind;
        if (toString != null) this.toString = toString;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "method", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "kind", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_kinddotkind.__type__godot_internaldotreflectdotReflect_kinddotKind }, optional : false }])));
    public function __copy__() {
        return new ValueError(method, kind);
    }
}
