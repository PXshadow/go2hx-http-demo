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
function _isTokenChar(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/grammar.go#L22"
        return (((_r > (32 : go.GoInt32) : Bool) && (_r < (127 : go.GoInt32) : Bool) : Bool) && !go._internal.mime.Mime__istspecial._isTSpecial(_r) : Bool);
    }
