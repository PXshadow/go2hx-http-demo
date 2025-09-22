package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _trimRightByte(_s:go.GoString, _c:go.GoUInt8):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L975"
        while ((((_s.length) > (0 : go.GoInt) : Bool) && (_s[((_s.length) - (1 : go.GoInt) : go.GoInt)] == _c) : Bool)) {
            _s = (_s.__slice__(0, ((_s.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L978"
        return _s?.__copy__();
    }
