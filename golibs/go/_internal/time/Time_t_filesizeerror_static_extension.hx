package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.T_fileSizeError_asInterface) class T_fileSizeError_static_extension {
    @:keep
    @:tdfield
    static public function error( _f:go._internal.time.Time_t_filesizeerror.T_fileSizeError):go.GoString {
        @:recv var _f:go._internal.time.Time_t_filesizeerror.T_fileSizeError = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L38"
        return ((("time: file " : go.GoString) + (_f : go.GoString)?.__copy__() : go.GoString) + (" is too large" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
}
