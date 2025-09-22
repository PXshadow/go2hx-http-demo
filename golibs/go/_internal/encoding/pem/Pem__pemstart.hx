package go._internal.encoding.pem;
import go._internal.bytes.Bytes;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
var _pemStart : go.Slice<go.GoUInt8> = ((("\n-----BEGIN " : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>);
