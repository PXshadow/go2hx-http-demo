package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
function newWriter(_w:go._internal.io.Io_writer.Writer):go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> {
        var __tmp__ = go._internal.compress.gzip.Gzip_newwriterlevel.newWriterLevel(_w, (-1 : go.GoInt)), _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> = __tmp__._0, __0:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L51"
        return _z;
    }
