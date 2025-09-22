package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _apply(_o:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_options.T_options>, _opts:go.Slice<_internal.golangdotorg.x.net.idna.Idna_option.Option>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L206"
        if (_opts != null) for (__0 => _f in _opts) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L207"
            _f(_o);
        };
    }
