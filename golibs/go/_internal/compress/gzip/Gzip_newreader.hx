package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
function newReader(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>; var _1 : go.Error; } {
        var _z = (go.Go.setRef(({} : go._internal.compress.gzip.Gzip_reader.Reader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotgzipdotgzip_readerdotreader.__type__godot_internaldotcompressdotgzipdotGzip_readerdotReader })) : go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L94"
        {
            var _err = (_z.reset(_r) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L95"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L97"
        return { _0 : _z, _1 : (null : go.Error) };
    }
