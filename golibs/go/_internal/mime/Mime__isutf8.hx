package go._internal.mime;
import go._internal.errors.Errors;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.sort.Sort;
import go._internal.unicode.Unicode;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function _isUTF8(_charset:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L181"
        return go._internal.strings.Strings_equalfold.equalFold(_charset?.__copy__(), ("UTF-8" : go.GoString));
    }
