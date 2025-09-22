package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:structInit @:using(go._internal.context.Context_t_cancelctx_static_extension.T_cancelCtx_static_extension) @:using(go._internal.context.Context_t_cancelctx_static_extension.T_cancelCtx_static_extension) class T_cancelCtx {
    @:embedded
    public var context : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _done : go._internal.sync.atomic_.Atomic__value.Value = ({} : go._internal.sync.atomic_.Atomic__value.Value);
    public var _children : go.GoMap<go._internal.context.Context_t_canceler.T_canceler, { }> = (null : go.GoMap<go._internal.context.Context_t_canceler.T_canceler, { }>);
    public var _err : go.Error = (null : go.Error);
    public var _cause : go.Error = (null : go.Error);
    public function new(?context:go._internal.context.Context_context.Context, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_done:go._internal.sync.atomic_.Atomic__value.Value, ?_children:go.GoMap<go._internal.context.Context_t_canceler.T_canceler, { }>, ?_err:go.Error, ?_cause:go.Error) {
        if (context != null) this.context = context;
        if (_mu != null) this._mu = _mu;
        if (_done != null) this._done = _done;
        if (_children != null) this._children = _children;
        if (_err != null) this._err = _err;
        if (_cause != null) this._cause = _cause;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "context", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_done", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__valuedotvalue.__type__godot_internaldotsyncdotatomic_dotAtomic__valuedotValue }, optional : false }, { name : "_children", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelerdott_canceler.__type__godot_internaldotcontextdotContext_t_cancelerdotT_canceler }, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_cause", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public var deadline(get, never) : () -> { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_deadline():() -> { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:check31 (this.context ?? throw "null pointer dereference").deadline;
    public function __copy__() {
        return new T_cancelCtx(context, _mu, _done, _children, _err, _cause);
    }
}
