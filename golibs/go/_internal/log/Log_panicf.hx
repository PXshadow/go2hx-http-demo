package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function panicf(_format:go.GoString, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        var _s = (go._internal.fmt.Fmt_sprintf.sprintf(_format?.__copy__(), ...(_v : Array<go.AnyInterface>))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L438"
        go._internal.log.Log__std._std.output((2 : go.GoInt), _s?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L439"
        throw new go.AnyInterface(_s, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
