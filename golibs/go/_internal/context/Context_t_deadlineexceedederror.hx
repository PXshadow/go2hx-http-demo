package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:structInit @:using(go._internal.context.Context_t_deadlineexceedederror_static_extension.T_deadlineExceededError_static_extension) @:using(go._internal.context.Context_t_deadlineexceedederror_static_extension.T_deadlineExceededError_static_extension) class T_deadlineExceededError {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new T_deadlineExceededError();
    }
}
