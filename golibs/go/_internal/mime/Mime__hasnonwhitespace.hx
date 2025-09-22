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
function _hasNonWhitespace(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L349"
        if (_s != null) for (__0 => _b in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L350"
            {
                final __value__ = _b;
                if (__value__ == ((32 : go.GoInt32)) || __value__ == ((9 : go.GoInt32)) || __value__ == ((10 : go.GoInt32)) || __value__ == ((13 : go.GoInt32))) {} else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L355"
                    return true;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L358"
        return false;
    }
