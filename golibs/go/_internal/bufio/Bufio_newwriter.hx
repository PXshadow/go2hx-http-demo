package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function newWriter(_w:go._internal.io.Io_writer.Writer):go.Ref<go._internal.bufio.Bufio_writer.Writer> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L608"
        return go._internal.bufio.Bufio_newwritersize.newWriterSize(_w, (4096 : go.GoInt));
    }
