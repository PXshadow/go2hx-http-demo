package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:follow @:using(go._internal.compress.flate.Flate_writer_static_extension.Writer_static_extension) @:using(go._internal.compress.flate.Flate_writerpointer_static_extension.WriterPointer_static_extension) typedef WriterPointer = go.Pointer<go._internal.compress.flate.Flate_writer.Writer>;
