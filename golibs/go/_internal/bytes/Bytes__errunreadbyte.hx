package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
var _errUnreadByte : go.Error = go._internal.errors.Errors_new_.new_(("bytes.Buffer: UnreadByte: previous operation was not a successful read" : go.GoString));
