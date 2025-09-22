package go._internal.internal.godebugs;
@:structInit @:using(go._internal.internal.godebugs.Godebugs_info_static_extension.Info_static_extension) @:using(go._internal.internal.godebugs.Godebugs_info_static_extension.Info_static_extension) class Info {
    public var name : go.GoString = "";
    public var package_ : go.GoString = "";
    public var changed : go.GoInt = 0;
    public var old : go.GoString = "";
    public var opaque : Bool = false;
    public function new(?name:go.GoString, ?package_:go.GoString, ?changed:go.GoInt, ?old:go.GoString, ?opaque:Bool) {
        if (name != null) this.name = name;
        if (package_ != null) this.package_ = package_;
        if (changed != null) this.changed = changed;
        if (old != null) this.old = old;
        if (opaque != null) this.opaque = opaque;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "package_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "changed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "old", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "opaque", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new Info(name, package_, changed, old, opaque);
    }
}
