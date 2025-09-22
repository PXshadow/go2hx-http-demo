package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
var errBadPattern : go.Error = go._internal.errors.Errors_new_.new_(("syntax error in pattern" : go.GoString));
