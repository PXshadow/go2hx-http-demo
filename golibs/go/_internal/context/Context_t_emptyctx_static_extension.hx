package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_emptyCtx_asInterface) class T_emptyCtx_static_extension {
    @:keep
    @:tdfield
    static public function value( _:go._internal.context.Context_t_emptyctx.T_emptyCtx, _key:go.AnyInterface):go.AnyInterface {
        @:recv var _:go._internal.context.Context_t_emptyctx.T_emptyCtx = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L192"
        return (null : go.AnyInterface);
    }
    @:keep
    @:tdfield
    static public function err( _:go._internal.context.Context_t_emptyctx.T_emptyCtx):go.Error {
        @:recv var _:go._internal.context.Context_t_emptyctx.T_emptyCtx = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L188"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function done( _:go._internal.context.Context_t_emptyctx.T_emptyCtx):go.Chan<go._internal.context.Context_t__struct_23.T__struct_23> {
        @:recv var _:go._internal.context.Context_t_emptyctx.T_emptyCtx = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L184"
        return (null : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>);
    }
    @:keep
    @:tdfield
    static public function deadline( _:go._internal.context.Context_t_emptyctx.T_emptyCtx):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } {
        @:recv var _:go._internal.context.Context_t_emptyctx.T_emptyCtx = _?.__copy__();
        var _deadline = ({} : go._internal.time.Time_time.Time), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L180"
        return { _0 : _deadline, _1 : _ok };
    }
}
