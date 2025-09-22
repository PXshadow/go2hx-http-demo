package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
var _offsetExtraBits : go.Slice<go.GoInt8> = (new go.Slice<go.GoInt8>(30, 30, ...[
(0 : go.GoInt8),
(0 : go.GoInt8),
(0 : go.GoInt8),
(0 : go.GoInt8),
(1 : go.GoInt8),
(1 : go.GoInt8),
(2 : go.GoInt8),
(2 : go.GoInt8),
(3 : go.GoInt8),
(3 : go.GoInt8),
(4 : go.GoInt8),
(4 : go.GoInt8),
(5 : go.GoInt8),
(5 : go.GoInt8),
(6 : go.GoInt8),
(6 : go.GoInt8),
(7 : go.GoInt8),
(7 : go.GoInt8),
(8 : go.GoInt8),
(8 : go.GoInt8),
(9 : go.GoInt8),
(9 : go.GoInt8),
(10 : go.GoInt8),
(10 : go.GoInt8),
(11 : go.GoInt8),
(11 : go.GoInt8),
(12 : go.GoInt8),
(12 : go.GoInt8),
(13 : go.GoInt8),
(13 : go.GoInt8)]).__setNumber32__() : go.Slice<go.GoInt8>);
