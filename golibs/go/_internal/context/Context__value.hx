package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function _value(_c:go._internal.context.Context_context.Context, _key:go.AnyInterface):go.AnyInterface {
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L755"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L756"
            {
                final __type__ = _c;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_valuectxdott_valuectx.__type__godot_internaldotcontextdotContext_t_valuectxdotT_valueCtx }))) {
                    var _ctx:go.Ref<go._internal.context.Context_t_valuectx.T_valueCtx> = __type__ == null ? (null : go.Ref<go._internal.context.Context_t_valuectx.T_valueCtx>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.context.Context_t_valuectx.T_valueCtx>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.context.Context_t_valuectx.T_valueCtx>) : __type__.__underlying__().value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L758"
                    if (_key == ((@:checkr _ctx ?? throw "null pointer dereference")._key)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L759"
                        return (@:checkr _ctx ?? throw "null pointer dereference")._val;
                    };
                    _c = (@:checkr _ctx ?? throw "null pointer dereference").context;
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx }))) {
                    var _ctx:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> = __type__ == null ? (null : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>) : __type__.__underlying__().value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L763"
                    if (_key == (new go.AnyInterface(go.Go.pointer(go._internal.context.Context__cancelctxkey._cancelCtxKey).value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }))))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L764"
                        return ({
                            final __t__ = _c;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        });
                    };
                    _c = (@:checkr _ctx ?? throw "null pointer dereference").context;
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_withoutcancelctxdott_withoutcancelctx.__type__godot_internaldotcontextdotContext_t_withoutcancelctxdotT_withoutCancelCtx)) {
                    var _ctx:go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx = __type__ == null ? ({} : go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx) : __type__.__underlying__() == null ? ({} : go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx) : go.Go.fromAsInterfaceToValue(__type__ == null ? ({} : go._internal.context.Context_t_withoutcancelctx.T_withoutCancelCtx) : __type__.__underlying__().value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L768"
                    if (_key == (new go.AnyInterface(go.Go.pointer(go._internal.context.Context__cancelctxkey._cancelCtxKey).value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }))))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L771"
                        return (null : go.AnyInterface);
                    };
                    _c = _ctx._c;
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_timerctxdott_timerctx.__type__godot_internaldotcontextdotContext_t_timerctxdotT_timerCtx }))) {
                    var _ctx:go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx> = __type__ == null ? (null : go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx>) : __type__.__underlying__().value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L775"
                    if (_key == (new go.AnyInterface(go.Go.pointer(go._internal.context.Context__cancelctxkey._cancelCtxKey).value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }))))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L776"
                        return new go.AnyInterface(go.Go.asInterface((go.Go.setRef((@:checkr _ctx ?? throw "null pointer dereference")._cancelCtx, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx })) : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>), _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx })));
                    };
                    _c = (@:checkr _ctx ?? throw "null pointer dereference")._cancelCtx.context;
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_backgroundctxdott_backgroundctx.__type__godot_internaldotcontextdotContext_t_backgroundctxdotT_backgroundCtx) || go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_todoctxdott_todoctx.__type__godot_internaldotcontextdotContext_t_todoctxdotT_todoCtx)) {
                    var _ctx:go._internal.context.Context_context.Context = __type__ == null ? (null : go._internal.context.Context_context.Context) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L780"
                    return (null : go.AnyInterface);
                } else {
                    var _ctx:go._internal.context.Context_context.Context = __type__ == null ? (null : go._internal.context.Context_context.Context) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L782"
                    return _c.value(_key);
                };
            };
        };
    }
