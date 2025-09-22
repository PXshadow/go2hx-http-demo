package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _unhex(_c:go.GoUInt8):go.GoUInt8 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L61"
        if ((((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L63"
            return (_c - (48 : go.GoUInt8) : go.GoUInt8);
        } else if ((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (102 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L65"
            return ((_c - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8);
        } else if ((((65 : go.GoUInt8) <= _c : Bool) && (_c <= (70 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L67"
            return ((_c - (65 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L69"
        return (0 : go.GoUInt8);
    }
