package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:follow @:using(go._internal.time.Time_timer_static_extension.Timer_static_extension) @:using(go._internal.time.Time_timerpointer_static_extension.TimerPointer_static_extension) typedef TimerPointer = go.Pointer<go._internal.time.Time_timer.Timer>;
