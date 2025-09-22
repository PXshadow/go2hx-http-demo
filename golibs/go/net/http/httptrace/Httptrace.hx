package go.net.http.httptrace;
/**
    * ClientTrace is a set of hooks to run at various stages of an outgoing
    * HTTP request. Any particular hook may be nil. Functions may be
    * called concurrently from different goroutines and some may be called
    * after the request has completed or failed.
    * 
    * ClientTrace currently traces a single HTTP request & response
    * during a single round trip and has no hooks that span a series
    * of redirected requests.
    * 
    * See https://blog.golang.org/http-tracing for more.
    
    
    * @see https://pkg.go.dev/net/http/httptrace/#ClientTrace
**/
@:eager typedef ClientTrace = go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace;
/**
    * WroteRequestInfo contains information provided to the WroteRequest
    * hook.
    
    
    * @see https://pkg.go.dev/net/http/httptrace/#WroteRequestInfo
**/
@:eager typedef WroteRequestInfo = go._internal.net.http.httptrace.Httptrace_wroterequestinfo.WroteRequestInfo;
/**
    * DNSStartInfo contains information about a DNS request.
    
    
    * @see https://pkg.go.dev/net/http/httptrace/#DNSStartInfo
**/
@:eager typedef DNSStartInfo = go._internal.net.http.httptrace.Httptrace_dnsstartinfo.DNSStartInfo;
/**
    * DNSDoneInfo contains information about the results of a DNS lookup.
    
    
    * @see https://pkg.go.dev/net/http/httptrace/#DNSDoneInfo
**/
@:eager typedef DNSDoneInfo = go._internal.net.http.httptrace.Httptrace_dnsdoneinfo.DNSDoneInfo;
/**
    * GotConnInfo is the argument to the ClientTrace.GotConn function and
    * contains information about the obtained connection.
    
    
    * @see https://pkg.go.dev/net/http/httptrace/#GotConnInfo
**/
@:eager typedef GotConnInfo = go._internal.net.http.httptrace.Httptrace_gotconninfo.GotConnInfo;
@:eager typedef ClientTrace_asInterface = go._internal.net.http.httptrace.Httptrace_clienttrace_asinterface.ClientTrace_asInterface;
@:eager typedef ClientTracePointer = go._internal.net.http.httptrace.Httptrace_clienttracepointer.ClientTracePointer;
@:eager typedef WroteRequestInfo_asInterface = go._internal.net.http.httptrace.Httptrace_wroterequestinfo_asinterface.WroteRequestInfo_asInterface;
@:eager typedef WroteRequestInfoPointer = go._internal.net.http.httptrace.Httptrace_wroterequestinfopointer.WroteRequestInfoPointer;
@:eager typedef DNSStartInfo_asInterface = go._internal.net.http.httptrace.Httptrace_dnsstartinfo_asinterface.DNSStartInfo_asInterface;
@:eager typedef DNSStartInfoPointer = go._internal.net.http.httptrace.Httptrace_dnsstartinfopointer.DNSStartInfoPointer;
@:eager typedef DNSDoneInfo_asInterface = go._internal.net.http.httptrace.Httptrace_dnsdoneinfo_asinterface.DNSDoneInfo_asInterface;
@:eager typedef DNSDoneInfoPointer = go._internal.net.http.httptrace.Httptrace_dnsdoneinfopointer.DNSDoneInfoPointer;
@:eager typedef GotConnInfo_asInterface = go._internal.net.http.httptrace.Httptrace_gotconninfo_asinterface.GotConnInfo_asInterface;
@:eager typedef GotConnInfoPointer = go._internal.net.http.httptrace.Httptrace_gotconninfopointer.GotConnInfoPointer;
@:eager typedef ClientTracePointer_asInterface = go._internal.net.http.httptrace.Httptrace_clienttracepointer_asinterface.ClientTracePointer_asInterface;
@:eager typedef ClientTracePointerPointer = go._internal.net.http.httptrace.Httptrace_clienttracepointerpointer.ClientTracePointerPointer;
@:eager typedef WroteRequestInfoPointer_asInterface = go._internal.net.http.httptrace.Httptrace_wroterequestinfopointer_asinterface.WroteRequestInfoPointer_asInterface;
@:eager typedef WroteRequestInfoPointerPointer = go._internal.net.http.httptrace.Httptrace_wroterequestinfopointerpointer.WroteRequestInfoPointerPointer;
@:eager typedef DNSStartInfoPointer_asInterface = go._internal.net.http.httptrace.Httptrace_dnsstartinfopointer_asinterface.DNSStartInfoPointer_asInterface;
@:eager typedef DNSStartInfoPointerPointer = go._internal.net.http.httptrace.Httptrace_dnsstartinfopointerpointer.DNSStartInfoPointerPointer;
@:eager typedef DNSDoneInfoPointer_asInterface = go._internal.net.http.httptrace.Httptrace_dnsdoneinfopointer_asinterface.DNSDoneInfoPointer_asInterface;
@:eager typedef DNSDoneInfoPointerPointer = go._internal.net.http.httptrace.Httptrace_dnsdoneinfopointerpointer.DNSDoneInfoPointerPointer;
@:eager typedef GotConnInfoPointer_asInterface = go._internal.net.http.httptrace.Httptrace_gotconninfopointer_asinterface.GotConnInfoPointer_asInterface;
@:eager typedef GotConnInfoPointerPointer = go._internal.net.http.httptrace.Httptrace_gotconninfopointerpointer.GotConnInfoPointerPointer;
/**
    * Package httptrace provides mechanisms to trace the events within
    * HTTP client requests.
**/
class Httptrace {
    /**
        * ContextClientTrace returns the ClientTrace associated with the
        * provided context. If none, it returns nil.
        * @see https://pkg.go.dev/net/http/httptrace/#ContextClientTrace
    **/
    static public inline function contextClientTrace(_ctx:go._internal.context.Context_context.Context):go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace> return go._internal.net.http.httptrace.Httptrace_contextclienttrace.contextClientTrace(_ctx);
    /**
        * WithClientTrace returns a new context based on the provided parent
        * ctx. HTTP client requests made with the returned context will use
        * the provided trace hooks, in addition to any previous hooks
        * registered with ctx. Any hooks defined in the provided trace will
        * be called first.
        * @see https://pkg.go.dev/net/http/httptrace/#WithClientTrace
    **/
    static public inline function withClientTrace(_ctx:go._internal.context.Context_context.Context, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go._internal.context.Context_context.Context return go._internal.net.http.httptrace.Httptrace_withclienttrace.withClientTrace(_ctx, _trace);
}
