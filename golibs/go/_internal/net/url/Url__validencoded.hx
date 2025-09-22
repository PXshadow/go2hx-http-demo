package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _validEncoded(_s:go.GoString, _mode:go._internal.net.url.Url_t_encoding.T_encoding):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L714"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L720"
                {
                    final __value__ = _s[(_i : go.GoInt)];
                    if (__value__ == ((33 : go.GoUInt8)) || __value__ == ((36 : go.GoUInt8)) || __value__ == ((38 : go.GoUInt8)) || __value__ == ((39 : go.GoUInt8)) || __value__ == ((40 : go.GoUInt8)) || __value__ == ((41 : go.GoUInt8)) || __value__ == ((42 : go.GoUInt8)) || __value__ == ((43 : go.GoUInt8)) || __value__ == ((44 : go.GoUInt8)) || __value__ == ((59 : go.GoUInt8)) || __value__ == ((61 : go.GoUInt8)) || __value__ == ((58 : go.GoUInt8)) || __value__ == ((64 : go.GoUInt8))) {} else if (__value__ == ((91 : go.GoUInt8)) || __value__ == ((93 : go.GoUInt8))) {} else if (__value__ == ((37 : go.GoUInt8))) {} else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L728"
                        if (go._internal.net.url.Url__shouldescape._shouldEscape(_s[(_i : go.GoInt)], _mode)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L729"
                            return false;
                        };
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L733"
        return true;
    }
