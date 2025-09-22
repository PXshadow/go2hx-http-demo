package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
var _offsetBase : go.Slice<go.GoUInt32> = (new go.Slice<go.GoUInt32>(30, 30, ...[
(0u32 : go.GoUInt32),
(1u32 : go.GoUInt32),
(2u32 : go.GoUInt32),
(3u32 : go.GoUInt32),
(4u32 : go.GoUInt32),
(6u32 : go.GoUInt32),
(8u32 : go.GoUInt32),
(12u32 : go.GoUInt32),
(16u32 : go.GoUInt32),
(24u32 : go.GoUInt32),
(32u32 : go.GoUInt32),
(48u32 : go.GoUInt32),
(64u32 : go.GoUInt32),
(96u32 : go.GoUInt32),
(128u32 : go.GoUInt32),
(192u32 : go.GoUInt32),
(256u32 : go.GoUInt32),
(384u32 : go.GoUInt32),
(512u32 : go.GoUInt32),
(768u32 : go.GoUInt32),
(1024u32 : go.GoUInt32),
(1536u32 : go.GoUInt32),
(2048u32 : go.GoUInt32),
(3072u32 : go.GoUInt32),
(4096u32 : go.GoUInt32),
(6144u32 : go.GoUInt32),
(8192u32 : go.GoUInt32),
(12288u32 : go.GoUInt32),
(16384u32 : go.GoUInt32),
(24576u32 : go.GoUInt32)]).__setNumber32__() : go.Slice<go.GoUInt32>);
