package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.T_isolatingRunSequence_asInterface) class T_isolatingRunSequence_static_extension {
    @:keep
    @:tdfield
    static public function _assertOnly( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>, _codes:haxe.Rest<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>):Void {
        var _codes = new go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>(_codes.length, 0, ..._codes);
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence> = _s;
        var _t_162:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = ((0 : go.GoUInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        var _i_144:go.GoInt = (0 : go.GoInt);
        var _c_165:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = ((0 : go.GoUInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        var _iterator_5993250_163:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 5993201i64;
                } else if (__value__ == (5993201i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L733"
                    if ((0i64 : go.GoInt) < ((@:checkr _s ?? throw "null pointer dereference")._types.length)) {
                        _gotoNext = 5993397i64;
                    } else {
                        _gotoNext = 5993400i64;
                    };
                } else if (__value__ == (5993234i64)) {
                    _t_162 = (@:checkr _s ?? throw "null pointer dereference")._types[(_i_144 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L734"
                    if ((0i64 : go.GoInt) < (_codes.length)) {
                        _gotoNext = 5993303i64;
                    } else {
                        _gotoNext = 5993308i64;
                    };
                } else if (__value__ == (5993242i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L734"
                    _iterator_5993250_163++;
                    _gotoNext = 5993304i64;
                } else if (__value__ == (5993262i64)) {
                    _c_165 = _codes[(_iterator_5993250_163 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L735"
                    if (_t_162 == (_c_165)) {
                        _gotoNext = 5993277i64;
                    } else {
                        _gotoNext = 5993242i64;
                    };
                } else if (__value__ == (5993277i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L733"
                    _i_144++;
                    _gotoNext = 5993398i64;
                } else if (__value__ == (5993303i64)) {
                    _gotoNext = 5993303i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = _codes[(0i64 : go.GoInt)];
                        _iterator_5993250_163 = @:binopAssign __tmp__0;
                        _c_165 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 5993304i64;
                } else if (__value__ == (5993304i64)) {
                    //"file:///#L0"
                    if (_iterator_5993250_163 < (_codes.length)) {
                        _gotoNext = 5993262i64;
                    } else {
                        _gotoNext = 5993308i64;
                    };
                } else if (__value__ == (5993308i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L739"
                    go._internal.log.Log_panicf.panicf(("invalid bidi code %v present in assertOnly at position %d" : go.GoString), new go.AnyInterface(go.Go.asInterface(_t_162, _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_class_dotclass_.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_class_dotClass_), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_class_dotclass_.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_class_dotClass_)), new go.AnyInterface((@:checkr _s ?? throw "null pointer dereference")._indexes[(_i_144 : go.GoInt)], new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L733"
                    _i_144++;
                    _gotoNext = 5993398i64;
                } else if (__value__ == (5993397i64)) {
                    _gotoNext = 5993397i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = (@:checkr _s ?? throw "null pointer dereference")._types[(0i64 : go.GoInt)];
                        _i_144 = @:binopAssign __tmp__0;
                        _t_162 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 5993398i64;
                } else if (__value__ == (5993398i64)) {
                    //"file:///#L0"
                    if (_i_144 < ((@:checkr _s ?? throw "null pointer dereference")._types.length)) {
                        _gotoNext = 5993234i64;
                    } else {
                        _gotoNext = 5993400i64;
                    };
                } else if (__value__ == (5993400i64)) {
                    _gotoNext = -1i64;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _findRunLimit( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>, _index:go.GoInt, _validSet:haxe.Rest<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>):go.GoInt {
        var _validSet = new go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>(_validSet.length, 0, ..._validSet);
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence> = _s;
        var _t_70:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = ((0 : go.GoUInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        var _loopBreak = false;
        var _valid_143:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = ((0 : go.GoUInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        var _iterator_5992916_71:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 5992831i64;
                } else if (__value__ == (5992831i64)) {
                    0i64;
                    _loopBreak = false;
                    _gotoNext = 5992838i64;
                } else if (__value__ == (5992838i64)) {
                    //"file:///#L0"
                    if (!_loopBreak && ((_index < ((@:checkr _s ?? throw "null pointer dereference")._types.length) : Bool))) {
                        _gotoNext = 5992874i64;
                    } else {
                        _gotoNext = 5993033i64;
                    };
                } else if (__value__ == (5992874i64)) {
                    _t_70 = (@:checkr _s ?? throw "null pointer dereference")._types[(_index : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L719"
                    if ((0i64 : go.GoInt) < (_validSet.length)) {
                        _gotoNext = 5992976i64;
                    } else {
                        _gotoNext = 5992981i64;
                    };
                } else if (__value__ == (5992904i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L719"
                    _iterator_5992916_71++;
                    _gotoNext = 5992977i64;
                } else if (__value__ == (5992931i64)) {
                    _valid_143 = _validSet[(_iterator_5992916_71 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L720"
                    if (_t_70 == (_valid_143)) {
                        _gotoNext = 5992950i64;
                    } else {
                        _gotoNext = 5992904i64;
                    };
                } else if (__value__ == (5992950i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L717"
                    _index++;
                    _gotoNext = 5992838i64;
                } else if (__value__ == (5992976i64)) {
                    _gotoNext = 5992976i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = _validSet[(0i64 : go.GoInt)];
                        _iterator_5992916_71 = @:binopAssign __tmp__0;
                        _valid_143 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 5992977i64;
                } else if (__value__ == (5992977i64)) {
                    //"file:///#L0"
                    if (_iterator_5992916_71 < (_validSet.length)) {
                        _gotoNext = 5992931i64;
                    } else {
                        _gotoNext = 5992981i64;
                    };
                } else if (__value__ == (5992981i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L724"
                    return _index;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L717"
                    _index++;
                    _gotoNext = 5992838i64;
                } else if (__value__ == (5993033i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L726"
                    return ((@:checkr _s ?? throw "null pointer dereference")._types.length);
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function _applyLevelsAndTypes( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L706"
        if ((@:checkr _s ?? throw "null pointer dereference")._indexes != null) for (_i => _x in (@:checkr _s ?? throw "null pointer dereference")._indexes) {
            (@:checkr (@:checkr _s ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._resultTypes[(_x : go.GoInt)] = (@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)];
            (@:checkr (@:checkr _s ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._resultLevels[(_x : go.GoInt)] = (@:checkr _s ?? throw "null pointer dereference")._resolvedLevels[(_i : go.GoInt)];
        };
    }
    @:keep
    @:tdfield
    static public function _resolveImplicitLevels( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L675"
        _s._assertOnly((0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_));
        (@:checkr _s ?? throw "null pointer dereference")._resolvedLevels = (new go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>(((@:checkr _s ?? throw "null pointer dereference")._types.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L678"
        _internal.golangdotorg.x.text.unicode.bidi.Bidi__setlevels._setLevels((@:checkr _s ?? throw "null pointer dereference")._resolvedLevels, (@:checkr _s ?? throw "null pointer dereference")._level);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L680"
        if ((((@:checkr _s ?? throw "null pointer dereference")._level & (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) == ((0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L681"
            if ((@:checkr _s ?? throw "null pointer dereference")._types != null) for (_i => _t in (@:checkr _s ?? throw "null pointer dereference")._types) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L683"
                if (_t == ((0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {} else if (_t == ((1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    (@:checkr _s ?? throw "null pointer dereference")._resolvedLevels[(_i : go.GoInt)] = ((@:checkr _s ?? throw "null pointer dereference")._resolvedLevels[(_i : go.GoInt)] + ((1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
                } else {
                    (@:checkr _s ?? throw "null pointer dereference")._resolvedLevels[(_i : go.GoInt)] = ((@:checkr _s ?? throw "null pointer dereference")._resolvedLevels[(_i : go.GoInt)] + ((2 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L692"
            if ((@:checkr _s ?? throw "null pointer dereference")._types != null) for (_i => _t in (@:checkr _s ?? throw "null pointer dereference")._types) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L694"
                if (_t == ((1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {} else {
                    (@:checkr _s ?? throw "null pointer dereference")._resolvedLevels[(_i : go.GoInt)] = ((@:checkr _s ?? throw "null pointer dereference")._resolvedLevels[(_i : go.GoInt)] + ((1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _resolveNeutralTypes( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L609"
        _s._assertOnly((0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(7u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(8u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(9u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(24u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L611"
        if ((@:checkr _s ?? throw "null pointer dereference")._types != null) for (_i => _t in (@:checkr _s ?? throw "null pointer dereference")._types) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L612"
            {
                final __value__ = _t;
                if (__value__ == ((9u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((7u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((8u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((24u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    var _runStart = (_i : go.GoInt);
                    var _runEnd = (_s._findRunLimit(_runStart, (7u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (8u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (9u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (24u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : go.GoInt);
                    var _leadType:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = ((0 : go.GoUInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), _trailType:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = ((0 : go.GoUInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L623"
                    if (_runStart == ((0 : go.GoInt))) {
                        _leadType = (@:checkr _s ?? throw "null pointer dereference")._sos;
                    } else {
                        _leadType = (@:checkr _s ?? throw "null pointer dereference")._types[(_runStart - (1 : go.GoInt) : go.GoInt)];
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L627"
                        if (_leadType._in((5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                            _leadType = (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L631"
                    if (_runEnd == (((@:checkr _s ?? throw "null pointer dereference")._types.length))) {
                        _trailType = (@:checkr _s ?? throw "null pointer dereference")._eos;
                    } else {
                        _trailType = (@:checkr _s ?? throw "null pointer dereference")._types[(_runEnd : go.GoInt)];
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L635"
                        if (_trailType._in((5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                            _trailType = (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                        };
                    };
                    var _resolvedType:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = ((0 : go.GoUInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L641"
                    if (_leadType == (_trailType)) {
                        _resolvedType = _leadType;
                    } else {
                        _resolvedType = _internal.golangdotorg.x.text.unicode.bidi.Bidi__typeforlevel._typeForLevel((@:checkr _s ?? throw "null pointer dereference")._level);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L651"
                    _internal.golangdotorg.x.text.unicode.bidi.Bidi__settypes._setTypes(((@:checkr _s ?? throw "null pointer dereference")._types.__slice__(_runStart, _runEnd) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>), _resolvedType);
                    _i = _runEnd;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _resolveWeakTypes( _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L489"
        _s._assertOnly((0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(13u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(3u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(4u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(6u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(7u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(8u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(9u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(12u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(21u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(22u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(23u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_),
(24u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_));
        var _precedingCharacterType = ((@:checkr _s ?? throw "null pointer dereference")._sos : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L494"
        if ((@:checkr _s ?? throw "null pointer dereference")._types != null) for (_i => _t in (@:checkr _s ?? throw "null pointer dereference")._types) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L495"
            if (_t == ((12u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                (@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)] = _precedingCharacterType;
            } else {
                _precedingCharacterType = _t;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L507"
        if ((@:checkr _s ?? throw "null pointer dereference")._types != null) for (_i => _t in (@:checkr _s ?? throw "null pointer dereference")._types) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L508"
            if (_t == ((2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L509"
                {
                    var _j = (_i - (1 : go.GoInt) : go.GoInt);
                    while ((_j >= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L510"
                        {
                            var _t = ((@:checkr _s ?? throw "null pointer dereference")._types[(_j : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                            if (_t._in((0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (13u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L511"
                                if (_t == ((13u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                                    (@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)] = (5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L514"
                                break;
                            };
                        };
                        _j--;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L521"
        if ((@:checkr _s ?? throw "null pointer dereference")._types != null) for (_i => _t in (@:checkr _s ?? throw "null pointer dereference")._types) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L522"
            if (_t == ((13u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                (@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)] = (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L540"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (_s.len() - (1 : go.GoInt) : go.GoInt) : Bool)) {
                var _t = ((@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L542"
                if (((_t == (3u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || (_t == (6u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool)) {
                    var _prevSepType = ((@:checkr _s ?? throw "null pointer dereference")._types[(_i - (1 : go.GoInt) : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                    var _succSepType = ((@:checkr _s ?? throw "null pointer dereference")._types[(_i + (1 : go.GoInt) : go.GoInt)] : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L545"
                    if (((_prevSepType == (2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) && (_succSepType == (2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool)) {
                        (@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)] = (2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                    } else if ((((@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)] == ((6u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) && _prevSepType == ((5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool) && (_succSepType == (5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool)) {
                        (@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)] = (5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L554"
        if ((@:checkr _s ?? throw "null pointer dereference")._types != null) for (_i => _t in (@:checkr _s ?? throw "null pointer dereference")._types) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L555"
            if (_t == ((4u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                var _runStart = (_i : go.GoInt);
                var _runEnd = (_s._findRunLimit(_runStart, (4u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : go.GoInt);
                var _t = ((@:checkr _s ?? throw "null pointer dereference")._sos : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L562"
                if ((_runStart > (0 : go.GoInt) : Bool)) {
                    _t = (@:checkr _s ?? throw "null pointer dereference")._types[(_runStart - (1 : go.GoInt) : go.GoInt)];
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L565"
                if (_t != ((2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    _t = (@:checkr _s ?? throw "null pointer dereference")._eos;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L567"
                    if ((_runEnd < ((@:checkr _s ?? throw "null pointer dereference")._types.length) : Bool)) {
                        _t = (@:checkr _s ?? throw "null pointer dereference")._types[(_runEnd : go.GoInt)];
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L571"
                if (_t == ((2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L572"
                    _internal.golangdotorg.x.text.unicode.bidi.Bidi__settypes._setTypes(((@:checkr _s ?? throw "null pointer dereference")._types.__slice__(_runStart, _runEnd) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>), (2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_));
                };
                _i = _runEnd;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L580"
        if ((@:checkr _s ?? throw "null pointer dereference")._types != null) for (_i => _t in (@:checkr _s ?? throw "null pointer dereference")._types) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L581"
            if (_t._in((3u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (4u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_), (6u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                (@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)] = (10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L587"
        if ((@:checkr _s ?? throw "null pointer dereference")._types != null) for (_i => _t in (@:checkr _s ?? throw "null pointer dereference")._types) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L588"
            if (_t == ((2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                var _prevStrongType = ((@:checkr _s ?? throw "null pointer dereference")._sos : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L591"
                {
                    var _j = (_i - (1 : go.GoInt) : go.GoInt);
                    while ((_j >= (0 : go.GoInt) : Bool)) {
                        _t = (@:checkr _s ?? throw "null pointer dereference")._types[(_j : go.GoInt)];
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L593"
                        if (((_t == (0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || (_t == (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool)) {
                            _prevStrongType = _t;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L595"
                            break;
                        };
                        _j--;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L598"
                if (_prevStrongType == ((0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    (@:checkr _s ?? throw "null pointer dereference")._types[(_i : go.GoInt)] = (0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function len( _i:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>):go.GoInt {
        @:recv var _i:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/core.go#L428"
        return ((@:checkr _i ?? throw "null pointer dereference")._indexes.length);
    }
}
