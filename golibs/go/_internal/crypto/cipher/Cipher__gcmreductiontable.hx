package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
var _gcmReductionTable : go.Slice<go.GoUInt16> = (new go.Slice<go.GoUInt16>(16, 16, ...[
(0 : go.GoUInt16),
(7200 : go.GoUInt16),
(14400 : go.GoUInt16),
(9312 : go.GoUInt16),
(28800 : go.GoUInt16),
(27808 : go.GoUInt16),
(18624 : go.GoUInt16),
(21728 : go.GoUInt16),
(57600 : go.GoUInt16),
(64800 : go.GoUInt16),
(55616 : go.GoUInt16),
(50528 : go.GoUInt16),
(37248 : go.GoUInt16),
(36256 : go.GoUInt16),
(43456 : go.GoUInt16),
(46560 : go.GoUInt16)]).__setNumber32__() : go.Slice<go.GoUInt16>);
