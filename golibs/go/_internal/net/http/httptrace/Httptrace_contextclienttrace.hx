package go._internal.net.http.httptrace;
import go._internal.context.Context;
import go._internal.reflect.Reflect;
function contextClientTrace(_ctx:go._internal.context.Context_context.Context):go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace> {
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_ctx.value(new go.AnyInterface(go.Go.asInterface((new go._internal.net.http.httptrace.Httptrace_t_clienteventcontextkey.T_clientEventContextKey() : go._internal.net.http.httptrace.Httptrace_t_clienteventcontextkey.T_clientEventContextKey), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_t_clienteventcontextkeydott_clienteventcontextkey.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_t_clienteventcontextkeydotT_clientEventContextKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_t_clienteventcontextkeydott_clienteventcontextkey.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_t_clienteventcontextkeydotT_clientEventContextKey))), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_clienttracedotclienttrace.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_clienttracedotClientTrace })) : go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>), _1 : false };
        }, _trace = __tmp__._0, __0 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L26"
        return _trace;
    }
