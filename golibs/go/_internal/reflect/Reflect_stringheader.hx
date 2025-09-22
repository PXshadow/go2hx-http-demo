package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_stringheader_static_extension.StringHeader_static_extension) @:using(go._internal.reflect.Reflect_stringheader_static_extension.StringHeader_static_extension) class StringHeader {
    public var data : go.GoUIntptr = new go.GoUIntptr(0);
    public var len : go.GoInt = 0;
    public function new(?data:go.GoUIntptr, ?len:go.GoInt) {
        if (data != null) this.data = data;
        if (len != null) this.len = len;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "data", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "len", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new StringHeader(data, len);
    }
}
