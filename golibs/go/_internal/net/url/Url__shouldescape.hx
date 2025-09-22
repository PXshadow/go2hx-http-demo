package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _shouldEscape(_c:go.GoUInt8, _mode:go._internal.net.url.Url_t_encoding.T_encoding):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L103"
        if ((((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool) || (((65 : go.GoUInt8) <= _c : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool) : Bool) || (((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L104"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L107"
        if (((_mode == (3 : go._internal.net.url.Url_t_encoding.T_encoding)) || (_mode == (4 : go._internal.net.url.Url_t_encoding.T_encoding)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L117"
            {
                final __value__ = _c;
                if (__value__ == ((33 : go.GoUInt8)) || __value__ == ((36 : go.GoUInt8)) || __value__ == ((38 : go.GoUInt8)) || __value__ == ((39 : go.GoUInt8)) || __value__ == ((40 : go.GoUInt8)) || __value__ == ((41 : go.GoUInt8)) || __value__ == ((42 : go.GoUInt8)) || __value__ == ((43 : go.GoUInt8)) || __value__ == ((44 : go.GoUInt8)) || __value__ == ((59 : go.GoUInt8)) || __value__ == ((61 : go.GoUInt8)) || __value__ == ((58 : go.GoUInt8)) || __value__ == ((91 : go.GoUInt8)) || __value__ == ((93 : go.GoUInt8)) || __value__ == ((60 : go.GoUInt8)) || __value__ == ((62 : go.GoUInt8)) || __value__ == ((34 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L119"
                    return false;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L123"
        {
            final __value__ = _c;
            if (__value__ == ((45 : go.GoUInt8)) || __value__ == ((95 : go.GoUInt8)) || __value__ == ((46 : go.GoUInt8)) || __value__ == ((126 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L125"
                return false;
            } else if (__value__ == ((36 : go.GoUInt8)) || __value__ == ((38 : go.GoUInt8)) || __value__ == ((43 : go.GoUInt8)) || __value__ == ((44 : go.GoUInt8)) || __value__ == ((47 : go.GoUInt8)) || __value__ == ((58 : go.GoUInt8)) || __value__ == ((59 : go.GoUInt8)) || __value__ == ((61 : go.GoUInt8)) || __value__ == ((63 : go.GoUInt8)) || __value__ == ((64 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L130"
                {
                    final __value__ = _mode;
                    if (__value__ == ((1 : go._internal.net.url.Url_t_encoding.T_encoding))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L136"
                        return _c == ((63 : go.GoUInt8));
                    } else if (__value__ == ((2 : go._internal.net.url.Url_t_encoding.T_encoding))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L141"
                        return (((_c == ((47 : go.GoUInt8)) || _c == ((59 : go.GoUInt8)) : Bool) || _c == ((44 : go.GoUInt8)) : Bool) || (_c == (63 : go.GoUInt8)) : Bool);
                    } else if (__value__ == ((5 : go._internal.net.url.Url_t_encoding.T_encoding))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L148"
                        return (((_c == ((64 : go.GoUInt8)) || _c == ((47 : go.GoUInt8)) : Bool) || _c == ((63 : go.GoUInt8)) : Bool) || (_c == (58 : go.GoUInt8)) : Bool);
                    } else if (__value__ == ((6 : go._internal.net.url.Url_t_encoding.T_encoding))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L152"
                        return true;
                    } else if (__value__ == ((7 : go._internal.net.url.Url_t_encoding.T_encoding))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L157"
                        return false;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L161"
        if (_mode == ((7 : go._internal.net.url.Url_t_encoding.T_encoding))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L168"
            {
                final __value__ = _c;
                if (__value__ == ((33 : go.GoUInt8)) || __value__ == ((40 : go.GoUInt8)) || __value__ == ((41 : go.GoUInt8)) || __value__ == ((42 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L170"
                    return false;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L175"
        return true;
    }
