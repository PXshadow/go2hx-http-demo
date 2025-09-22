package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function trimString(_s:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L125"
        while ((((_s.length) > (0 : go.GoInt) : Bool) && go._internal.net.textproto.Textproto__isasciispace._isASCIISpace(_s[(0 : go.GoInt)]) : Bool)) {
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L128"
        while ((((_s.length) > (0 : go.GoInt) : Bool) && go._internal.net.textproto.Textproto__isasciispace._isASCIISpace(_s[((_s.length) - (1 : go.GoInt) : go.GoInt)]) : Bool)) {
            _s = (_s.__slice__(0, ((_s.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L131"
        return _s?.__copy__();
    }
