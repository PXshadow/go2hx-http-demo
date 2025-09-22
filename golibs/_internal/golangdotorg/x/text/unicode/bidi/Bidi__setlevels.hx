package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _setLevels(_levels:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>, _newLevel:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L660"
        if (_levels != null) for (_i => _ in _levels) {
            _levels[(_i : go.GoInt)] = _newLevel;
        };
    }
