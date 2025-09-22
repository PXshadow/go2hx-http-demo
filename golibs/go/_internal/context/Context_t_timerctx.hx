package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:structInit @:using(go._internal.context.Context_t_timerctx_static_extension.T_timerCtx_static_extension) @:using(go._internal.context.Context_t_timerctx_static_extension.T_timerCtx_static_extension) class T_timerCtx {
    @:embedded
    public var _cancelCtx : go._internal.context.Context_t_cancelctx.T_cancelCtx = ({} : go._internal.context.Context_t_cancelctx.T_cancelCtx);
    public var _timer : go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
    public var _deadline : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public function new(?_cancelCtx:go._internal.context.Context_t_cancelctx.T_cancelCtx, ?_timer:go.Ref<go._internal.time.Time_timer.Timer>, ?_deadline:go._internal.time.Time_time.Time) {
        if (_cancelCtx != null) this._cancelCtx = _cancelCtx;
        if (_timer != null) this._timer = _timer;
        if (_deadline != null) this._deadline = _deadline;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_cancelCtx", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx }, optional : false }, { name : "_timer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timerdottimer.__type__godot_internaldottimedotTime_timerdotTimer }) }, optional : false }, { name : "_deadline", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }])));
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
        return new T_timerCtx(_cancelCtx, _timer, _deadline);
    }
}
