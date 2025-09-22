package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function trimBytes(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L136"
        while ((((_b.length) > (0 : go.GoInt) : Bool) && go._internal.net.textproto.Textproto__isasciispace._isASCIISpace(_b[(0 : go.GoInt)]) : Bool)) {
            _b = (_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L139"
        while ((((_b.length) > (0 : go.GoInt) : Bool) && go._internal.net.textproto.Textproto__isasciispace._isASCIISpace(_b[((_b.length) - (1 : go.GoInt) : go.GoInt)]) : Bool)) {
            _b = (_b.__slice__(0, ((_b.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L142"
        return _b;
    }
