package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
var _feistelBox : go.GoArray<go.GoArray<go.GoUInt32>> = new go.GoArray<go.GoArray<go.GoUInt32>>(8, 8, ...[for (i in 0 ... (8 > 8 ? 8 : 8 : go.GoInt).toBasic()) new go.GoArray<go.GoUInt32>(64, 64).__setNumber32__()]);
