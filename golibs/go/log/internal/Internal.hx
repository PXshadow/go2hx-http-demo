package go.log.internal;
/**
    * DefaultOutput holds a function which calls the default log.Logger's
    * output function.
    * It allows slog.defaultHandler to call into an unexported function of
    * the log package.
    
    
**/
var defaultOutput(get, set) : (go.GoUIntptr, go.Slice<go.GoUInt8>) -> go.Error;
private function get_defaultOutput():(go.GoUIntptr, go.Slice<go.GoUInt8>) -> go.Error return go._internal.log.internal.Internal_defaultoutput.defaultOutput;
private function set_defaultOutput(v:(go.GoUIntptr, go.Slice<go.GoUInt8>) -> go.Error):(go.GoUIntptr, go.Slice<go.GoUInt8>) -> go.Error {
    go._internal.log.internal.Internal_defaultoutput.defaultOutput = v;
    return v;
}
/**
    * Package internal contains definitions used by both log and log/slog.
**/
class Internal {

}
