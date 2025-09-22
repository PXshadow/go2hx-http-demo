package go._internal.syscall.js;
@:structInit @:using(go._internal.syscall.js.Js_valueerror_static_extension.ValueError_static_extension) @:using(go._internal.syscall.js.Js_valueerror_static_extension.ValueError_static_extension) class ValueError {
    public var method : go.GoString = "";
    public var type : go._internal.syscall.js.Js_type_.Type_ = ((0 : go.GoInt) : go._internal.syscall.js.Js_type_.Type_);
    public function new(?method:go.GoString, ?type:go._internal.syscall.js.Js_type_.Type_) {
        if (method != null) this.method = method;
        if (type != null) this.type = type;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "method", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "type", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_type_dottype_.__type__godot_internaldotsyscalldotjsdotJs_type_dotType_ }, optional : false }])));
    public function __copy__() {
        return new ValueError(method, type);
    }
}
