package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function withDeadline(_parent:go._internal.context.Context_context.Context, _d:go._internal.time.Time_time.Time):{ var _0 : go._internal.context.Context_context.Context; var _1 : go._internal.context.Context_cancelfunc.CancelFunc; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L607"
        return go._internal.context.Context_withdeadlinecause.withDeadlineCause(_parent, _d?.__copy__(), (null : go.Error));
    }
