package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function _isASCIILetter(_b:go.GoUInt8):Bool {
        _b = (_b | ((32 : go.GoUInt8)) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L151"
        return (((97 : go.GoUInt8) <= _b : Bool) && (_b <= (122 : go.GoUInt8) : Bool) : Bool);
    }
