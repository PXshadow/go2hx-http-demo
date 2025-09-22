package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_sliceheader_static_extension.SliceHeader_static_extension) @:using(go._internal.reflect.Reflect_sliceheader_static_extension.SliceHeader_static_extension) class SliceHeader {
    public var data : go.GoUIntptr = new go.GoUIntptr(0);
    public var len : go.GoInt = 0;
    public var cap : go.GoInt = 0;
    public function new(?data:go.GoUIntptr, ?len:go.GoInt, ?cap:go.GoInt) {
        if (data != null) this.data = data;
        if (len != null) this.len = len;
        if (cap != null) this.cap = cap;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "data", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "len", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "cap", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new SliceHeader(data, len, cap);
    }
}
