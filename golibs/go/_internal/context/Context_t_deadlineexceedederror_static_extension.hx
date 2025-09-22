package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_deadlineExceededError_asInterface) class T_deadlineExceededError_static_extension {
    @:keep
    @:tdfield
    static public function temporary( _:go._internal.context.Context_t_deadlineexceedederror.T_deadlineExceededError):Bool {
        @:recv var _:go._internal.context.Context_t_deadlineexceedederror.T_deadlineExceededError = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L173"
        return true;
    }
    @:keep
    @:tdfield
    static public function timeout( _:go._internal.context.Context_t_deadlineexceedederror.T_deadlineExceededError):Bool {
        @:recv var _:go._internal.context.Context_t_deadlineexceedederror.T_deadlineExceededError = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L172"
        return true;
    }
    @:keep
    @:tdfield
    static public function error( _:go._internal.context.Context_t_deadlineexceedederror.T_deadlineExceededError):go.GoString {
        @:recv var _:go._internal.context.Context_t_deadlineexceedederror.T_deadlineExceededError = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L171"
        return ("context deadline exceeded" : go.GoString);
    }
}
