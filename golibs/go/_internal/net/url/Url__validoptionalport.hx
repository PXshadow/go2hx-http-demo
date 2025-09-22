package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _validOptionalPort(_port:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L773"
        if (_port == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L774"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L776"
        if (_port[(0 : go.GoInt)] != ((58 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L777"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L779"
        if ((_port.__slice__((1 : go.GoInt)) : go.GoString) != null) for (__0 => _b in (_port.__slice__((1 : go.GoInt)) : go.GoString)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L780"
            if (((_b < (48 : go.GoInt32) : Bool) || (_b > (57 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L781"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L784"
        return true;
    }
