package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
var _pow5tab : go.GoArray<go.GoUInt64> = (new go.GoArray<go.GoUInt64>(28, 28, ...[
(1i64 : go.GoUInt64),
(5i64 : go.GoUInt64),
(25i64 : go.GoUInt64),
(125i64 : go.GoUInt64),
(625i64 : go.GoUInt64),
(3125i64 : go.GoUInt64),
(15625i64 : go.GoUInt64),
(78125i64 : go.GoUInt64),
(390625i64 : go.GoUInt64),
(1953125i64 : go.GoUInt64),
(9765625i64 : go.GoUInt64),
(48828125i64 : go.GoUInt64),
(244140625i64 : go.GoUInt64),
(1220703125i64 : go.GoUInt64),
(6103515625i64 : go.GoUInt64),
(30517578125i64 : go.GoUInt64),
(152587890625i64 : go.GoUInt64),
(762939453125i64 : go.GoUInt64),
(3814697265625i64 : go.GoUInt64),
(19073486328125i64 : go.GoUInt64),
(95367431640625i64 : go.GoUInt64),
(476837158203125i64 : go.GoUInt64),
(2384185791015625i64 : go.GoUInt64),
(11920928955078125i64 : go.GoUInt64),
(59604644775390625i64 : go.GoUInt64),
(298023223876953125i64 : go.GoUInt64),
(1490116119384765625i64 : go.GoUInt64),
(7450580596923828125i64 : go.GoUInt64)]).__setNumber64__() : go.GoArray<go.GoUInt64>);
