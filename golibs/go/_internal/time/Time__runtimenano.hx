package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _runtimeNano():go.GoInt64 {
        return (((#if (sys || hxnodejs) std.Sys.time() #else haxe.Timer.stamp() #end) * 1000000 * 1000) - std.Date.now().getTimezoneOffset() * 60000000000 : go.GoInt64);
    }
