package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function fatalf(_format:go.GoString, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L418"
        go._internal.log.Log__std._std.output((2 : go.GoInt), go._internal.fmt.Fmt_sprintf.sprintf(_format?.__copy__(), ...(_v : Array<go.AnyInterface>))?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L419"
        #if (sys || hxnodejs) Sys.exit((1 : go.GoInt)) #else null #end;
    }
