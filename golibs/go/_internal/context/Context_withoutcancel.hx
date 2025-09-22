package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function withoutCancel(_parent:go._internal.context.Context_context.Context):go._internal.context.Context_context.Context {
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L567"
        if (_parent == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L568"
            throw new go.AnyInterface(("cannot create context from nil parent" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L570"
        return go.Go.asInterface((new go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx(_parent) : go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx), _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_withoutcancelctxdott_withoutcancelctx.__type__godot_internaldotcontextdotContext_t_withoutcancelctxdotT_withoutCancelCtx);
    }
