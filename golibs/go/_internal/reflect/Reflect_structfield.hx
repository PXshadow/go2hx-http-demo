package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_structfield_static_extension.StructField_static_extension) @:using(go._internal.reflect.Reflect_structfield_static_extension.StructField_static_extension) class StructField {
    public var name : go.GoString = "";
    public var pkgPath : go.GoString = "";
    public var type : go._internal.reflect.Reflect_type_.Type_ = (null : go._internal.reflect.Reflect_type_.Type_);
    public var tag : go._internal.reflect.Reflect_structtag.StructTag = (("" : go.GoString) : go._internal.reflect.Reflect_structtag.StructTag);
    public var offset : go.GoUIntptr = new go.GoUIntptr(0);
    public var index : go.Slice<go.GoInt> = (null : go.Slice<go.GoInt>);
    public var anonymous : Bool = false;
    public function new(?name:go.GoString, ?pkgPath:go.GoString, ?type:go._internal.reflect.Reflect_type_.Type_, ?tag:go._internal.reflect.Reflect_structtag.StructTag, ?offset:go.GoUIntptr, ?index:go.Slice<go.GoInt>, ?anonymous:Bool) {
        if (name != null) this.name = name;
        if (pkgPath != null) this.pkgPath = pkgPath;
        if (type != null) this.type = type;
        if (tag != null) this.tag = tag;
        if (offset != null) this.offset = offset;
        if (index != null) this.index = index;
        if (anonymous != null) this.anonymous = anonymous;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "pkgPath", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "type", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_type_dottype_.__type__godot_internaldotreflectdotReflect_type_dotType_ }, optional : false }, { name : "tag", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_structtagdotstructtag.__type__godot_internaldotreflectdotReflect_structtagdotStructTag }, optional : false }, { name : "offset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "index", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }, { name : "anonymous", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new StructField(name, pkgPath, type, tag, offset, index, anonymous);
    }
}
