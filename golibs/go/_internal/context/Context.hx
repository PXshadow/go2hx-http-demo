package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.context.Context_canceled.canceled, __tmp__1 = go._internal.context.Context_deadlineexceeded.deadlineExceeded, __tmp__2 = go._internal.context.Context__closedchan._closedchan;
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L411"
            if (go._internal.context.Context__closedchan._closedchan != null) go._internal.context.Context__closedchan._closedchan.__close__();
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
