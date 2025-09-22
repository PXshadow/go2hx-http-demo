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
function _initMime():Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L84"
        {
            var _fn = (go._internal.mime.Mime__testinitmime._testInitMime : () -> Void);
            if (_fn != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L85"
                _fn();
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L87"
                go._internal.mime.Mime__setmimetypes._setMimeTypes(go._internal.mime.Mime__builtintypeslower._builtinTypesLower, go._internal.mime.Mime__builtintypeslower._builtinTypesLower);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L88"
                go._internal.mime.Mime__osinitmime._osInitMime();
            };
        };
    }
