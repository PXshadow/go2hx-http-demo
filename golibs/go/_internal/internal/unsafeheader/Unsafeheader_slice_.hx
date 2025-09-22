package go._internal.internal.unsafeheader;
@:structInit @:using(go._internal.internal.unsafeheader.Unsafeheader_slice__static_extension.Slice__static_extension) @:using(go._internal.internal.unsafeheader.Unsafeheader_slice__static_extension.Slice__static_extension) class Slice_ {
    public var data : go._internal.unsafe.Unsafe.UnsafePointer = @:default_value_kind null;
    public var len : go.GoInt = 0;
    public var cap : go.GoInt = 0;
    public function new(?data:go._internal.unsafe.Unsafe.UnsafePointer, ?len:go.GoInt, ?cap:go.GoInt) {
        if (data != null) this.data = data;
        if (len != null) this.len = len;
        if (cap != null) this.cap = cap;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "data", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, optional : false }, { name : "len", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "cap", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new Slice_(data, len, cap);
    }
}
