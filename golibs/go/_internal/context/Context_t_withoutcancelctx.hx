package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:structInit @:using(go._internal.context.Context_t_withoutcancelctx_static_extension.T_withoutCancelCtx_static_extension) @:using(go._internal.context.Context_t_withoutcancelctx_static_extension.T_withoutCancelCtx_static_extension) class T_withoutCancelCtx {
    public var _c : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public function new(?_c:go._internal.context.Context_context.Context) {
        if (_c != null) this._c = _c;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_c", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false }])));
    public function __copy__() {
        return new T_withoutCancelCtx(_c);
    }
}
