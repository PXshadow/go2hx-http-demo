package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _ishex(_c:go.GoUInt8):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L49"
        if ((((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L51"
            return true;
        } else if ((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (102 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L53"
            return true;
        } else if ((((65 : go.GoUInt8) <= _c : Bool) && (_c <= (70 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L55"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L57"
        return false;
    }
