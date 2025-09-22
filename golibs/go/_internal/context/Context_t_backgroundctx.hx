package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:structInit @:using(go._internal.context.Context_t_backgroundctx_static_extension.T_backgroundCtx_static_extension) @:using(go._internal.context.Context_t_backgroundctx_static_extension.T_backgroundCtx_static_extension) class T_backgroundCtx {
    @:embedded
    public var _emptyCtx : go._internal.context.Context_t_emptyctx.T_emptyCtx = ({} : go._internal.context.Context_t_emptyctx.T_emptyCtx);
    public function new(?_emptyCtx:go._internal.context.Context_t_emptyctx.T_emptyCtx) {
        if (_emptyCtx != null) this._emptyCtx = _emptyCtx;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_emptyCtx", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_emptyctxdott_emptyctx.__type__godot_internaldotcontextdotContext_t_emptyctxdotT_emptyCtx }, optional : false }])));
    public var deadline(get, never) : () -> { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_deadline():() -> { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:check31 (this._emptyCtx ?? throw "null pointer dereference").deadline;
    public var done(get, never) : () -> go.Chan<{ }>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_done():() -> go.Chan<{ }> return @:check31 (this._emptyCtx ?? throw "null pointer dereference").done;
    public var err(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_err():() -> go.Error return @:check31 (this._emptyCtx ?? throw "null pointer dereference").err;
    public var value(get, never) : go.AnyInterface -> go.AnyInterface;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_value():go.AnyInterface -> go.AnyInterface return @:check31 (this._emptyCtx ?? throw "null pointer dereference").value;
    public function __copy__() {
        return new T_backgroundCtx(_emptyCtx);
    }
}
