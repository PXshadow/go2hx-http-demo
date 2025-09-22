package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
function newWriterLevel(_w:go._internal.io.Io_writer.Writer, _level:go.GoInt):{ var _0 : go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L61"
        if (((_level < (-2 : go.GoInt) : Bool) || (_level > (9 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L62"
            return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("gzip: invalid compression level: %d" : go.GoString), new go.AnyInterface(_level, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))) };
        };
        var _z = (go.Go.setRef(({} : go._internal.compress.gzip.Gzip_writer.Writer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotgzipdotgzip_writerdotwriter.__type__godot_internaldotcompressdotgzipdotGzip_writerdotWriter })) : go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L65"
        _z._init(_w, _level);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L66"
        return { _0 : _z, _1 : (null : go.Error) };
    }
