package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _calculateOrdering(_levels:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>, _runes:go.Slice<go.GoInt32>):_internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering {
        var _curDir:_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction = ((0 : go.GoInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction);
        var _prevDir = (3 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction);
        var _prevI = (0 : go.GoInt);
        var _o = (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L190"
        if (_levels != null) for (_i => _lvl in _levels) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L191"
            if ((_lvl % (2 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) == ((0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level))) {
                _curDir = (0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction);
            } else {
                _curDir = (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L196"
            if (_curDir != (_prevDir)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L197"
                if ((_i > (0 : go.GoInt) : Bool)) {
                    _o._runes = (_o._runes.__append__((_runes.__slice__(_prevI, _i) : go.Slice<go.GoInt32>)) : go.Slice<go.Slice<go.GoInt32>>);
                    _o._directions = (_o._directions.__append__(_prevDir) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction>);
                    _o._startpos = (_o._startpos.__append__(_prevI) : go.Slice<go.GoInt>);
                };
                _prevI = _i;
                _prevDir = _curDir;
            };
        };
        _o._runes = (_o._runes.__append__((_runes.__slice__(_prevI) : go.Slice<go.GoInt32>)) : go.Slice<go.Slice<go.GoInt32>>);
        _o._directions = (_o._directions.__append__(_prevDir) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction>);
        _o._startpos = (_o._startpos.__append__(_prevI) : go.Slice<go.GoInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L209"
        return _o?.__copy__();
    }
