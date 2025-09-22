package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _stringContainsCTLByte(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1247"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _b = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1249"
                if (((_b < (32 : go.GoUInt8) : Bool) || (_b == (127 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1250"
                    return true;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1253"
        return false;
    }
