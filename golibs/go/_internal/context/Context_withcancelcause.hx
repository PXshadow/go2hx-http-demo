package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function withCancelCause(_parent:go._internal.context.Context_context.Context):{ var _0 : go._internal.context.Context_context.Context; var _1 : go._internal.context.Context_cancelcausefunc.CancelCauseFunc; } {
        var _ctx = (null : go._internal.context.Context_context.Context), _cancel = (null : go._internal.context.Context_cancelcausefunc.CancelCauseFunc);
        var _c = go._internal.context.Context__withcancel._withCancel(_parent);
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L265"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.context.Context_context.Context; var _1 : go._internal.context.Context_cancelcausefunc.CancelCauseFunc; } = { _0 : go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx })), _1 : function(_cause:go.Error):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L265"
                _c._cancel(true, go._internal.context.Context_canceled.canceled, _cause);
            } };
            _ctx = __tmp__._0;
            _cancel = __tmp__._1;
            __tmp__;
        };
    }
