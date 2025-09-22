package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function _parentCancelCtx(_parent:go._internal.context.Context_context.Context):{ var _0 : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>; var _1 : Bool; } {
        var _done = _parent.done();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L369"
        if (((_done == go._internal.context.Context__closedchan._closedchan) || (_done == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L370"
            return { _0 : null, _1 : false };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_parent.value(new go.AnyInterface(go.Go.pointer(go._internal.context.Context__cancelctxkey._cancelCtxKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) })))), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx })) : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>), _1 : false };
        }, _p = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L373"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L374"
            return { _0 : null, _1 : false };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert((@:checkr _p ?? throw "null pointer dereference")._done.load(), go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) })) : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>), _1 : false };
        }, _pdone = __tmp__._0, __0 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L377"
        if (_pdone != (_done)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L378"
            return { _0 : null, _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L380"
        return { _0 : _p, _1 : true };
    }
