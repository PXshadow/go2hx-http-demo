package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _now():{ var _0 : go.GoInt64; var _1 : go.GoInt32; var _2 : go.GoInt64; } {
        final n = go._internal.time.Time__runtimenano._runtimeNano();
        return { _0 : n / 1000000000, _1 : n % 1000000000, _2 : n };
    }
