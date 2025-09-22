package go._internal.io;
import go._internal.errors.Errors;
function copyBuffer(_dst:go._internal.io.Io_writer.Writer, _src:go._internal.io.Io_reader.Reader, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        var _written = (0 : go.GoInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L400"
        if (((_buf != null) && (_buf.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L401"
            throw new go.AnyInterface(("empty buffer in CopyBuffer" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L403"
        return ({
            @:explicitConversion final __tmp__ = go._internal.io.Io__copybuffer._copyBuffer(_dst, _src, _buf);
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
