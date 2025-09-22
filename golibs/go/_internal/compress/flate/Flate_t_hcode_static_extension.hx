package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_hcode_asInterface) class T_hcode_static_extension {
    @:keep
    @:tdfield
    static public function _set( _h:go.Ref<go._internal.compress.flate.Flate_t_hcode.T_hcode>, _code:go.GoUInt16, _length:go.GoUInt16):Void {
        @:recv var _h:go.Ref<go._internal.compress.flate.Flate_t_hcode.T_hcode> = _h;
        (@:checkr _h ?? throw "null pointer dereference")._len = _length;
        (@:checkr _h ?? throw "null pointer dereference")._code = _code;
    }
}
