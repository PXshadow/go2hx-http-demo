package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_method_static_extension.Method_static_extension) @:using(go._internal.reflect.Reflect_method_static_extension.Method_static_extension) class Method {
    public var name : go.GoString = "";
    public var pkgPath : go.GoString = "";
    public var type : go._internal.reflect.Reflect_type_.Type_ = (null : go._internal.reflect.Reflect_type_.Type_);
    public var func : go._internal.reflect.Reflect_value.Value = ({} : go._internal.reflect.Reflect_value.Value);
    public var index : go.GoInt = 0;
    public function new(?name:go.GoString, ?pkgPath:go.GoString, ?type:go._internal.reflect.Reflect_type_.Type_, ?func:go._internal.reflect.Reflect_value.Value, ?index:go.GoInt) {
        if (name != null) this.name = name;
        if (pkgPath != null) this.pkgPath = pkgPath;
        if (type != null) this.type = type;
        if (func != null) this.func = func;
        if (index != null) this.index = index;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "pkgPath", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "type", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_type_dottype_.__type__godot_internaldotreflectdotReflect_type_dotType_ }, optional : false }, { name : "func", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_valuedotvalue.__type__godot_internaldotreflectdotReflect_valuedotValue }, optional : false }, { name : "index", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new Method(name, pkgPath, type, func, index);
    }
}
