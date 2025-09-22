package go._internal.encoding.pem;
import go._internal.bytes.Bytes;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
function _writeHeader(_out:go._internal.io.Io_writer.Writer, _k:go.GoString, _v:go.GoString):go.Error {
        var __tmp__ = _out.write(((((_k + (": " : go.GoString)?.__copy__() : go.GoString) + _v?.__copy__() : go.GoString) + ("\n" : go.GoString)?.__copy__() : go.GoString) : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L236"
        return _err;
    }
