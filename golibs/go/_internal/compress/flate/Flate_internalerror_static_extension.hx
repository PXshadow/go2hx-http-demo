package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.InternalError_asInterface) class InternalError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.compress.flate.Flate_internalerror.InternalError):go.GoString {
        @:recv var _e:go._internal.compress.flate.Flate_internalerror.InternalError = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L42"
        return (("flate: internal error: " : go.GoString) + (_e : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
}
