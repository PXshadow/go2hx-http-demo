package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:follow @:using(go._internal.compress.flate.Flate_writeerror_static_extension.WriteError_static_extension) @:using(go._internal.compress.flate.Flate_writeerrorpointer_static_extension.WriteErrorPointer_static_extension) typedef WriteErrorPointer = go.Pointer<go._internal.compress.flate.Flate_writeerror.WriteError>;
