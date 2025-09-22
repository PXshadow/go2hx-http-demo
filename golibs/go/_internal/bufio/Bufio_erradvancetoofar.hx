package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
var errAdvanceTooFar : go.Error = go._internal.errors.Errors_new_.new_(("bufio.Scanner: SplitFunc returns advance count beyond input" : go.GoString));
