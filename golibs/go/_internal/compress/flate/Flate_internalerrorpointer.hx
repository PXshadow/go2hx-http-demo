package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:follow @:using(go._internal.compress.flate.Flate_internalerror_static_extension.InternalError_static_extension) @:using(go._internal.compress.flate.Flate_internalerrorpointer_static_extension.InternalErrorPointer_static_extension) typedef InternalErrorPointer = go.Pointer<go._internal.compress.flate.Flate_internalerror.InternalError>;
