package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.norm.Norm.T_reorderBuffer_asInterface) class T_reorderBuffer_static_extension {
    @:keep
    @:tdfield
    static public function _compose( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L466"
        _internal.golangdotorg.x.text.unicode.norm.Norm__recompmaponce._recompMapOnce.do_(_internal.golangdotorg.x.text.unicode.norm.Norm__buildrecompmap._buildRecompMap);
        var _bn = ((@:checkr _rb ?? throw "null pointer dereference")._nrune : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L474"
        if (_bn == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L475"
            return;
        };
        var _k = (1 : go.GoInt);
        var _b = ((@:checkr _rb ?? throw "null pointer dereference")._rune.__slice__(0) : go.Slice<_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L479"
        {
            var __tv0 = (0 : go.GoInt), __tv1 = (1 : go.GoInt);
var _i = __tv1, _s = __tv0;
            while ((_i < _bn : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L480"
                if (_internal.golangdotorg.x.text.unicode.norm.Norm__isjamovt._isJamoVT(_rb._bytesAt(_i))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L483"
                    _rb._combineHangul(_s, _i, _k);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L484"
                    return;
                };
var _ii = (_b[(_i : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L491"
                if (_ii._combinesBackward()) {
                    var _cccB = (_b[(_k - (1 : go.GoInt) : go.GoInt)]._ccc : go.GoUInt8);
                    var _cccC = (_ii._ccc : go.GoUInt8);
                    var _blocked = (false : Bool);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L495"
                    if (_cccB == ((0 : go.GoUInt8))) {
                        _s = (_k - (1 : go.GoInt) : go.GoInt);
                    } else {
                        _blocked = ((_s != (_k - (1 : go.GoInt) : go.GoInt)) && (_cccB >= _cccC : Bool) : Bool);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L500"
                    if (!_blocked) {
                        var _combined = (_internal.golangdotorg.x.text.unicode.norm.Norm__combine._combine(_rb._runeAt(_s), _rb._runeAt(_i)) : go.GoInt32);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L502"
                        if (_combined != ((0 : go.GoInt32))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L503"
                            _rb._assignRune(_s, _combined);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L504"
                            {
                                _i++;
                                continue;
                            };
                        };
                    };
                };
_b[(_k : go.GoInt)] = _b[(_i : go.GoInt)];
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L509"
                _k++;
                _i++;
            };
        };
        (@:checkr _rb ?? throw "null pointer dereference")._nrune = _k;
    }
    @:keep
    @:tdfield
    static public function _combineHangul( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _s:go.GoInt, _i:go.GoInt, _k:go.GoInt):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        var _b = ((@:checkr _rb ?? throw "null pointer dereference")._rune.__slice__(0) : go.Slice<_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties>);
        var _bn = ((@:checkr _rb ?? throw "null pointer dereference")._nrune : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L427"
        while ((_i < _bn : Bool)) {
            var _cccB = (_b[(_k - (1 : go.GoInt) : go.GoInt)]._ccc : go.GoUInt8);
var _cccC = (_b[(_i : go.GoInt)]._ccc : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L430"
            if (_cccB == ((0 : go.GoUInt8))) {
                _s = (_k - (1 : go.GoInt) : go.GoInt);
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L433"
            if (((_s != (_k - (1 : go.GoInt) : go.GoInt)) && (_cccB >= _cccC : Bool) : Bool)) {
                _b[(_k : go.GoInt)] = _b[(_i : go.GoInt)];
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L436"
                _k++;
            } else {
                var _l = (_rb._runeAt(_s) : go.GoInt32);
                var _v = (_rb._runeAt(_i) : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L440"
                if ((((((4352 : go.GoInt32) <= _l : Bool) && (_l < (4371 : go.GoInt32) : Bool) : Bool) && ((4449 : go.GoInt32) <= _v : Bool) : Bool) && (_v < (4470 : go.GoInt32) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L444"
                    _rb._assignRune(_s, (((44032 : go.GoInt32) + (((_l - (4352 : go.GoInt32) : go.GoInt32)) * (588 : go.GoInt32) : go.GoInt32) : go.GoInt32) + (((_v - (4449 : go.GoInt32) : go.GoInt32)) * (28 : go.GoInt32) : go.GoInt32) : go.GoInt32));
                } else if (((((((44032 : go.GoInt32) <= _l : Bool) && (_l < (55204 : go.GoInt32) : Bool) : Bool) && ((4519 : go.GoInt32) < _v : Bool) : Bool) && (_v < (4547 : go.GoInt32) : Bool) : Bool) && ((((_l - (44032 : go.GoInt32) : go.GoInt32)) % (28 : go.GoInt32) : go.GoInt32) == (0 : go.GoInt32)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L450"
                    _rb._assignRune(_s, ((_l + _v : go.GoInt32) - (4519 : go.GoInt32) : go.GoInt32));
                } else {
                    _b[(_k : go.GoInt)] = _b[(_i : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L453"
                    _k++;
                };
            };
            _i++;
        };
        (@:checkr _rb ?? throw "null pointer dereference")._nrune = _k;
    }
    @:keep
    @:tdfield
    static public function _decomposeHangul( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _r:go.GoInt32):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        _r = (_r - ((44032 : go.GoInt32)) : go.GoInt32);
        var _x = (_r % (28 : go.GoInt32) : go.GoInt32);
        _r = (_r / ((28 : go.GoInt32)) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L415"
        _rb._appendRune(((4352 : go.GoInt32) + (_r / (21 : go.GoInt32) : go.GoInt32) : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L416"
        _rb._appendRune(((4449 : go.GoInt32) + (_r % (21 : go.GoInt32) : go.GoInt32) : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L417"
        if (_x != ((0 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L418"
            _rb._appendRune(((4519 : go.GoInt32) + _x : go.GoInt32));
        };
    }
    @:keep
    @:tdfield
    static public function _bytesAt( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _n:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        var _inf = ((@:checkr _rb ?? throw "null pointer dereference")._rune[(_n : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L304"
        return ((@:checkr _rb ?? throw "null pointer dereference")._byte.__slice__(_inf._pos, ((_inf._pos : go.GoInt) + (_inf._size : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _runeAt( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _n:go.GoInt):go.GoInt32 {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        var _inf = ((@:checkr _rb ?? throw "null pointer dereference")._rune[(_n : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(((@:checkr _rb ?? throw "null pointer dereference")._byte.__slice__(_inf._pos, (_inf._pos + _inf._size : go.GoUInt8)) : go.Slice<go.GoUInt8>)), _r:go.GoInt32 = __tmp__._0, __0:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L297"
        return _r;
    }
    @:keep
    @:tdfield
    static public function _assignRune( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _pos:go.GoInt, _r:go.GoInt32):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        var _bn = ((@:checkr _rb ?? throw "null pointer dereference")._rune[(_pos : go.GoInt)]._pos : go.GoUInt8);
        var _sz = (go._internal.unicode.utf8.Utf8_encoderune.encodeRune(((@:checkr _rb ?? throw "null pointer dereference")._byte.__slice__(_bn) : go.Slice<go.GoUInt8>), (_r : go.GoInt32)) : go.GoInt);
        (@:checkr _rb ?? throw "null pointer dereference")._rune[(_pos : go.GoInt)] = ({ _pos : _bn, _size : (_sz : go.GoUInt8) } : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
    }
    @:keep
    @:tdfield
    static public function _appendRune( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _r:go.GoInt32):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        var _bn = ((@:checkr _rb ?? throw "null pointer dereference")._nbyte : go.GoUInt8);
        var _sz = (go._internal.unicode.utf8.Utf8_encoderune.encodeRune(((@:checkr _rb ?? throw "null pointer dereference")._byte.__slice__(_bn) : go.Slice<go.GoUInt8>), (_r : go.GoInt32)) : go.GoInt);
        (@:checkr _rb ?? throw "null pointer dereference")._nbyte = ((@:checkr _rb ?? throw "null pointer dereference")._nbyte + ((4 : go.GoUInt8)) : go.GoUInt8);
        (@:checkr _rb ?? throw "null pointer dereference")._rune[((@:checkr _rb ?? throw "null pointer dereference")._nrune : go.GoInt)] = ({ _pos : _bn, _size : (_sz : go.GoUInt8) } : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L283"
        (@:checkr _rb ?? throw "null pointer dereference")._nrune++;
    }
    @:keep
    @:tdfield
    static public function _insertCGJ( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L274"
        _rb._insertSingle(({ _str : ("͏" : go.GoString) } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input), (0 : go.GoInt), ({ _size : (("͏" : go.GoString).length : go.GoUInt8) } : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties));
    }
    @:keep
    @:tdfield
    static public function _insertSingle( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _i:go.GoInt, _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L268"
        _src._copySlice(((@:checkr _rb ?? throw "null pointer dereference")._byte.__slice__((@:checkr _rb ?? throw "null pointer dereference")._nbyte) : go.Slice<go.GoUInt8>), _i, (_i + (_info._size : go.GoInt) : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L269"
        _rb._insertOrdered(_info?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _insertDecomposed( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _dcomp:go.Slice<go.GoUInt8>):_internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L250"
        (@:checkr _rb ?? throw "null pointer dereference")._tmpBytes._setBytes(_dcomp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L254"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_dcomp.length) : Bool)) {
                var _info = ((@:checkr _rb ?? throw "null pointer dereference")._f._info((@:checkr _rb ?? throw "null pointer dereference")._tmpBytes?.__copy__(), _i)?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L256"
                if (((_info.boundaryBefore() && ((@:checkr _rb ?? throw "null pointer dereference")._nrune > (0 : go.GoInt) : Bool) : Bool) && !_rb._doFlush() : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L257"
                    return (-1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr);
                };
                _i = (_i + (((@:checkr _rb ?? throw "null pointer dereference")._byte.__slice__((@:checkr _rb ?? throw "null pointer dereference")._nbyte) : go.Slice<go.GoUInt8>).__copyTo__((_dcomp.__slice__(_i, (_i + (_info._size : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>))) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L260"
                _rb._insertOrdered(_info?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L262"
        return (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr);
    }
    @:keep
    @:tdfield
    static public function _insertUnsafe( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _i:go.GoInt, _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L235"
        {
            var _rune = (_src._hangul(_i) : go.GoInt32);
            if (_rune != ((0 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L236"
                _rb._decomposeHangul(_rune);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L238"
        if (_info._hasDecomposition()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L240"
            _rb._insertDecomposed(_info.decomposition());
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L242"
            _rb._insertSingle(_src?.__copy__(), _i, _info?.__copy__());
        };
    }
    @:keep
    @:tdfield
    static public function _insertFlush( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _i:go.GoInt, _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties):_internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L219"
        {
            var _rune = (_src._hangul(_i) : go.GoInt32);
            if (_rune != ((0 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L220"
                _rb._decomposeHangul(_rune);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L221"
                return (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L223"
        if (_info._hasDecomposition()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L224"
            return _rb._insertDecomposed(_info.decomposition());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L226"
        _rb._insertSingle(_src?.__copy__(), _i, _info?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L227"
        return (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr);
    }
    @:keep
    @:tdfield
    static public function _insertOrdered( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        var _n = ((@:checkr _rb ?? throw "null pointer dereference")._nrune : go.GoInt);
        var _b = ((@:checkr _rb ?? throw "null pointer dereference")._rune.__slice__(0) : go.Slice<_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties>);
        var _cc = (_info._ccc : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L188"
        if ((_cc > (0 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L190"
            while ((_n > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L191"
                if ((_b[(_n - (1 : go.GoInt) : go.GoInt)]._ccc <= _cc : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L192"
                    break;
                };
_b[(_n : go.GoInt)] = _b[(_n - (1 : go.GoInt) : go.GoInt)];
                _n--;
            };
        };
        (@:checkr _rb ?? throw "null pointer dereference")._nrune = ((@:checkr _rb ?? throw "null pointer dereference")._nrune + ((1 : go.GoInt)) : go.GoInt);
        var _pos = ((@:checkr _rb ?? throw "null pointer dereference")._nbyte : go.GoUInt8);
        (@:checkr _rb ?? throw "null pointer dereference")._nbyte = ((@:checkr _rb ?? throw "null pointer dereference")._nbyte + ((4 : go.GoUInt8)) : go.GoUInt8);
        _info._pos = _pos;
        _b[(_n : go.GoInt)] = _info?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _flushCopy( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _buf:go.Slice<go.GoUInt8>):go.GoInt {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        var _p = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L173"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (@:checkr _rb ?? throw "null pointer dereference")._nrune : Bool)) {
                var _runep = ((@:checkr _rb ?? throw "null pointer dereference")._rune[(_i : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
_p = (_p + ((_buf.__slice__(_p) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _rb ?? throw "null pointer dereference")._byte.__slice__(_runep._pos, (_runep._pos + _runep._size : go.GoUInt8)) : go.Slice<go.GoUInt8>))) : go.GoInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L177"
        _rb._reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L178"
        return _p;
    }
    @:keep
    @:tdfield
    static public function _flush( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _out:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L160"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (@:checkr _rb ?? throw "null pointer dereference")._nrune : Bool)) {
                var _start = ((@:checkr _rb ?? throw "null pointer dereference")._rune[(_i : go.GoInt)]._pos : go.GoUInt8);
var _end = (_start + (@:checkr _rb ?? throw "null pointer dereference")._rune[(_i : go.GoInt)]._size : go.GoUInt8);
_out = (_out.__append__(...(((@:checkr _rb ?? throw "null pointer dereference")._byte.__slice__(_start, _end) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L165"
        _rb._reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L166"
        return _out;
    }
    @:keep
    @:tdfield
    static public function _doFlush( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Bool {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L140"
        if ((@:checkr _rb ?? throw "null pointer dereference")._f._composing) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L141"
            _rb._compose();
        };
        var _res = ((@:checkr _rb ?? throw "null pointer dereference")._flushF(_rb) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L144"
        _rb._reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L145"
        return _res;
    }
    @:keep
    @:tdfield
    static public function _reset( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        (@:checkr _rb ?? throw "null pointer dereference")._nrune = (0 : go.GoInt);
        (@:checkr _rb ?? throw "null pointer dereference")._nbyte = (0 : go.GoUInt8);
    }
    @:keep
    @:tdfield
    static public function _setFlusher( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _out:go.Slice<go.GoUInt8>, _f:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> -> Bool):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        (@:checkr _rb ?? throw "null pointer dereference")._out = _out;
        (@:checkr _rb ?? throw "null pointer dereference")._flushF = _f;
    }
    @:keep
    @:tdfield
    static public function _initString( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:go.GoString):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        (@:checkr _rb ?? throw "null pointer dereference")._f = (_internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L123"
        (@:checkr _rb ?? throw "null pointer dereference")._src._setString(_src?.__copy__());
        (@:checkr _rb ?? throw "null pointer dereference")._nsrc = (_src.length);
        (@:checkr _rb ?? throw "null pointer dereference")._ss = (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
    }
    @:keep
    @:tdfield
    static public function _init( _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> = _rb;
        (@:checkr _rb ?? throw "null pointer dereference")._f = (_internal.golangdotorg.x.text.unicode.norm.Norm__formtable._formTable[(_f : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L116"
        (@:checkr _rb ?? throw "null pointer dereference")._src._setBytes(_src);
        (@:checkr _rb ?? throw "null pointer dereference")._nsrc = (_src.length);
        (@:checkr _rb ?? throw "null pointer dereference")._ss = (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
    }
}
