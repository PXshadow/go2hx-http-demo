package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _maxLevel(_a:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level, _b:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level):_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L431"
        if ((_a > _b : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L432"
            return _a;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L434"
        return _b;
    }
