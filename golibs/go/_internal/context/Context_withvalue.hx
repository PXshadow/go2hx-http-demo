package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function withValue(_parent:go._internal.context.Context_context.Context, _key:go.AnyInterface, _val:go.AnyInterface):go._internal.context.Context_context.Context {
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L709"
        if (_parent == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L710"
            throw new go.AnyInterface(("cannot create context from nil parent" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L712"
        if (({
            final value = _key;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L713"
            throw new go.AnyInterface(("nil key" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L715"
        if (!go._internal.internal.reflectlite.Reflectlite_typeof.typeOf(_key).comparable_()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L716"
            throw new go.AnyInterface(("key is not comparable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L718"
        return go.Go.asInterface((go.Go.setRef((new go._internal.context.Context_t_valuectx.T_valueCtx(_parent, _key, _val) : go._internal.context.Context_t_valuectx.T_valueCtx), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_valuectxdott_valuectx.__type__godot_internaldotcontextdotContext_t_valuectxdotT_valueCtx })) : go.Ref<go._internal.context.Context_t_valuectx.T_valueCtx>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_valuectxdott_valuectx.__type__godot_internaldotcontextdotContext_t_valuectxdotT_valueCtx }));
    }
