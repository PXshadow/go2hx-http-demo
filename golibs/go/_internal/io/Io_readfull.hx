package go._internal.io;
import go._internal.errors.Errors;
function readFull(_r:go._internal.io.Io_reader.Reader, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L354"
        return go._internal.io.Io_readatleast.readAtLeast(_r, _buf, (_buf.length));
    }
