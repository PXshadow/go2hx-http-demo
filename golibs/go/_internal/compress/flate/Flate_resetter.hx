package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:interface typedef Resetter = go.StructType & {
    /**
        * Reset discards any buffered data and resets the Resetter as if it was
        * newly initialized with the given reader.
        
        
    **/
    @:interfacetypeffun
    public dynamic function reset(_r:go._internal.io.Io_reader.Reader, _dict:go.Slice<go.GoUInt8>):go.Error;
};
