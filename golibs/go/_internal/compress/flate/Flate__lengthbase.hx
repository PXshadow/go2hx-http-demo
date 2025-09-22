package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
var _lengthBase : go.Slice<go.GoUInt32> = (new go.Slice<go.GoUInt32>(29, 29, ...[
(0u32 : go.GoUInt32),
(1u32 : go.GoUInt32),
(2u32 : go.GoUInt32),
(3u32 : go.GoUInt32),
(4u32 : go.GoUInt32),
(5u32 : go.GoUInt32),
(6u32 : go.GoUInt32),
(7u32 : go.GoUInt32),
(8u32 : go.GoUInt32),
(10u32 : go.GoUInt32),
(12u32 : go.GoUInt32),
(14u32 : go.GoUInt32),
(16u32 : go.GoUInt32),
(20u32 : go.GoUInt32),
(24u32 : go.GoUInt32),
(28u32 : go.GoUInt32),
(32u32 : go.GoUInt32),
(40u32 : go.GoUInt32),
(48u32 : go.GoUInt32),
(56u32 : go.GoUInt32),
(64u32 : go.GoUInt32),
(80u32 : go.GoUInt32),
(96u32 : go.GoUInt32),
(112u32 : go.GoUInt32),
(128u32 : go.GoUInt32),
(160u32 : go.GoUInt32),
(192u32 : go.GoUInt32),
(224u32 : go.GoUInt32),
(255u32 : go.GoUInt32)]).__setNumber32__() : go.Slice<go.GoUInt32>);
