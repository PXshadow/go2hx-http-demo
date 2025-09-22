package go._internal.internal.syscall.unix;
function isNonblock(_fd:go.GoInt):{ var _0 : Bool; var _1 : go.Error; } {
        var _nonblocking = false, _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/syscall/unix/nonblocking_js.go#L10"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : (null : go.Error) };
            _nonblocking = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
