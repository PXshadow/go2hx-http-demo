package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function newReader(_rd:go._internal.io.Io_reader.Reader):go.Ref<go._internal.bufio.Bufio_reader.Reader> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L63"
        return go._internal.bufio.Bufio_newreadersize.newReaderSize(_rd, (4096 : go.GoInt));
    }
