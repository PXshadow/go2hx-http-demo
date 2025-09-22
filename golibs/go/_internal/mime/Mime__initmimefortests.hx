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
function _initMimeForTests():go.GoMap<go.GoString, go.GoString> {
        go._internal.mime.Mime__mimeglobs._mimeGlobs = (new go.Slice<go.GoString>(1, 1, ...[(go.Go.str() : go.GoString)?.__copy__()]).__setString__() : go.Slice<go.GoString>);
        go._internal.mime.Mime__typefiles._typeFiles = (new go.Slice<go.GoString>(1, 1, ...[("testdata/test.types" : go.GoString)]).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L121"
        return ({
            final x = new go.GoMap.GoStringMap<go.GoString>();
            x.__defaultValue__ = () -> ("" : go.GoString);
            x.set((".T1" : go.GoString), ("application/test" : go.GoString));
x.set((".t2" : go.GoString), ("text/test; charset=utf-8" : go.GoString));
x.set((".png" : go.GoString), ("image/png" : go.GoString));
            x;
        } : go.GoMap<go.GoString, go.GoString>);
    }
