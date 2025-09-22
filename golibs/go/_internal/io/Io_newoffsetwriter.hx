package go._internal.io;
import go._internal.errors.Errors;
function newOffsetWriter(_w:go._internal.io.Io_writerat.WriterAt, _off:go.GoInt64):go.Ref<go._internal.io.Io_offsetwriter.OffsetWriter> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L571"
        return (go.Go.setRef((new go._internal.io.Io_offsetwriter.OffsetWriter(_w, _off, _off) : go._internal.io.Io_offsetwriter.OffsetWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_offsetwriterdotoffsetwriter.__type__godot_internaldotiodotIo_offsetwriterdotOffsetWriter })) : go.Ref<go._internal.io.Io_offsetwriter.OffsetWriter>);
    }
