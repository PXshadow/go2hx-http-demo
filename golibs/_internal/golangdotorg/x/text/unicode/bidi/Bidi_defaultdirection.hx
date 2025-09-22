package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function defaultDirection(_d:_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction):_internal.golangdotorg.x.text.unicode.bidi.Bidi_option.Option {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L70"
        return function(_opts:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_options.T_options>):Void {
            (@:checkr _opts ?? throw "null pointer dereference")._defaultDirection = _d;
        };
    }
