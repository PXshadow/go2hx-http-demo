package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _ascii(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L764"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L765"
                if ((_s[(_i : go.GoInt)] >= (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L766"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L769"
        return true;
    }
