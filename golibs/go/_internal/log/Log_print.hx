package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function print(_v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L389"
        go._internal.log.Log__std._std._output((new go.GoUIntptr(0) : go.GoUIntptr), (2 : go.GoInt), function(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L390"
            return go._internal.fmt.Fmt_append.append(_b, ...(_v : Array<go.AnyInterface>));
        });
    }
