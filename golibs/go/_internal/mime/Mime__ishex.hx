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
function _ishex(_c:go.GoUInt8):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L389"
        if ((((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L391"
            return true;
        } else if ((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (102 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L393"
            return true;
        } else if ((((65 : go.GoUInt8) <= _c : Bool) && (_c <= (70 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L395"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L397"
        return false;
    }
