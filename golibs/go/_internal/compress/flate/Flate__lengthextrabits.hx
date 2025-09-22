package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
var _lengthExtraBits : go.Slice<go.GoInt8> = (new go.Slice<go.GoInt8>(29, 29, ...[
(0 : go.GoInt8),
(0 : go.GoInt8),
(0 : go.GoInt8),
(0 : go.GoInt8),
(0 : go.GoInt8),
(0 : go.GoInt8),
(0 : go.GoInt8),
(0 : go.GoInt8),
(1 : go.GoInt8),
(1 : go.GoInt8),
(1 : go.GoInt8),
(1 : go.GoInt8),
(2 : go.GoInt8),
(2 : go.GoInt8),
(2 : go.GoInt8),
(2 : go.GoInt8),
(3 : go.GoInt8),
(3 : go.GoInt8),
(3 : go.GoInt8),
(3 : go.GoInt8),
(4 : go.GoInt8),
(4 : go.GoInt8),
(4 : go.GoInt8),
(4 : go.GoInt8),
(5 : go.GoInt8),
(5 : go.GoInt8),
(5 : go.GoInt8),
(5 : go.GoInt8),
(0 : go.GoInt8)]).__setNumber32__() : go.Slice<go.GoInt8>);
