package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
function _computeReordering(_levels:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>):go.Slice<go.GoInt> {
        var _result = (new go.Slice<go.GoInt>((_levels.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L947"
        if (_result != null) for (_i => _ in _result) {
            _result[(_i : go.GoInt)] = _i;
        };
        var _highestLevel = ((0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
        var _lowestOddLevel = ((127 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L956"
        if (_levels != null) for (__0 => _level in _levels) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L957"
            if ((_level > _highestLevel : Bool)) {
                _highestLevel = _level;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L960"
            if ((((_level & (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) != (0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) && (_level < _lowestOddLevel : Bool) : Bool)) {
                _lowestOddLevel = _level;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L965"
        {
            var _level = (_highestLevel : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
            while ((_level >= _lowestOddLevel : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L966"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < (_levels.length) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L967"
                        if ((_levels[(_i : go.GoInt)] >= _level : Bool)) {
                            var _start = (_i : go.GoInt);
                            var _limit = (_i + (1 : go.GoInt) : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L971"
                            while (((_limit < (_levels.length) : Bool) && (_levels[(_limit : go.GoInt)] >= _level : Bool) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L972"
                                _limit++;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L975"
                            {
                                var __tv0 = (_start : go.GoInt), __tv1 = (_limit - (1 : go.GoInt) : go.GoInt);
var _k = __tv1, _j = __tv0;
                                while ((_j < _k : Bool)) {
                                    {
                                        final __tmp__0 = _result[(_k : go.GoInt)];
                                        final __tmp__1 = _result[(_j : go.GoInt)];
                                        final __tmp__2 = _result;
                                        final __tmp__3 = (_j : go.GoInt);
                                        final __tmp__4 = _result;
                                        final __tmp__5 = (_k : go.GoInt);
                                        __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
                                        __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
                                    };
                                    {
                                        final __tmp__0 = (_j + (1 : go.GoInt) : go.GoInt);
                                        final __tmp__1 = (_k - (1 : go.GoInt) : go.GoInt);
                                        _j = @:binopAssign __tmp__0;
                                        _k = @:binopAssign __tmp__1;
                                    };
                                };
                            };
                            _i = _limit;
                        };
                        _i++;
                    };
                };
                _level--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L984"
        return _result;
    }
