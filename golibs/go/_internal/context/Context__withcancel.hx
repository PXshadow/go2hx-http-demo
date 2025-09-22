package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function _withCancel(_parent:go._internal.context.Context_context.Context):go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L269"
        if (_parent == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L270"
            throw new go.AnyInterface(("cannot create context from nil parent" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _c = (go.Go.setRef((new go._internal.context.Context_t_cancelctx.T_cancelCtx() : go._internal.context.Context_t_cancelctx.T_cancelCtx), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx })) : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L273"
        _c._propagateCancel(_parent, go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L274"
        return _c;
    }
