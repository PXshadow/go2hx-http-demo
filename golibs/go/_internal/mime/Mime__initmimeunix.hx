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
function _initMimeUnix():Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L106"
        if (go._internal.mime.Mime__mimeglobs._mimeGlobs != null) for (__0 => _filename in go._internal.mime.Mime__mimeglobs._mimeGlobs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L107"
            {
                var _err = (go._internal.mime.Mime__loadmimeglobsfile._loadMimeGlobsFile(_filename?.__copy__()) : go.Error);
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L108"
                    return;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L113"
        if (go._internal.mime.Mime__typefiles._typeFiles != null) for (__1 => _filename in go._internal.mime.Mime__typefiles._typeFiles) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L114"
            go._internal.mime.Mime__loadmimefile._loadMimeFile(_filename?.__copy__());
        };
    }
