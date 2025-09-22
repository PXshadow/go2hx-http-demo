package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function _validHeaderFieldByte(_c:go.GoUInt8):Bool {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L687"
        return ((((((1i64 : go.GoUInt64) << _c : go.GoUInt64)) & (288068722172624896i64 : go.GoUInt64) : go.GoUInt64) | ((((1i64 : go.GoUInt64) << ((_c - (64 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt64)) & (6341068274398134270i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64)) != ((0i64 : go.GoUInt64));
    }
