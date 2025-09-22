package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_deflateFast_asInterface) class T_deflateFast_static_extension {
    @:keep
    @:tdfield
    static public function _shiftOffsets( _e:go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast>):Void {
        @:recv var _e:go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L287"
        if (((@:checkr _e ?? throw "null pointer dereference")._prev.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L289"
            if (((@:checkr _e ?? throw "null pointer dereference")._table.__slice__(0) : go.Slice<go._internal.compress.flate.Flate_t_tableentry.T_tableEntry>) != null) for (_i => _ in ((@:checkr _e ?? throw "null pointer dereference")._table.__slice__(0) : go.Slice<go._internal.compress.flate.Flate_t_tableentry.T_tableEntry>)) {
                (@:checkr _e ?? throw "null pointer dereference")._table[(_i : go.GoInt)] = (new go._internal.compress.flate.Flate_t_tableentry.T_tableEntry() : go._internal.compress.flate.Flate_t_tableentry.T_tableEntry);
            };
            (@:checkr _e ?? throw "null pointer dereference")._cur = (32769 : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L293"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L297"
        if (((@:checkr _e ?? throw "null pointer dereference")._table.__slice__(0) : go.Slice<go._internal.compress.flate.Flate_t_tableentry.T_tableEntry>) != null) for (_i => _ in ((@:checkr _e ?? throw "null pointer dereference")._table.__slice__(0) : go.Slice<go._internal.compress.flate.Flate_t_tableentry.T_tableEntry>)) {
            var _v = ((((@:checkr _e ?? throw "null pointer dereference")._table[(_i : go.GoInt)]._offset - (@:checkr _e ?? throw "null pointer dereference")._cur : go.GoInt32) + (32768 : go.GoInt32) : go.GoInt32) + (1 : go.GoInt32) : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L299"
            if ((_v < (0 : go.GoInt32) : Bool)) {
                _v = (0 : go.GoInt32);
            };
            (@:checkr _e ?? throw "null pointer dereference")._table[(_i : go.GoInt)]._offset = _v;
        };
        (@:checkr _e ?? throw "null pointer dereference")._cur = (32769 : go.GoInt32);
    }
    @:keep
    @:tdfield
    static public function _reset( _e:go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast>):Void {
        @:recv var _e:go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast> = _e;
        (@:checkr _e ?? throw "null pointer dereference")._prev = ((@:checkr _e ?? throw "null pointer dereference")._prev.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        (@:checkr _e ?? throw "null pointer dereference")._cur = ((@:checkr _e ?? throw "null pointer dereference")._cur + ((32768 : go.GoInt32)) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L277"
        if (((@:checkr _e ?? throw "null pointer dereference")._cur >= (2147352577 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L278"
            _e._shiftOffsets();
        };
    }
    @:keep
    @:tdfield
    static public function _matchLen( _e:go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast>, _s:go.GoInt32, _t:go.GoInt32, _src:go.Slice<go.GoUInt8>):go.GoInt32 {
        @:recv var _e:go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast> = _e;
        var _s1 = (((_s : go.GoInt) + (258 : go.GoInt) : go.GoInt) - (4 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L213"
        if ((_s1 > (_src.length) : Bool)) {
            _s1 = (_src.length);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L218"
        if ((_t >= (0 : go.GoInt32) : Bool)) {
            var _b = (_src.__slice__(_t) : go.Slice<go.GoUInt8>);
            var _a = (_src.__slice__(_s, _s1) : go.Slice<go.GoUInt8>);
            _b = (_b.__slice__(0, (_a.length)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L223"
            if (_a != null) for (_i => _ in _a) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L224"
                if (_a[(_i : go.GoInt)] != (_b[(_i : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L225"
                    return (_i : go.GoInt32);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L228"
            return (_a.length : go.GoInt32);
        };
        var _tp = (((@:checkr _e ?? throw "null pointer dereference")._prev.length : go.GoInt32) + _t : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L233"
        if ((_tp < (0 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L234"
            return (0 : go.GoInt32);
        };
        var _a = (_src.__slice__(_s, _s1) : go.Slice<go.GoUInt8>);
        var _b = ((@:checkr _e ?? throw "null pointer dereference")._prev.__slice__(_tp) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L240"
        if (((_b.length) > (_a.length) : Bool)) {
            _b = (_b.__slice__(0, (_a.length)) : go.Slice<go.GoUInt8>);
        };
        _a = (_a.__slice__(0, (_b.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L244"
        if (_b != null) for (_i => _ in _b) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L245"
            if (_a[(_i : go.GoInt)] != (_b[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L246"
                return (_i : go.GoInt32);
            };
        };
        var _n = (_b.length : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L253"
        if (((_s + _n : go.GoInt32) : go.GoInt) == (_s1)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L254"
            return _n;
        };
        _a = (_src.__slice__((_s + _n : go.GoInt32), _s1) : go.Slice<go.GoUInt8>);
        _b = (_src.__slice__(0, (_a.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L260"
        if (_a != null) for (_i => _ in _a) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L261"
            if (_a[(_i : go.GoInt)] != (_b[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L262"
                return ((_i : go.GoInt32) + _n : go.GoInt32);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L265"
        return ((_a.length : go.GoInt32) + _n : go.GoInt32);
    }
    @:keep
    @:tdfield
    static public function _encode( _e:go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast>, _dst:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _src:go.Slice<go.GoUInt8>):go.Slice<go._internal.compress.flate.Flate_t_token.T_token> {
        @:recv var _e:go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast> = _e;
        var _offset_90:go.GoInt32 = (0 : go.GoInt32);
        var _t_85:go.GoInt32 = (0 : go.GoInt32);
        var _candidate_81:go._internal.compress.flate.Flate_t_tableentry.T_tableEntry = ({} : go._internal.compress.flate.Flate_t_tableentry.T_tableEntry);
        var _nextS_80:go.GoInt32 = (0 : go.GoInt32);
        var _nextEmit_75:go.GoInt32 = (0 : go.GoInt32);
        var _currHash_89:go.GoUInt32 = (0 : go.GoUInt32);
        var _x_87:go.GoUInt64 = (0 : go.GoUInt64);
        var _skip_79:go.GoInt32 = (0 : go.GoInt32);
        var _nextHash_78:go.GoUInt32 = (0 : go.GoUInt32);
        var _cv_77:go.GoUInt32 = (0 : go.GoUInt32);
        var _prevHash_88:go.GoUInt32 = (0 : go.GoUInt32);
        var _now_83:go.GoUInt32 = (0 : go.GoUInt32);
        var _l_86:go.GoInt32 = (0 : go.GoInt32);
        var _offset_84:go.GoInt32 = (0 : go.GoInt32);
        var _bytesBetweenHashLookups_82:go.GoInt32 = (0 : go.GoInt32);
        var _s_76:go.GoInt32 = (0 : go.GoInt32);
        var _sLimit_74:go.GoInt32 = (0 : go.GoInt32);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L71"
                    if (((@:checkr _e ?? throw "null pointer dereference")._cur >= (2147352577 : go.GoInt32) : Bool)) {
                        _gotoNext = 5598547i64;
                    } else {
                        _gotoNext = 5598691i64;
                    };
                } else if (__value__ == (5598547i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L72"
                    _e._shiftOffsets();
                    _gotoNext = 5598691i64;
                } else if (__value__ == (5598691i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L77"
                    if (((_src.length) < (17 : go.GoInt) : Bool)) {
                        _gotoNext = 5598728i64;
                    } else {
                        _gotoNext = 5598993i64;
                    };
                } else if (__value__ == (5598728i64)) {
                    (@:checkr _e ?? throw "null pointer dereference")._cur = ((@:checkr _e ?? throw "null pointer dereference")._cur + ((65535 : go.GoInt32)) : go.GoInt32);
                    (@:checkr _e ?? throw "null pointer dereference")._prev = ((@:checkr _e ?? throw "null pointer dereference")._prev.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L80"
                    return go._internal.compress.flate.Flate__emitliteral._emitLiteral(_dst, _src);
                    _gotoNext = 5598993i64;
                } else if (__value__ == (5598993i64)) {
                    _sLimit_74 = (((_src.length) - (15 : go.GoInt) : go.GoInt) : go.GoInt32);
                    _nextEmit_75 = (0 : go.GoInt32);
                    _s_76 = (0 : go.GoInt32);
                    _cv_77 = go._internal.compress.flate.Flate__load32._load32(_src, _s_76);
                    _nextHash_78 = go._internal.compress.flate.Flate__hash._hash(_cv_77);
                    0i64;
                    _gotoNext = 5599186i64;
                } else if (__value__ == (5599186i64)) {
                    //"file:///#L0"
                    if (true) {
                        _gotoNext = 5599190i64;
                    } else {
                        _gotoNext = 5602681i64;
                    };
                } else if (__value__ == (5599190i64)) {
                    _skip_79 = (32 : go.GoInt32);
                    _nextS_80 = _s_76;
                    0i64;
                    _gotoNext = 5600099i64;
                } else if (__value__ == (5600099i64)) {
                    //"file:///#L0"
                    if (true) {
                        _gotoNext = 5600103i64;
                    } else {
                        _gotoNext = 5600808i64;
                    };
                } else if (__value__ == (5600103i64)) {
                    _s_76 = _nextS_80;
                    _bytesBetweenHashLookups_82 = (_skip_79 >> (5i64 : go.GoUInt64) : go.GoInt32);
                    _nextS_80 = (_s_76 + _bytesBetweenHashLookups_82 : go.GoInt32);
                    _skip_79 = (_skip_79 + (_bytesBetweenHashLookups_82) : go.GoInt32);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L119"
                    if ((_nextS_80 > _sLimit_74 : Bool)) {
                        _gotoNext = 5600253i64;
                    } else {
                        _gotoNext = 5600286i64;
                    };
                } else if (__value__ == (5600253i64)) {
                    _gotoNext = 5602681i64;
                } else if (__value__ == (5600286i64)) {
                    _candidate_81 = (@:checkr _e ?? throw "null pointer dereference")._table[((_nextHash_78 & (16383u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
                    _now_83 = go._internal.compress.flate.Flate__load32._load32(_src, _nextS_80);
                    (@:checkr _e ?? throw "null pointer dereference")._table[((_nextHash_78 & (16383u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] = ({ _offset : (_s_76 + (@:checkr _e ?? throw "null pointer dereference")._cur : go.GoInt32), _val : _cv_77 } : go._internal.compress.flate.Flate_t_tableentry.T_tableEntry);
                    _nextHash_78 = go._internal.compress.flate.Flate__hash._hash(_now_83);
                    _offset_84 = (_s_76 - ((_candidate_81._offset - (@:checkr _e ?? throw "null pointer dereference")._cur : go.GoInt32)) : go.GoInt32);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L128"
                    if (((_offset_84 > (32768 : go.GoInt32) : Bool) || (_cv_77 != _candidate_81._val) : Bool)) {
                        _gotoNext = 5600549i64;
                    } else {
                        _gotoNext = 5600621i64;
                    };
                } else if (__value__ == (5600549i64)) {
                    _cv_77 = _now_83;
                    0i64;
                    _gotoNext = 5600099i64;
                } else if (__value__ == (5600621i64)) {
                    _gotoNext = 5600808i64;
                } else if (__value__ == (5600808i64)) {
                    _dst = go._internal.compress.flate.Flate__emitliteral._emitLiteral(_dst, (_src.__slice__(_nextEmit_75, _s_76) : go.Slice<go.GoUInt8>));
                    0i64;
                    _gotoNext = 5601339i64;
                } else if (__value__ == (5601339i64)) {
                    //"file:///#L0"
                    if (true) {
                        _gotoNext = 5601343i64;
                    } else {
                        _gotoNext = 5599186i64;
                    };
                } else if (__value__ == (5601343i64)) {
                    _s_76 = (_s_76 + ((4 : go.GoInt32)) : go.GoInt32);
                    _t_85 = ((_candidate_81._offset - (@:checkr _e ?? throw "null pointer dereference")._cur : go.GoInt32) + (4 : go.GoInt32) : go.GoInt32);
                    _l_86 = _e._matchLen(_s_76, _t_85, _src);
                    _dst = (_dst.__append__(go._internal.compress.flate.Flate__matchtoken._matchToken((((_l_86 + (4 : go.GoInt32) : go.GoInt32) - (3 : go.GoInt32) : go.GoInt32) : go.GoUInt32), (((_s_76 - _t_85 : go.GoInt32) - (1 : go.GoInt32) : go.GoInt32) : go.GoUInt32))) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                    _s_76 = (_s_76 + (_l_86) : go.GoInt32);
                    _nextEmit_75 = _s_76;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L163"
                    if ((_s_76 >= _sLimit_74 : Bool)) {
                        _gotoNext = 5601795i64;
                    } else {
                        _gotoNext = 5602195i64;
                    };
                } else if (__value__ == (5601795i64)) {
                    _gotoNext = 5602681i64;
                } else if (__value__ == (5602195i64)) {
                    _x_87 = go._internal.compress.flate.Flate__load64._load64(_src, (_s_76 - (1 : go.GoInt32) : go.GoInt32));
                    _prevHash_88 = go._internal.compress.flate.Flate__hash._hash((_x_87 : go.GoUInt32));
                    (@:checkr _e ?? throw "null pointer dereference")._table[((_prevHash_88 & (16383u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] = ({ _offset : (((@:checkr _e ?? throw "null pointer dereference")._cur + _s_76 : go.GoInt32) - (1 : go.GoInt32) : go.GoInt32), _val : (_x_87 : go.GoUInt32) } : go._internal.compress.flate.Flate_t_tableentry.T_tableEntry);
                    _x_87 = (_x_87 >> ((8i64 : go.GoUInt64)) : go.GoUInt64);
                    _currHash_89 = go._internal.compress.flate.Flate__hash._hash((_x_87 : go.GoUInt32));
                    _candidate_81 = (@:checkr _e ?? throw "null pointer dereference")._table[((_currHash_89 & (16383u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
                    (@:checkr _e ?? throw "null pointer dereference")._table[((_currHash_89 & (16383u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] = ({ _offset : ((@:checkr _e ?? throw "null pointer dereference")._cur + _s_76 : go.GoInt32), _val : (_x_87 : go.GoUInt32) } : go._internal.compress.flate.Flate_t_tableentry.T_tableEntry);
                    _offset_90 = (_s_76 - ((_candidate_81._offset - (@:checkr _e ?? throw "null pointer dereference")._cur : go.GoInt32)) : go.GoInt32);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L182"
                    if (((_offset_90 > (32768 : go.GoInt32) : Bool) || ((_x_87 : go.GoUInt32) != _candidate_81._val) : Bool)) {
                        _gotoNext = 5602600i64;
                    } else {
                        _gotoNext = 5601339i64;
                    };
                } else if (__value__ == (5602600i64)) {
                    _cv_77 = ((_x_87 >> (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32);
                    _nextHash_78 = go._internal.compress.flate.Flate__hash._hash(_cv_77);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L185"
                    _s_76++;
                    _gotoNext = 5599186i64;
                } else if (__value__ == (5602681i64)) {
                    _gotoNext = 5602681i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L192"
                    if (((_nextEmit_75 : go.GoInt) < (_src.length) : Bool)) {
                        _gotoNext = 5602725i64;
                    } else {
                        _gotoNext = 5602772i64;
                    };
                } else if (__value__ == (5602725i64)) {
                    _dst = go._internal.compress.flate.Flate__emitliteral._emitLiteral(_dst, (_src.__slice__(_nextEmit_75) : go.Slice<go.GoUInt8>));
                    _gotoNext = 5602772i64;
                } else if (__value__ == (5602772i64)) {
                    (@:checkr _e ?? throw "null pointer dereference")._cur = ((@:checkr _e ?? throw "null pointer dereference")._cur + ((_src.length : go.GoInt32)) : go.GoInt32);
                    (@:checkr _e ?? throw "null pointer dereference")._prev = ((@:checkr _e ?? throw "null pointer dereference")._prev.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L197"
                    (@:checkr _e ?? throw "null pointer dereference")._prev.__copyTo__(_src);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L198"
                    return _dst;
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
}
