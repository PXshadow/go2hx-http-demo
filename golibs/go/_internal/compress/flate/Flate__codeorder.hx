package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
var _codeOrder : go.GoArray<go.GoInt> = (new go.GoArray<go.GoInt>(19, 19, ...[
(16 : go.GoInt),
(17 : go.GoInt),
(18 : go.GoInt),
(0 : go.GoInt),
(8 : go.GoInt),
(7 : go.GoInt),
(9 : go.GoInt),
(6 : go.GoInt),
(10 : go.GoInt),
(5 : go.GoInt),
(11 : go.GoInt),
(4 : go.GoInt),
(12 : go.GoInt),
(3 : go.GoInt),
(13 : go.GoInt),
(2 : go.GoInt),
(14 : go.GoInt),
(1 : go.GoInt),
(15 : go.GoInt)]).__setNumber32__() : go.GoArray<go.GoInt>);
