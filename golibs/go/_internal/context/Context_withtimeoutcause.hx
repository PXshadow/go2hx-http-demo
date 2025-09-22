package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function withTimeoutCause(_parent:go._internal.context.Context_context.Context, _timeout:go._internal.time.Time_duration.Duration, _cause:go.Error):{ var _0 : go._internal.context.Context_context.Context; var _1 : go._internal.context.Context_cancelfunc.CancelFunc; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L692"
        return go._internal.context.Context_withdeadlinecause.withDeadlineCause(_parent, go._internal.time.Time_now.now().add(_timeout)?.__copy__(), _cause);
    }
