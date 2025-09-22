package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.ReadError_asInterface) class ReadError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.compress.flate.Flate_readerror.ReadError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.compress.flate.Flate_readerror.ReadError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L53"
        return (((("flate: read error at offset " : go.GoString) + go._internal.strconv.Strconv_formatint.formatInt((@:checkr _e ?? throw "null pointer dereference").offset, (10 : go.GoInt))?.__copy__() : go.GoString) + (": " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").err.error()?.__copy__() : go.GoString)?.__copy__();
    }
}
