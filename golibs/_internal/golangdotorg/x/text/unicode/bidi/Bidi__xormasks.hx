package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
var _xorMasks : go.Slice<go.GoInt32> = (new go.Slice<go.GoInt32>(8, 8, ...[(0 : go.GoInt32), (1 : go.GoInt32), (6 : go.GoInt32), (7 : go.GoInt32), (3 : go.GoInt32), (15 : go.GoInt32), (29 : go.GoInt32), (63 : go.GoInt32)]).__setNumber32__() : go.Slice<go.GoInt32>);
