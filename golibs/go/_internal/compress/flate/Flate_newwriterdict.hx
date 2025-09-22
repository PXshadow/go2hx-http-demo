package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function newWriterDict(_w:go._internal.io.Io_writer.Writer, _level:go.GoInt, _dict:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.compress.flate.Flate_writer.Writer>; var _1 : go.Error; } {
        var _dw = (go.Go.setRef((new go._internal.compress.flate.Flate_t_dictwriter.T_dictWriter(_w) : go._internal.compress.flate.Flate_t_dictwriter.T_dictWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_dictwriterdott_dictwriter.__type__godot_internaldotcompressdotflatedotFlate_t_dictwriterdotT_dictWriter })) : go.Ref<go._internal.compress.flate.Flate_t_dictwriter.T_dictWriter>);
        var __tmp__ = go._internal.compress.flate.Flate_newwriter.newWriter(go.Go.asInterface(_dw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_dictwriterdott_dictwriter.__type__godot_internaldotcompressdotflatedotFlate_t_dictwriterdotT_dictWriter })), _level), _zw:go.Ref<go._internal.compress.flate.Flate_writer.Writer> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L682"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L683"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L685"
        (@:checkr _zw ?? throw "null pointer dereference")._d._fillWindow(_dict);
        (@:checkr _zw ?? throw "null pointer dereference")._dict = ((@:checkr _zw ?? throw "null pointer dereference")._dict.__append__(...(_dict : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L687"
        return { _0 : _zw, _1 : _err };
    }
