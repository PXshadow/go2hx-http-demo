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
function addExtensionType(_ext:go.GoString, _typ:go.GoString):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L168"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_ext?.__copy__(), ("." : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L169"
            return go._internal.fmt.Fmt_errorf.errorf(("mime: extension %q missing leading dot" : go.GoString), new go.AnyInterface(_ext, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L171"
        go._internal.mime.Mime__once._once.do_(go._internal.mime.Mime__initmime._initMime);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L172"
        return go._internal.mime.Mime__setextensiontype._setExtensionType(_ext?.__copy__(), _typ?.__copy__());
    }
