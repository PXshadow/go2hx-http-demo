package go.internal.nettrace;
/**
    * TraceKey is a context.Context Value key. Its associated value should
    * be a *Trace struct.
    
    
    * @see https://pkg.go.dev/internal/nettrace/#TraceKey
**/
@:eager typedef TraceKey = go._internal.internal.nettrace.Nettrace_tracekey.TraceKey;
/**
    * LookupIPAltResolverKey is a context.Context Value key used by tests to
    * specify an alternate resolver func.
    * It is not exposed to outsider users. (But see issue 12503)
    * The value should be the same type as lookupIP:
    * 
    * 	func lookupIP(ctx context.Context, host string) ([]IPAddr, error)
    
    
    * @see https://pkg.go.dev/internal/nettrace/#LookupIPAltResolverKey
**/
@:eager typedef LookupIPAltResolverKey = go._internal.internal.nettrace.Nettrace_lookupipaltresolverkey.LookupIPAltResolverKey;
/**
    * Trace contains a set of hooks for tracing events within
    * the net package. Any specific hook may be nil.
    
    
    * @see https://pkg.go.dev/internal/nettrace/#Trace
**/
@:eager typedef Trace = go._internal.internal.nettrace.Nettrace_trace.Trace;
@:eager typedef TraceKey_asInterface = go._internal.internal.nettrace.Nettrace_tracekey_asinterface.TraceKey_asInterface;
@:eager typedef TraceKeyPointer = go._internal.internal.nettrace.Nettrace_tracekeypointer.TraceKeyPointer;
@:eager typedef LookupIPAltResolverKey_asInterface = go._internal.internal.nettrace.Nettrace_lookupipaltresolverkey_asinterface.LookupIPAltResolverKey_asInterface;
@:eager typedef LookupIPAltResolverKeyPointer = go._internal.internal.nettrace.Nettrace_lookupipaltresolverkeypointer.LookupIPAltResolverKeyPointer;
@:eager typedef Trace_asInterface = go._internal.internal.nettrace.Nettrace_trace_asinterface.Trace_asInterface;
@:eager typedef TracePointer = go._internal.internal.nettrace.Nettrace_tracepointer.TracePointer;
@:eager typedef TraceKeyPointer_asInterface = go._internal.internal.nettrace.Nettrace_tracekeypointer_asinterface.TraceKeyPointer_asInterface;
@:eager typedef TraceKeyPointerPointer = go._internal.internal.nettrace.Nettrace_tracekeypointerpointer.TraceKeyPointerPointer;
@:eager typedef LookupIPAltResolverKeyPointer_asInterface = go._internal.internal.nettrace.Nettrace_lookupipaltresolverkeypointer_asinterface.LookupIPAltResolverKeyPointer_asInterface;
@:eager typedef LookupIPAltResolverKeyPointerPointer = go._internal.internal.nettrace.Nettrace_lookupipaltresolverkeypointerpointer.LookupIPAltResolverKeyPointerPointer;
@:eager typedef TracePointer_asInterface = go._internal.internal.nettrace.Nettrace_tracepointer_asinterface.TracePointer_asInterface;
@:eager typedef TracePointerPointer = go._internal.internal.nettrace.Nettrace_tracepointerpointer.TracePointerPointer;
/**
    * Package nettrace contains internal hooks for tracing activity in
    * the net package. This package is purely internal for use by the
    * net/http/httptrace package and has no stable API exposed to end
    * users.
**/
class Nettrace {

}
