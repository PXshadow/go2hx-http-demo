package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function newWriter(_w:go._internal.io.Io_writer.Writer, _level:go.GoInt):{ var _0 : go.Ref<go._internal.compress.flate.Flate_writer.Writer>; var _1 : go.Error; } {
        var _dw:go._internal.compress.flate.Flate_writer.Writer = ({} : go._internal.compress.flate.Flate_writer.Writer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L667"
        {
            var _err = (_dw._d._init(_w, _level) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L668"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L670"
        return { _0 : (go.Go.setRef(_dw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_writerdotwriter.__type__godot_internaldotcompressdotflatedotFlate_writerdotWriter })) : go.Ref<go._internal.compress.flate.Flate_writer.Writer>), _1 : (null : go.Error) };
    }
