package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.T_paragraph_asInterface) class T_paragraph_static_extension {
    @:keep
    @:tdfield
    static public function _getReordering( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>, _linebreaks:go.Slice<go.GoInt>):go.Slice<go.GoInt> {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L918"
        _internal.golangdotorg.x.text.unicode.bidi.Bidi__validatelinebreaks._validateLineBreaks(_linebreaks, _p.len());
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L920"
        return _internal.golangdotorg.x.text.unicode.bidi.Bidi__computemultilinereordering._computeMultilineReordering(_p._getLevels(_linebreaks), _linebreaks);
    }
    @:keep
    @:tdfield
    static public function _getLevels( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>, _linebreaks:go.Slice<go.GoInt>):go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level> {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L863"
        _internal.golangdotorg.x.text.unicode.bidi.Bidi__validatelinebreaks._validateLineBreaks(_linebreaks, _p.len());
        var _result = ((null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>).__append__(...((@:checkr _p ?? throw "null pointer dereference")._resultLevels : Array<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>)) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L870"
        if ((@:checkr _p ?? throw "null pointer dereference")._initialTypes != null) for (_i => _t in (@:checkr _p ?? throw "null pointer dereference")._initialTypes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L871"
            if (_t._in((7u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (8u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                _result[(_i : go.GoInt)] = (@:checkr _p ?? throw "null pointer dereference")._embeddingLevel;
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L876"
                {
                    var _j = (_i - (1 : go.GoInt) : go.GoInt);
                    while ((_j >= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L877"
                        if (_internal.golangdotorg.x.text.unicode.bidi.Bidi__iswhitespace._isWhitespace((@:checkr _p ?? throw "null pointer dereference")._initialTypes[(_j : go.GoInt)])) {
                            _result[(_j : go.GoInt)] = (@:checkr _p ?? throw "null pointer dereference")._embeddingLevel;
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L880"
                            break;
                        };
                        _j--;
                    };
                };
            };
        };
        var _start = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L888"
        if (_linebreaks != null) for (__0 => _limit in _linebreaks) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L889"
            {
                var _j = (_limit - (1 : go.GoInt) : go.GoInt);
                while ((_j >= _start : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L890"
                    if (_internal.golangdotorg.x.text.unicode.bidi.Bidi__iswhitespace._isWhitespace((@:checkr _p ?? throw "null pointer dereference")._initialTypes[(_j : go.GoInt)])) {
                        _result[(_j : go.GoInt)] = (@:checkr _p ?? throw "null pointer dereference")._embeddingLevel;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L893"
                        break;
                    };
                    _j--;
                };
            };
            _start = _limit;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L899"
        return _result;
    }
    @:keep
    @:tdfield
    static public function _assignLevelsToCharactersRemovedByX9( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>):Void {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L819"
        if ((@:checkr _p ?? throw "null pointer dereference")._initialTypes != null) for (_i => _t in (@:checkr _p ?? throw "null pointer dereference")._initialTypes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L820"
            if (_t._in((18u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (19u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (16u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (17u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (20u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (11u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                (@:checkr _p ?? throw "null pointer dereference")._resultTypes[(_i : go.GoInt)] = _t;
                (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] = (-1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L829"
        if ((@:checkr _p ?? throw "null pointer dereference")._resultLevels[(0 : go.GoInt)] == ((-1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level))) {
            (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(0 : go.GoInt)] = (@:checkr _p ?? throw "null pointer dereference")._embeddingLevel;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L832"
        {
            var _i = (1 : go.GoInt);
            while ((_i < ((@:checkr _p ?? throw "null pointer dereference")._initialTypes.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L833"
                if ((@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] == ((-1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level))) {
                    (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] = (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i - (1 : go.GoInt) : go.GoInt)];
                };
                _i++;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _determineIsolatingRunSequences( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>):go.Slice<go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>> {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        var _levelRuns = _p._determineLevelRuns();
        var _runForCharacter = (new go.Slice<go.GoInt>((_p.len() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L781"
        if (_levelRuns != null) for (_i => _run in _levelRuns) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L782"
            if (_run != null) for (__0 => _index in _run) {
                _runForCharacter[(_index : go.GoInt)] = _i;
            };
        };
        var _sequences = (new go.Slice<go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>>(0, 0, ...[]) : go.Slice<go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>>);
        var _currentRunSequence:go.Slice<go.GoInt> = (null : go.Slice<go.GoInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L791"
        if (_levelRuns != null) for (__0 => _run in _levelRuns) {
            var _first = (_run[(0 : go.GoInt)] : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L793"
            if ((((@:checkr _p ?? throw "null pointer dereference")._initialTypes[(_first : go.GoInt)] != (24u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || ((@:checkr _p ?? throw "null pointer dereference")._matchingIsolateInitiator[(_first : go.GoInt)] == (-1 : go.GoInt)) : Bool)) {
                _currentRunSequence = (null : go.Slice<go.GoInt>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L796"
                while (true) {
                    _currentRunSequence = (_currentRunSequence.__append__(...(_run : Array<go.GoInt>)) : go.Slice<go.GoInt>);
                    var _last = (_currentRunSequence[((_currentRunSequence.length) - (1 : go.GoInt) : go.GoInt)] : go.GoInt);
                    var _lastT = ((@:checkr _p ?? throw "null pointer dereference")._initialTypes[(_last : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L802"
                    if ((_lastT._in((21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) && ((@:checkr _p ?? throw "null pointer dereference")._matchingPDI[(_last : go.GoInt)] != _p.len()) : Bool)) {
                        _run = _levelRuns[(_runForCharacter[((@:checkr _p ?? throw "null pointer dereference")._matchingPDI[(_last : go.GoInt)] : go.GoInt)] : go.GoInt)];
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L805"
                        break;
                    };
                };
                _sequences = (_sequences.__append__(_p._isolatingRunSequence(_currentRunSequence)) : go.Slice<go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L811"
        return _sequences;
    }
    @:keep
    @:tdfield
    static public function _determineLevelRuns( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>):go.Slice<go.Slice<go.GoInt>> {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        var _run = (new go.Slice<go.GoInt>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoInt>);
        var _allRuns = (new go.Slice<go.Slice<go.GoInt>>(0, 0, ...[]) : go.Slice<go.Slice<go.GoInt>>);
        var _currentLevel = (-1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L754"
        if ((@:checkr _p ?? throw "null pointer dereference")._initialTypes != null) for (_i => _ in (@:checkr _p ?? throw "null pointer dereference")._initialTypes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L755"
            if (!_internal.golangdotorg.x.text.unicode.bidi.Bidi__isremovedbyx9._isRemovedByX9((@:checkr _p ?? throw "null pointer dereference")._initialTypes[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L756"
                if ((@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] != (_currentLevel)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L758"
                    if ((_currentLevel >= (0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : Bool)) {
                        _allRuns = (_allRuns.__append__(_run) : go.Slice<go.Slice<go.GoInt>>);
                        _run = (null : go.Slice<go.GoInt>);
                    };
                    _currentLevel = (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)];
                };
                _run = (_run.__append__(_i) : go.Slice<go.GoInt>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L769"
        if (((_run.length) > (0 : go.GoInt) : Bool)) {
            _allRuns = (_allRuns.__append__(_run) : go.Slice<go.Slice<go.GoInt>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L772"
        return _allRuns;
    }
    @:keep
    @:tdfield
    static public function _isolatingRunSequence( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>, _indexes:go.Slice<go.GoInt>):go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence> {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        var _length = (_indexes.length : go.GoInt);
        var _types = (new go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>((_length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L442"
        if (_indexes != null) for (_i => _x in _indexes) {
            _types[(_i : go.GoInt)] = (@:checkr _p ?? throw "null pointer dereference")._resultTypes[(_x : go.GoInt)];
        };
        var _prevChar = (_indexes[(0 : go.GoInt)] - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L448"
        while (((_prevChar >= (0 : go.GoInt) : Bool) && _internal.golangdotorg.x.text.unicode.bidi.Bidi__isremovedbyx9._isRemovedByX9((@:checkr _p ?? throw "null pointer dereference")._initialTypes[(_prevChar : go.GoInt)]) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L449"
            _prevChar--;
        };
        var _prevLevel = ((@:checkr _p ?? throw "null pointer dereference")._embeddingLevel : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L452"
        if ((_prevChar >= (0 : go.GoInt) : Bool)) {
            _prevLevel = (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_prevChar : go.GoInt)];
        };
        var _succLevel:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level = ((0 : go.GoInt8) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
        var _lastType = (_types[(_length - (1 : go.GoInt) : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L458"
        if (_lastType._in((21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
            _succLevel = (@:checkr _p ?? throw "null pointer dereference")._embeddingLevel;
        } else {
            var _limit = (_indexes[(_length - (1 : go.GoInt) : go.GoInt)] + (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L463"
            while (((_limit < _p.len() : Bool) && _internal.golangdotorg.x.text.unicode.bidi.Bidi__isremovedbyx9._isRemovedByX9((@:checkr _p ?? throw "null pointer dereference")._initialTypes[(_limit : go.GoInt)]) : Bool)) {
                {};
                _limit++;
            };
            _succLevel = (@:checkr _p ?? throw "null pointer dereference")._embeddingLevel;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L467"
            if ((_limit < _p.len() : Bool)) {
                _succLevel = (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_limit : go.GoInt)];
            };
        };
        var _level = ((@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_indexes[(0 : go.GoInt)] : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L472"
        return (go.Go.setRef(({ _p : _p, _indexes : _indexes, _types : _types, _level : _level, _sos : _internal.golangdotorg.x.text.unicode.bidi.Bidi__typeforlevel._typeForLevel(_internal.golangdotorg.x.text.unicode.bidi.Bidi__maxlevel._maxLevel(_prevLevel, _level)), _eos : _internal.golangdotorg.x.text.unicode.bidi.Bidi__typeforlevel._typeForLevel(_internal.golangdotorg.x.text.unicode.bidi.Bidi__maxlevel._maxLevel(_succLevel, _level)) } : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_isolatingrunsequencedott_isolatingrunsequence.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_isolatingrunsequencedotT_isolatingRunSequence })) : go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>);
    }
    @:keep
    @:tdfield
    static public function _determineExplicitEmbeddingLevels( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>):Void {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        var _stack:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack = ({} : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack.T_directionalStatusStack);
        var _overflowIsolateCount:go.GoInt = (0 : go.GoInt), _overflowEmbeddingCount:go.GoInt = (0 : go.GoInt), _validIsolateCount:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L307"
        _stack._push((@:checkr _p ?? throw "null pointer dereference")._embeddingLevel, (10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), false);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L309"
        if ((@:checkr _p ?? throw "null pointer dereference")._resultTypes != null) for (_i => _t in (@:checkr _p ?? throw "null pointer dereference")._resultTypes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L311"
            {
                final __value__ = _t;
                if (__value__ == ((19u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((18u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((17u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((16u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    var _isIsolate = (_t._in((22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool);
                    var _isRTL = (_t._in((19u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (17u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L317"
                    if (_t == ((23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                        _isRTL = (_p._determineParagraphEmbeddingLevel((_i + (1 : go.GoInt) : go.GoInt), (@:checkr _p ?? throw "null pointer dereference")._matchingPDI[(_i : go.GoInt)]) == (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L320"
                    if (_isIsolate) {
                        (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] = _stack._lastEmbeddingLevel();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L322"
                        if (_stack._lastDirectionalOverrideStatus() != ((10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                            (@:checkr _p ?? throw "null pointer dereference")._resultTypes[(_i : go.GoInt)] = _stack._lastDirectionalOverrideStatus();
                        };
                    };
                    var _newLevel:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level = ((0 : go.GoInt8) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L328"
                    if (_isRTL) {
                        _newLevel = (((_stack._lastEmbeddingLevel() + (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) | (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
                    } else {
                        _newLevel = (((_stack._lastEmbeddingLevel() + (2 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) & (((1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) ^ (-1i64 : go.GoInt32) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L336"
                    if ((((_newLevel <= (125 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : Bool) && _overflowIsolateCount == ((0 : go.GoInt)) : Bool) && (_overflowEmbeddingCount == (0 : go.GoInt)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L337"
                        if (_isIsolate) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L338"
                            _validIsolateCount++;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L344"
                        {
                            final __value__ = _t;
                            if (__value__ == ((16u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L346"
                                _stack._push(_newLevel, (0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), _isIsolate);
                            } else if (__value__ == ((17u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L348"
                                _stack._push(_newLevel, (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), _isIsolate);
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L350"
                                _stack._push(_newLevel, (10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), _isIsolate);
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L353"
                        if (!_isIsolate) {
                            (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] = _newLevel;
                        };
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L359"
                        if (_isIsolate) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L360"
                            _overflowIsolateCount++;
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L362"
                            if (_overflowIsolateCount == ((0 : go.GoInt))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L363"
                                _overflowEmbeddingCount++;
                            };
                        };
                    };
                } else if (__value__ == ((24u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L370"
                    if ((_overflowIsolateCount > (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L371"
                        _overflowIsolateCount--;
                    } else if (_validIsolateCount == ((0 : go.GoInt))) {} else {
                        _overflowEmbeddingCount = (0 : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L376"
                        while (!_stack._lastDirectionalIsolateStatus()) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L377"
                            _stack._pop();
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L379"
                        _stack._pop();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L380"
                        _validIsolateCount--;
                    };
                    (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] = _stack._lastEmbeddingLevel();
                } else if (__value__ == ((20u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] = _stack._lastEmbeddingLevel();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L389"
                    if ((_overflowIsolateCount > (0 : go.GoInt) : Bool)) {} else if ((_overflowEmbeddingCount > (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L392"
                        _overflowEmbeddingCount--;
                    } else if ((!_stack._lastDirectionalIsolateStatus() && (_stack._depth() >= (2 : go.GoInt) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L394"
                        _stack._pop();
                    };
                } else if (__value__ == ((7u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L402"
                    _stack._empty();
                    _overflowIsolateCount = (0 : go.GoInt);
                    _overflowEmbeddingCount = (0 : go.GoInt);
                    _validIsolateCount = (0 : go.GoInt);
                    (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] = (@:checkr _p ?? throw "null pointer dereference")._embeddingLevel;
                } else {
                    (@:checkr _p ?? throw "null pointer dereference")._resultLevels[(_i : go.GoInt)] = _stack._lastEmbeddingLevel();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L410"
                    if (_stack._lastDirectionalOverrideStatus() != ((10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                        (@:checkr _p ?? throw "null pointer dereference")._resultTypes[(_i : go.GoInt)] = _stack._lastDirectionalOverrideStatus();
                    };
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _determineParagraphEmbeddingLevel( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>, _start:go.GoInt, _end:go.GoInt):_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        var _strongType:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = (-1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L244"
        {
            var _i = (_start : go.GoInt);
            while ((_i < _end : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L245"
                {
                    var _t = ((@:checkr _p ?? throw "null pointer dereference")._resultTypes[(_i : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                    if (_t._in((0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (13u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                        _strongType = _t;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L247"
                        break;
                    } else if (_t._in((23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                        _i = (@:checkr _p ?? throw "null pointer dereference")._matchingPDI[(_i : go.GoInt)];
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L250"
                        if ((_i > _end : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L251"
                            go._internal.log.Log_panic.panic(new go.AnyInterface(("assert (i <= end)" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                        };
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L256"
        {
            final __value__ = _strongType;
            if (__value__ == ((-1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L259"
                return (0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
            } else if (__value__ == ((0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L261"
                return (0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L263"
                return (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _determineMatchingIsolates( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>):Void {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        (@:checkr _p ?? throw "null pointer dereference")._matchingPDI = (new go.Slice<go.GoInt>((_p.len() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt>);
        (@:checkr _p ?? throw "null pointer dereference")._matchingIsolateInitiator = (new go.Slice<go.GoInt>((_p.len() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L208"
        if ((@:checkr _p ?? throw "null pointer dereference")._matchingIsolateInitiator != null) for (_i => _ in (@:checkr _p ?? throw "null pointer dereference")._matchingIsolateInitiator) {
            (@:checkr _p ?? throw "null pointer dereference")._matchingIsolateInitiator[(_i : go.GoInt)] = (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L212"
        if ((@:checkr _p ?? throw "null pointer dereference")._matchingPDI != null) for (_i => _ in (@:checkr _p ?? throw "null pointer dereference")._matchingPDI) {
            (@:checkr _p ?? throw "null pointer dereference")._matchingPDI[(_i : go.GoInt)] = (-1 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L215"
            {
                var _t = ((@:checkr _p ?? throw "null pointer dereference")._resultTypes[(_i : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                if (_t._in((21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    var _depthCounter = (1 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L217"
                    {
                        var _j = (_i + (1 : go.GoInt) : go.GoInt);
                        while ((_j < _p.len() : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L218"
                            {
                                var _u = ((@:checkr _p ?? throw "null pointer dereference")._resultTypes[(_j : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                                if (_u._in((21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L219"
                                    _depthCounter++;
                                } else if (_u == ((24u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L221"
                                    {
                                        _depthCounter--;
                                        if (_depthCounter == ((0 : go.GoInt))) {
                                            (@:checkr _p ?? throw "null pointer dereference")._matchingPDI[(_i : go.GoInt)] = _j;
                                            (@:checkr _p ?? throw "null pointer dereference")._matchingIsolateInitiator[(_j : go.GoInt)] = _i;
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L224"
                                            break;
                                        };
                                    };
                                };
                            };
                            _j++;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L228"
                    if ((@:checkr _p ?? throw "null pointer dereference")._matchingPDI[(_i : go.GoInt)] == ((-1 : go.GoInt))) {
                        (@:checkr _p ?? throw "null pointer dereference")._matchingPDI[(_i : go.GoInt)] = _p.len();
                    };
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _run( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>):Void {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L136"
        _p._determineMatchingIsolates();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L142"
        if ((@:checkr _p ?? throw "null pointer dereference")._embeddingLevel == ((-1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level))) {
            (@:checkr _p ?? throw "null pointer dereference")._embeddingLevel = _p._determineParagraphEmbeddingLevel((0 : go.GoInt), _p.len());
        };
        (@:checkr _p ?? throw "null pointer dereference")._resultLevels = (new go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>((_p.len() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L148"
        _internal.golangdotorg.x.text.unicode.bidi.Bidi__setlevels._setLevels((@:checkr _p ?? throw "null pointer dereference")._resultLevels, (@:checkr _p ?? throw "null pointer dereference")._embeddingLevel);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L152"
        _p._determineExplicitEmbeddingLevels();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L162"
        if (_p._determineIsolatingRunSequences() != null) for (__0 => _seq in _p._determineIsolatingRunSequences()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L165"
            _seq._resolveWeakTypes();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L169"
            _internal.golangdotorg.x.text.unicode.bidi.Bidi__resolvepairedbrackets._resolvePairedBrackets(_seq);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L173"
            _seq._resolveNeutralTypes();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L177"
            _seq._resolveImplicitLevels();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L180"
            _seq._applyLevelsAndTypes();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L186"
        _p._assignLevelsToCharactersRemovedByX9();
    }
    @:keep
    @:tdfield
    static public function len( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph>):go.GoInt {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L131"
        return ((@:checkr _p ?? throw "null pointer dereference")._initialTypes.length);
    }
}
