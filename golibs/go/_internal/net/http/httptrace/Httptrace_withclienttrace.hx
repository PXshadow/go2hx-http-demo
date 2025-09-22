package go._internal.net.http.httptrace;
import go._internal.context.Context;
import go._internal.reflect.Reflect;
function withClientTrace(_ctx:go._internal.context.Context_context.Context, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go._internal.context.Context_context.Context {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L35"
        if (({
            final value = _trace;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L36"
            throw new go.AnyInterface(("nil trace" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _old = go._internal.net.http.httptrace.Httptrace_contextclienttrace.contextClientTrace(_ctx);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L39"
        _trace._compose(_old);
        _ctx = go._internal.context.Context_withvalue.withValue(_ctx, new go.AnyInterface(go.Go.asInterface((new go._internal.net.http.httptrace.Httptrace_t_clienteventcontextkey.T_clientEventContextKey() : go._internal.net.http.httptrace.Httptrace_t_clienteventcontextkey.T_clientEventContextKey), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_t_clienteventcontextkeydott_clienteventcontextkey.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_t_clienteventcontextkeydotT_clientEventContextKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_t_clienteventcontextkeydott_clienteventcontextkey.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_t_clienteventcontextkeydotT_clientEventContextKey)), new go.AnyInterface(go.Go.asInterface(_trace, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_clienttracedotclienttrace.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_clienttracedotClientTrace), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_clienttracedotclienttrace.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_clienttracedotClientTrace }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L42"
        if (_trace._hasNetHooks()) {
            var _nt = (go.Go.setRef(({ connectStart : (@:checkr _trace ?? throw "null pointer dereference").connectStart, connectDone : (@:checkr _trace ?? throw "null pointer dereference").connectDone } : go._internal.internal.nettrace.Nettrace_trace.Trace), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_tracedottrace.__type__godot_internaldotinternaldotnettracedotNettrace_tracedotTrace })) : go.Ref<go._internal.internal.nettrace.Nettrace_trace.Trace>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L47"
            if ((@:checkr _trace ?? throw "null pointer dereference").dNSStart != null) {
                (@:checkr _nt ?? throw "null pointer dereference").dNSStart = function(_name:go.GoString):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L49"
                    (@:checkr _trace ?? throw "null pointer dereference").dNSStart(({ host : _name?.__copy__() } : go._internal.net.http.httptrace.Httptrace_dnsstartinfo.DNSStartInfo));
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L52"
            if ((@:checkr _trace ?? throw "null pointer dereference").dNSDone != null) {
                (@:checkr _nt ?? throw "null pointer dereference").dNSDone = function(_netIPs:go.Slice<go.AnyInterface>, _coalesced:Bool, _err:go.Error):Void {
                    var _addrs = (new go.Slice<go._internal.net.Net_ipaddr.IPAddr>((_netIPs.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_netIPs.length : go.GoInt).toBasic() > 0 ? (_netIPs.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.net.Net_ipaddr.IPAddr)]) : go.Slice<go._internal.net.Net_ipaddr.IPAddr>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L55"
                    if (_netIPs != null) for (_i => _ip in _netIPs) {
                        _addrs[(_i : go.GoInt)] = (go.Go.typeAssert(_ip, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr) : go._internal.net.Net_ipaddr.IPAddr)?.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L58"
                    (@:checkr _trace ?? throw "null pointer dereference").dNSDone(({ addrs : _addrs, coalesced : _coalesced, err : _err } : go._internal.net.http.httptrace.Httptrace_dnsdoneinfo.DNSDoneInfo));
                };
            };
            _ctx = go._internal.context.Context_withvalue.withValue(_ctx, new go.AnyInterface(go.Go.asInterface((new go._internal.internal.nettrace.Nettrace_tracekey.TraceKey() : go._internal.internal.nettrace.Nettrace_tracekey.TraceKey), _internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_tracekeydottracekey.__type__godot_internaldotinternaldotnettracedotNettrace_tracekeydotTraceKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_tracekeydottracekey.__type__godot_internaldotinternaldotnettracedotNettrace_tracekeydotTraceKey)), new go.AnyInterface(go.Go.asInterface(_nt, _internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_tracedottrace.__type__godot_internaldotinternaldotnettracedotNettrace_tracedotTrace), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotnettracedotnettrace_tracedottrace.__type__godot_internaldotinternaldotnettracedotNettrace_tracedotTrace }))));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L67"
        return _ctx;
    }
