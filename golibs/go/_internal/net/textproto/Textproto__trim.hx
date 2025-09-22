package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function _trim(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L99"
        while (((_i < (_s.length) : Bool) && (((_s[(_i : go.GoInt)] == (32 : go.GoUInt8)) || (_s[(_i : go.GoInt)] == (9 : go.GoUInt8)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L100"
            _i++;
        };
        var _n = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L103"
        while (((_n > _i : Bool) && (((_s[(_n - (1 : go.GoInt) : go.GoInt)] == (32 : go.GoUInt8)) || (_s[(_n - (1 : go.GoInt) : go.GoInt)] == (9 : go.GoUInt8)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L104"
            _n--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L106"
        return (_s.__slice__(_i, _n) : go.Slice<go.GoUInt8>);
    }
