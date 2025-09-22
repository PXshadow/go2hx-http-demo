package go._internal.syscall.js;
@:structInit @:using(go._internal.syscall.js.Js_func_static_extension.Func_static_extension) @:using(go._internal.syscall.js.Js_func_static_extension.Func_static_extension) class Func {
    @:embedded
    public var value : go._internal.syscall.js.Js_value.Value = ({} : go._internal.syscall.js.Js_value.Value);
    public var _id : go.GoUInt32 = 0;
    public function new(?value:go._internal.syscall.js.Js_value.Value, ?_id:go.GoUInt32) {
        if (value != null) this.value = value;
        if (_id != null) this._id = _id;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "value", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue }, optional : false }, { name : "_id", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public var bool_(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_bool_():() -> Bool return @:check31 (this.value ?? throw "null pointer dereference").bool_;
    public var call(get, never) : (go.GoString, haxe.Rest<go.AnyInterface>) -> go._internal.syscall.js.Js_value.Value;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_call():(go.GoString, haxe.Rest<go.AnyInterface>) -> go._internal.syscall.js.Js_value.Value return @:check31 (this.value ?? throw "null pointer dereference").call;
    public var delete(get, never) : go.GoString -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_delete():go.GoString -> Void return @:check31 (this.value ?? throw "null pointer dereference").delete;
    public var equal(get, never) : go._internal.syscall.js.Js_value.Value -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_equal():go._internal.syscall.js.Js_value.Value -> Bool return @:check31 (this.value ?? throw "null pointer dereference").equal;
    public var float_(get, never) : () -> go.GoFloat64;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_float_():() -> go.GoFloat64 return @:check31 (this.value ?? throw "null pointer dereference").float_;
    public var get(get, never) : go.GoString -> go._internal.syscall.js.Js_value.Value;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_get():go.GoString -> go._internal.syscall.js.Js_value.Value return @:check31 (this.value ?? throw "null pointer dereference").get;
    public var index(get, never) : go.GoInt -> go._internal.syscall.js.Js_value.Value;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_index():go.GoInt -> go._internal.syscall.js.Js_value.Value return @:check31 (this.value ?? throw "null pointer dereference").index;
    public var instanceOf(get, never) : go._internal.syscall.js.Js_value.Value -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_instanceOf():go._internal.syscall.js.Js_value.Value -> Bool return @:check31 (this.value ?? throw "null pointer dereference").instanceOf;
    public var int_(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_int_():() -> go.GoInt return @:check31 (this.value ?? throw "null pointer dereference").int_;
    public var invoke(get, never) : haxe.Rest<go.AnyInterface> -> go._internal.syscall.js.Js_value.Value;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_invoke():haxe.Rest<go.AnyInterface> -> go._internal.syscall.js.Js_value.Value return @:check31 (this.value ?? throw "null pointer dereference").invoke;
    public var isNaN(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isNaN():() -> Bool return @:check31 (this.value ?? throw "null pointer dereference").isNaN;
    public var isNull(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isNull():() -> Bool return @:check31 (this.value ?? throw "null pointer dereference").isNull;
    public var isUndefined(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isUndefined():() -> Bool return @:check31 (this.value ?? throw "null pointer dereference").isUndefined;
    public var length_(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_length_():() -> go.GoInt return @:check31 (this.value ?? throw "null pointer dereference").length_;
    public var new_(get, never) : haxe.Rest<go.AnyInterface> -> go._internal.syscall.js.Js_value.Value;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_new_():haxe.Rest<go.AnyInterface> -> go._internal.syscall.js.Js_value.Value return @:check31 (this.value ?? throw "null pointer dereference").new_;
    public var set(get, never) : (go.GoString, go.AnyInterface) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_set():(go.GoString, go.AnyInterface) -> Void return @:check31 (this.value ?? throw "null pointer dereference").set;
    public var setIndex(get, never) : (go.GoInt, go.AnyInterface) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setIndex():(go.GoInt, go.AnyInterface) -> Void return @:check31 (this.value ?? throw "null pointer dereference").setIndex;
    public var string(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_string():() -> go.GoString return @:check31 (this.value ?? throw "null pointer dereference").string;
    public var truthy(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_truthy():() -> Bool return @:check31 (this.value ?? throw "null pointer dereference").truthy;
    public var type(get, never) : () -> go._internal.syscall.js.Js_type_.Type_;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_type():() -> go._internal.syscall.js.Js_type_.Type_ return @:check31 (this.value ?? throw "null pointer dereference").type;
    public var _float(get, never) : go.GoString -> go.GoFloat64;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__float():go.GoString -> go.GoFloat64 return @:check31 (this.value ?? throw "null pointer dereference")._float;
    public var _isNumber(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__isNumber():() -> Bool return @:check31 (this.value ?? throw "null pointer dereference")._isNumber;
    public function __copy__() {
        return new Func(value, _id);
    }
}
