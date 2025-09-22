package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function afterFunc(_ctx:go._internal.context.Context_context.Context, _f:() -> Void):() -> Bool {
        var _stop = null;
        var _a = (go.Go.setRef(({ _f : _f } : go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_afterfuncctxdott_afterfuncctx.__type__godot_internaldotcontextdotContext_t_afterfuncctxdotT_afterFuncCtx })) : go.Ref<go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L314"
        (@:checkr _a ?? throw "null pointer dereference")._cancelCtx._propagateCancel(_ctx, go.Go.asInterface(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_afterfuncctxdott_afterfuncctx.__type__godot_internaldotcontextdotContext_t_afterfuncctxdotT_afterFuncCtx })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L315"
        return _stop = function():Bool {
            var _stopped = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L317"
            (@:checkr _a ?? throw "null pointer dereference")._once.do_(function():Void {
                _stopped = true;
            });
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L320"
            if (_stopped) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L321"
                _a._cancel(true, go._internal.context.Context_canceled.canceled, (null : go.Error));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L323"
            return _stopped;
        };
    }
