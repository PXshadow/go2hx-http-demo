package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function setPrefix(_prefix:go.GoString):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L376"
        go._internal.log.Log__std._std.setPrefix(_prefix?.__copy__());
    }
