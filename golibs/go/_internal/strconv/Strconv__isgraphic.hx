package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
var _isGraphic : go.Slice<go.GoUInt16> = (new go.Slice<go.GoUInt16>(16, 16, ...[
(160 : go.GoUInt16),
(5760 : go.GoUInt16),
(8192 : go.GoUInt16),
(8193 : go.GoUInt16),
(8194 : go.GoUInt16),
(8195 : go.GoUInt16),
(8196 : go.GoUInt16),
(8197 : go.GoUInt16),
(8198 : go.GoUInt16),
(8199 : go.GoUInt16),
(8200 : go.GoUInt16),
(8201 : go.GoUInt16),
(8202 : go.GoUInt16),
(8239 : go.GoUInt16),
(8287 : go.GoUInt16),
(12288 : go.GoUInt16)]).__setNumber32__() : go.Slice<go.GoUInt16>);
