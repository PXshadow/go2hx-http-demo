package go._internal.internal.reflectlite;
@:structInit @:using(go._internal.internal.reflectlite.Reflectlite_valueerror_static_extension.ValueError_static_extension) @:using(go._internal.internal.reflectlite.Reflectlite_valueerror_static_extension.ValueError_static_extension) class ValueError {
    public var method : go.GoString = "";
    public var kind : go._internal.internal.abi.Abi_kind.Kind = ((0 : go.GoUInt) : go._internal.internal.abi.Abi_kind.Kind);
    public function new(?method:go.GoString, ?kind:go._internal.internal.abi.Abi_kind.Kind) {
        if (method != null) this.method = method;
        if (kind != null) this.kind = kind;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "method", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "kind", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_kinddotkind.__type__godot_internaldotinternaldotabidotAbi_kinddotKind }, optional : false }])));
    public function __copy__() {
        return new ValueError(method, kind);
    }
}
