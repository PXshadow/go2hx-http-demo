package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function output(_calldepth:go.GoInt, _s:go.GoString):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L457"
        return go._internal.log.Log__std._std.output((_calldepth + (1 : go.GoInt) : go.GoInt), _s?.__copy__());
    }
