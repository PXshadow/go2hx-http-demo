package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:structInit @:using(go._internal.context.Context_t_afterfuncctx_static_extension.T_afterFuncCtx_static_extension) @:using(go._internal.context.Context_t_afterfuncctx_static_extension.T_afterFuncCtx_static_extension) class T_afterFuncCtx {
    @:embedded
    public var _cancelCtx : go._internal.context.Context_t_cancelctx.T_cancelCtx = ({} : go._internal.context.Context_t_cancelctx.T_cancelCtx);
    public var _once : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _f : () -> Void = null;
    public function new(?_cancelCtx:go._internal.context.Context_t_cancelctx.T_cancelCtx, ?_once:go._internal.sync.Sync_once.Once, ?_f:() -> Void) {
        if (_cancelCtx != null) this._cancelCtx = _cancelCtx;
        if (_once != null) this._once = _once;
        if (_f != null) this._f = _f;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_cancelCtx", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx }, optional : false }, { name : "_once", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }, { name : "_f", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public var deadline(get, never) : () -> { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_deadline():() -> { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:check31 (this._cancelCtx ?? throw "null pointer dereference").deadline;
    public var done(get, never) : () -> go.Chan<{ }>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_done():() -> go.Chan<{ }> return @:check32 this._cancelCtx.done;
    public var err(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_err():() -> go.Error return @:check32 this._cancelCtx.err;
    public var string(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_string():() -> go.GoString return @:check32 this._cancelCtx.string;
    public var value(get, never) : go.AnyInterface -> go.AnyInterface;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_value():go.AnyInterface -> go.AnyInterface return @:check32 this._cancelCtx.value;
    public var _propagateCancel(get, never) : (go._internal.context.Context_context.Context, go._internal.context.Context_t_canceler.T_canceler) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__propagateCancel():(go._internal.context.Context_context.Context, go._internal.context.Context_t_canceler.T_canceler) -> Void return @:check32 this._cancelCtx._propagateCancel;
    public function __copy__() {
        return new T_afterFuncCtx(_cancelCtx, _once, _f);
    }
}
