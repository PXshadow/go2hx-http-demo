package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function newScanner(_r:go._internal.io.Io_reader.Reader):go.Ref<go._internal.bufio.Bufio_scanner.Scanner> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L88"
        return (go.Go.setRef(({ _r : _r, _split : go._internal.bufio.Bufio_scanlines.scanLines, _maxTokenSize : (65536 : go.GoInt) } : go._internal.bufio.Bufio_scanner.Scanner), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_scannerdotscanner.__type__godot_internaldotbufiodotBufio_scannerdotScanner })) : go.Ref<go._internal.bufio.Bufio_scanner.Scanner>);
    }
