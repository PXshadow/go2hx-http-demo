package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _validUserinfo(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1224"
        if (_s != null) for (__0 => _r in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1225"
            if ((((65 : go.GoInt32) <= _r : Bool) && (_r <= (90 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1226"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1228"
            if ((((97 : go.GoInt32) <= _r : Bool) && (_r <= (122 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1229"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1231"
            if ((((48 : go.GoInt32) <= _r : Bool) && (_r <= (57 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1232"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1234"
            {
                final __value__ = _r;
                if (__value__ == ((45 : go.GoInt32)) || __value__ == ((46 : go.GoInt32)) || __value__ == ((95 : go.GoInt32)) || __value__ == ((58 : go.GoInt32)) || __value__ == ((126 : go.GoInt32)) || __value__ == ((33 : go.GoInt32)) || __value__ == ((36 : go.GoInt32)) || __value__ == ((38 : go.GoInt32)) || __value__ == ((39 : go.GoInt32)) || __value__ == ((40 : go.GoInt32)) || __value__ == ((41 : go.GoInt32)) || __value__ == ((42 : go.GoInt32)) || __value__ == ((43 : go.GoInt32)) || __value__ == ((44 : go.GoInt32)) || __value__ == ((59 : go.GoInt32)) || __value__ == ((61 : go.GoInt32)) || __value__ == ((37 : go.GoInt32)) || __value__ == ((64 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1237"
                    continue;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1239"
                    return false;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1242"
        return true;
    }
