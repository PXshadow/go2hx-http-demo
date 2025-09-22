package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function canonicalMIMEHeaderKey(_s:go.GoString):go.GoString {
        var _upper = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L635"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L637"
                if (!go._internal.net.textproto.Textproto__validheaderfieldbyte._validHeaderFieldByte(_c)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L638"
                    return _s.__copy__();
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L640"
                if (((_upper && ((97 : go.GoUInt8) <= _c : Bool) : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool)) {
                    {
                        var __tmp__ = go._internal.net.textproto.Textproto__canonicalmimeheaderkey._canonicalMIMEHeaderKey((_s : go.Slice<go.GoUInt8>));
                        _s = @:tmpset0 __tmp__._0.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L642"
                    return _s.__copy__();
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L644"
                if (((!_upper && ((65 : go.GoUInt8) <= _c : Bool) : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool)) {
                    {
                        var __tmp__ = go._internal.net.textproto.Textproto__canonicalmimeheaderkey._canonicalMIMEHeaderKey((_s : go.Slice<go.GoUInt8>));
                        _s = @:tmpset0 __tmp__._0.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L646"
                    return _s.__copy__();
                };
_upper = _c == ((45 : go.GoUInt8));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L650"
        return _s?.__copy__();
    }
