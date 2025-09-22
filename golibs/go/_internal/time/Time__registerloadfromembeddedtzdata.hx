package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _registerLoadFromEmbeddedTZData(_f:go.GoString -> { var _0 : go.GoString; var _1 : go.Error; }):Void {
        go._internal.time.Time__loadfromembeddedtzdata._loadFromEmbeddedTZData = _f;
    }
