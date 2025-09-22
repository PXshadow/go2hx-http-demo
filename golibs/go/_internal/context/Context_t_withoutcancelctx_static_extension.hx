package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_withoutCancelCtx_asInterface) class T_withoutCancelCtx_static_extension {
    @:keep
    @:tdfield
    static public function string( _c:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx):go.GoString {
        @:recv var _c:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx = _c?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L594"
        return (go._internal.context.Context__contextname._contextName(_c._c) + (".WithoutCancel" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function value( _c:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx, _key:go.AnyInterface):go.AnyInterface {
        @:recv var _c:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx = _c?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L590"
        return go._internal.context.Context__value._value(go.Go.asInterface(_c, _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_withoutcancelctxdott_withoutcancelctx.__type__godot_internaldotcontextdotContext_t_withoutcancelctxdotT_withoutCancelCtx), _key);
    }
    @:keep
    @:tdfield
    static public function err( _:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx):go.Error {
        @:recv var _:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L586"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function done( _:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx):go.Chan<go._internal.context.Context_t__struct_23.T__struct_23> {
        @:recv var _:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L582"
        return (null : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>);
    }
    @:keep
    @:tdfield
    static public function deadline( _:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } {
        @:recv var _:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx = _?.__copy__();
        var _deadline = ({} : go._internal.time.Time_time.Time), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L578"
        return { _0 : _deadline, _1 : _ok };
    }
}
