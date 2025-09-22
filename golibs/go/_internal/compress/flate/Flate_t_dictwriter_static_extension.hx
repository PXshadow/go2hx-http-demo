package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_dictWriter_asInterface) class T_dictWriter_static_extension {
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<go._internal.compress.flate.Flate_t_dictwriter.T_dictWriter>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_dictwriter.T_dictWriter> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L695"
        return (@:checkr _w ?? throw "null pointer dereference")._w.write(_b);
    }
}
