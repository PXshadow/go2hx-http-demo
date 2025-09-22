package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _setTypes(_types:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>, _newType:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L666"
        if (_types != null) for (_i => _ in _types) {
            _types[(_i : go.GoInt)] = _newType;
        };
    }
