package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _computeMultilineReordering(_levels:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>, _linebreaks:go.Slice<go.GoInt>):go.Slice<go.GoInt> {
        var _result = (new go.Slice<go.GoInt>((_levels.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt>);
        var _start = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L929"
        if (_linebreaks != null) for (__0 => _limit in _linebreaks) {
            var _tempLevels = (new go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>((_limit - _start : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L931"
            _tempLevels.__copyTo__((_levels.__slice__(_start) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L933"
            if (_internal.golangdotorg.x.text.unicode.bidi.Bidi__computereordering._computeReordering(_tempLevels) != null) for (_j => _order in _internal.golangdotorg.x.text.unicode.bidi.Bidi__computereordering._computeReordering(_tempLevels)) {
                _result[(_start + _j : go.GoInt)] = (_order + _start : go.GoInt);
            };
            _start = _limit;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L938"
        return _result;
    }
