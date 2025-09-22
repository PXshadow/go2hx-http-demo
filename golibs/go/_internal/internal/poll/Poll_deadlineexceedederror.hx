package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
@:structInit @:using(go._internal.internal.poll.Poll_deadlineexceedederror_static_extension.DeadlineExceededError_static_extension) @:using(go._internal.internal.poll.Poll_deadlineexceedederror_static_extension.DeadlineExceededError_static_extension) class DeadlineExceededError {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new DeadlineExceededError();
    }
}
