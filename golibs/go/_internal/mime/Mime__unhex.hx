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
function _unhex(_c:go.GoUInt8):go.GoUInt8 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L401"
        if ((((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L403"
            return (_c - (48 : go.GoUInt8) : go.GoUInt8);
        } else if ((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (102 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L405"
            return ((_c - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8);
        } else if ((((65 : go.GoUInt8) <= _c : Bool) && (_c <= (70 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L407"
            return ((_c - (65 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L409"
        return (0 : go.GoUInt8);
    }
