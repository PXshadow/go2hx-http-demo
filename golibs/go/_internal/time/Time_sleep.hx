package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function sleep(_d:go._internal.time.Time_duration.Duration):Void {
        final seconds = _d.toFloat() / 1000000000;
        #if (sys || hxnodejs) {
            var ticks = std.Math.floor(seconds * 100);
            while (--ticks > 0) {
                go._internal.internal.Async.tick();
                std.Sys.sleep(0.01);
            };
        } #else null #end;
    }
