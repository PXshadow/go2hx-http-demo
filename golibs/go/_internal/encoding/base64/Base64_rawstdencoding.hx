package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
var rawStdEncoding : go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> = (@:checkr go._internal.encoding.base64.Base64_stdencoding.stdEncoding ?? throw "null pointer dereference").withPadding((-1 : go.GoInt32));
