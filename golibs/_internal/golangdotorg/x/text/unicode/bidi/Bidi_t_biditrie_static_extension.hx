package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.T_bidiTrie_asInterface) class T_bidiTrie_static_extension {
    @:keep
    @:tdfield
    static public function _lookupValue( _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie>, _n:go.GoUInt32, _b:go.GoUInt8):go.GoUInt8 {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L196"
        {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L198"
            return (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidivalues._bidiValues[(((_n << (6i64 : go.GoUInt64) : go.GoUInt32) + (_b : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt8);
        };
    }
    @:keep
    @:tdfield
    static public function _lookupStringUnsafe( _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie>, _s:go.GoString):go.GoUInt8 {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie> = _t;
        var _c0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L169"
        if ((_c0 < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L170"
            return _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidivalues._bidiValues[(_c0 : go.GoInt)];
        };
        var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L173"
        if ((_c0 < (224 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L174"
            return _t._lookupValue((_i : go.GoUInt32), _s[(1 : go.GoInt)]);
        };
        _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[((((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_s[(1 : go.GoInt)] : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L177"
        if ((_c0 < (240 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L178"
            return _t._lookupValue((_i : go.GoUInt32), _s[(2 : go.GoInt)]);
        };
        _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[((((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_s[(2 : go.GoInt)] : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L181"
        if ((_c0 < (248 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L182"
            return _t._lookupValue((_i : go.GoUInt32), _s[(3 : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L184"
        return (0 : go.GoUInt8);
    }
    @:keep
    @:tdfield
    static public function _lookupString( _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie>, _s:go.GoString):{ var _0 : go.GoUInt8; var _1 : go.GoInt; } {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie> = _t;
        var _v = (0 : go.GoUInt8), _sz = (0 : go.GoInt);
        var _c0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L107"
        if ((_c0 < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L109"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidivalues._bidiValues[(_c0 : go.GoInt)], _1 : (1 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (194 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L111"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (224 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L113"
            if (((_s.length) < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L114"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L118"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L119"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L121"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c1), _1 : (2 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (240 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L123"
            if (((_s.length) < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L124"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L128"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L129"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L134"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L135"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (2 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L137"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c2), _1 : (3 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (248 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L139"
            if (((_s.length) < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L140"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L144"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L145"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L150"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L151"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (2 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c2 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_o : go.GoInt)];
            var _c3 = (_s[(3 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L156"
            if (((_c3 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c3 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L157"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (3 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L159"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c3), _1 : (4 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L162"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
            _v = __tmp__._0;
            _sz = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupUnsafe( _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie>, _s:go.Slice<go.GoUInt8>):go.GoUInt8 {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie> = _t;
        var _c0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L84"
        if ((_c0 < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L85"
            return _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidivalues._bidiValues[(_c0 : go.GoInt)];
        };
        var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L88"
        if ((_c0 < (224 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L89"
            return _t._lookupValue((_i : go.GoUInt32), _s[(1 : go.GoInt)]);
        };
        _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[((((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_s[(1 : go.GoInt)] : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L92"
        if ((_c0 < (240 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L93"
            return _t._lookupValue((_i : go.GoUInt32), _s[(2 : go.GoInt)]);
        };
        _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[((((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_s[(2 : go.GoInt)] : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L96"
        if ((_c0 < (248 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L97"
            return _t._lookupValue((_i : go.GoUInt32), _s[(3 : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L99"
        return (0 : go.GoUInt8);
    }
    @:keep
    @:tdfield
    static public function _lookup( _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie>, _s:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt8; var _1 : go.GoInt; } {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_biditrie.T_bidiTrie> = _t;
        var _v = (0 : go.GoUInt8), _sz = (0 : go.GoInt);
        var _c0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L22"
        if ((_c0 < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L24"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidivalues._bidiValues[(_c0 : go.GoInt)], _1 : (1 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (194 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L26"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (224 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L28"
            if (((_s.length) < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L29"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L33"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L34"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L36"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c1), _1 : (2 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (240 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L38"
            if (((_s.length) < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L39"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L43"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L44"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L49"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L50"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (2 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L52"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c2), _1 : (3 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (248 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L54"
            if (((_s.length) < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L55"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_c0 : go.GoInt)] : go.GoUInt16);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L59"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L60"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L65"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L66"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (2 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c2 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.bidi.Bidi__bidiindex._bidiIndex[(_o : go.GoInt)];
            var _c3 = (_s[(3 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L71"
            if (((_c3 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c3 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L72"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (3 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L74"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c3), _1 : (4 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/tables15.0.0.go#L77"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt8), _1 : (1 : go.GoInt) };
            _v = __tmp__._0;
            _sz = __tmp__._1;
            __tmp__;
        };
    }
}
