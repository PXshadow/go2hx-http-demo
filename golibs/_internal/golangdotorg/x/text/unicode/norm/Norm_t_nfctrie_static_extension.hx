package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.norm.Norm.T_nfcTrie_asInterface) class T_nfcTrie_static_extension {
    @:keep
    @:tdfield
    static public function _lookupValue( _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie>, _n:go.GoUInt32, _b:go.GoUInt8):go.GoUInt16 {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2958"
        if ((_n < (46u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2960"
            return (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcvalues._nfcValues[(((_n << (6i64 : go.GoUInt64) : go.GoUInt32) + (_b : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt16);
        } else {
            _n = (_n - ((46u32 : go.GoUInt32)) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2963"
            return (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcsparse._nfcSparse._lookup(_n, _b) : go.GoUInt16);
        };
    }
    @:keep
    @:tdfield
    static public function _lookupStringUnsafe( _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie>, _s:go.GoString):go.GoUInt16 {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie> = _t;
        var _c0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2931"
        if ((_c0 < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2932"
            return _internal.golangdotorg.x.text.unicode.norm.Norm__nfcvalues._nfcValues[(_c0 : go.GoInt)];
        };
        var _i = (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_c0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2935"
        if ((_c0 < (224 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2936"
            return _t._lookupValue((_i : go.GoUInt32), _s[(1 : go.GoInt)]);
        };
        _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[((((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_s[(1 : go.GoInt)] : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2939"
        if ((_c0 < (240 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2940"
            return _t._lookupValue((_i : go.GoUInt32), _s[(2 : go.GoInt)]);
        };
        _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[((((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_s[(2 : go.GoInt)] : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2943"
        if ((_c0 < (248 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2944"
            return _t._lookupValue((_i : go.GoUInt32), _s[(3 : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2946"
        return (0 : go.GoUInt16);
    }
    @:keep
    @:tdfield
    static public function _lookupString( _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie>, _s:go.GoString):{ var _0 : go.GoUInt16; var _1 : go.GoInt; } {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie> = _t;
        var _v = (0 : go.GoUInt16), _sz = (0 : go.GoInt);
        var _c0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2869"
        if ((_c0 < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2871"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : _internal.golangdotorg.x.text.unicode.norm.Norm__nfcvalues._nfcValues[(_c0 : go.GoInt)], _1 : (1 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (194 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2873"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (224 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2875"
            if (((_s.length) < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2876"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_c0 : go.GoInt)] : go.GoUInt8);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2880"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2881"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2883"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c1), _1 : (2 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (240 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2885"
            if (((_s.length) < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2886"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_c0 : go.GoInt)] : go.GoUInt8);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2890"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2891"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2896"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2897"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (2 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2899"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c2), _1 : (3 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (248 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2901"
            if (((_s.length) < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2902"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_c0 : go.GoInt)] : go.GoUInt8);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2906"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2907"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2912"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2913"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (2 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c2 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_o : go.GoInt)];
            var _c3 = (_s[(3 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2918"
            if (((_c3 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c3 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2919"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (3 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2921"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c3), _1 : (4 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2924"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
            _v = __tmp__._0;
            _sz = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _lookupUnsafe( _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie>, _s:go.Slice<go.GoUInt8>):go.GoUInt16 {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie> = _t;
        var _c0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2846"
        if ((_c0 < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2847"
            return _internal.golangdotorg.x.text.unicode.norm.Norm__nfcvalues._nfcValues[(_c0 : go.GoInt)];
        };
        var _i = (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_c0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2850"
        if ((_c0 < (224 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2851"
            return _t._lookupValue((_i : go.GoUInt32), _s[(1 : go.GoInt)]);
        };
        _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[((((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_s[(1 : go.GoInt)] : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2854"
        if ((_c0 < (240 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2855"
            return _t._lookupValue((_i : go.GoUInt32), _s[(2 : go.GoInt)]);
        };
        _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[((((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_s[(2 : go.GoInt)] : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2858"
        if ((_c0 < (248 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2859"
            return _t._lookupValue((_i : go.GoUInt32), _s[(3 : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2861"
        return (0 : go.GoUInt16);
    }
    @:keep
    @:tdfield
    static public function _lookup( _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie>, _s:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt16; var _1 : go.GoInt; } {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_nfctrie.T_nfcTrie> = _t;
        var _v = (0 : go.GoUInt16), _sz = (0 : go.GoInt);
        var _c0 = (_s[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2784"
        if ((_c0 < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2786"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : _internal.golangdotorg.x.text.unicode.norm.Norm__nfcvalues._nfcValues[(_c0 : go.GoInt)], _1 : (1 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (194 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2788"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (224 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2790"
            if (((_s.length) < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2791"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_c0 : go.GoInt)] : go.GoUInt8);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2795"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2796"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2798"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c1), _1 : (2 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (240 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2800"
            if (((_s.length) < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2801"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_c0 : go.GoInt)] : go.GoUInt8);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2805"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2806"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2811"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2812"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (2 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2814"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c2), _1 : (3 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        } else if ((_c0 < (248 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2816"
            if (((_s.length) < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2817"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (0 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _i = (_internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_c0 : go.GoInt)] : go.GoUInt8);
            var _c1 = (_s[(1 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2821"
            if (((_c1 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c1 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2822"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            var _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c1 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_o : go.GoInt)];
            var _c2 = (_s[(2 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2827"
            if (((_c2 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c2 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2828"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (2 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            _o = (((_i : go.GoUInt32) << (6i64 : go.GoUInt64) : go.GoUInt32) + (_c2 : go.GoUInt32) : go.GoUInt32);
            _i = _internal.golangdotorg.x.text.unicode.norm.Norm__nfcindex._nfcIndex[(_o : go.GoInt)];
            var _c3 = (_s[(3 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2833"
            if (((_c3 < (128 : go.GoUInt8) : Bool) || ((192 : go.GoUInt8) <= _c3 : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2834"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (3 : go.GoInt) };
                    _v = __tmp__._0;
                    _sz = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2836"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : _t._lookupValue((_i : go.GoUInt32), _c3), _1 : (4 : go.GoInt) };
                _v = __tmp__._0;
                _sz = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/tables15.0.0.go#L2839"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt16; var _1 : go.GoInt; } = { _0 : (0 : go.GoUInt16), _1 : (1 : go.GoInt) };
            _v = __tmp__._0;
            _sz = __tmp__._1;
            __tmp__;
        };
    }
}
