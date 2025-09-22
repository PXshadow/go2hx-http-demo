package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function newReadWriter(_r:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _w:go.Ref<go._internal.bufio.Bufio_writer.Writer>):go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L841"
        return (go.Go.setRef((new go._internal.bufio.Bufio_readwriter.ReadWriter(_r, _w) : go._internal.bufio.Bufio_readwriter.ReadWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readwriterdotreadwriter.__type__godot_internaldotbufiodotBufio_readwriterdotReadWriter })) : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>);
    }
