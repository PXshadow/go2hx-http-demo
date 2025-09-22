package go._internal.io;
import go._internal.errors.Errors;
function copy(_dst:go._internal.io.Io_writer.Writer, _src:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        var _written = (0 : go.GoInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L389"
        return ({
            @:explicitConversion final __tmp__ = go._internal.io.Io__copybuffer._copyBuffer(_dst, _src, (null : go.Slice<go.GoUInt8>));
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
