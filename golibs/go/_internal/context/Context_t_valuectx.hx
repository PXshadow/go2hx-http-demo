package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:structInit @:using(go._internal.context.Context_t_valuectx_static_extension.T_valueCtx_static_extension) @:using(go._internal.context.Context_t_valuectx_static_extension.T_valueCtx_static_extension) class T_valueCtx {
    @:embedded
    public var context : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _key : go.AnyInterface = (null : go.AnyInterface);
    public var _val : go.AnyInterface = (null : go.AnyInterface);
    public function new(?context:go._internal.context.Context_context.Context, ?_key:go.AnyInterface, ?_val:go.AnyInterface) {
        if (context != null) this.context = context;
        if (_key != null) this._key = _key;
        if (_val != null) this._val = _val;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "context", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false }, { name : "_key", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }, { name : "_val", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }])));
    public var deadline(get, never) : () -> { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_deadline():() -> { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:check31 (this.context ?? throw "null pointer dereference").deadline;
    public var done(get, never) : () -> go.Chan<{ }>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_done():() -> go.Chan<{ }> return @:check31 (this.context ?? throw "null pointer dereference").done;
    public var err(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_err():() -> go.Error return @:check31 (this.context ?? throw "null pointer dereference").err;
    public function __copy__() {
        return new T_valueCtx(context, _key, _val);
    }
}
