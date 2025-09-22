package go._internal.internal.syscall.unix;
function kernelVersion():{ var _0 : go.GoInt; var _1 : go.GoInt; } {
        var _major = (0 : go.GoInt), _minor = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/syscall/unix/kernel_version_other.go#L10"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt) };
            _major = __tmp__._0;
            _minor = __tmp__._1;
            __tmp__;
        };
    }
