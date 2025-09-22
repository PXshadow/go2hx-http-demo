package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep class Resetter_static_extension {
    @:interfacetypeffun
    static public function reset(t:go._internal.compress.flate.Flate_resetter.Resetter, _r:go._internal.io.Io_reader.Reader, _dict:go.Slice<go.GoUInt8>):go.Error return t.reset(_r, _dict);
}
