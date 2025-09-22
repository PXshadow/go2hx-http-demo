package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(_internal.golangdotorg.x.net.http2.hpack.Hpack.Decoder_asInterface) class Decoder_static_extension {
    @:keep
    @:tdfield
    static public function _decodeString( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _u:_internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L510"
        if (!_u._isHuff) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L511"
            return { _0 : (_u._b : go.GoString)?.__copy__(), _1 : (null : go.Error) };
        };
        var _buf = (go.Go.typeAssert(_internal.golangdotorg.x.net.http2.hpack.Hpack__bufpool._bufPool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L514"
        _buf.reset();
        var _s:go.GoString = ("" : go.GoString);
        var _err = (_internal.golangdotorg.x.net.http2.hpack.Hpack__huffmandecode._huffmanDecode(_buf, (@:checkr _d ?? throw "null pointer dereference")._maxStrLen, _u._b) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L517"
        if (_err == null) {
            _s = (_buf.string() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L520"
        _buf.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L521"
        _internal.golangdotorg.x.net.http2.hpack.Hpack__bufpool._bufPool.put(new go.AnyInterface(go.Go.asInterface(_buf, _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L522"
        return { _0 : _s?.__copy__(), _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _readString( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _p:go.Slice<go.GoUInt8>):{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        var _u = ({} : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString), _remain = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L480"
        if ((_p.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L481"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _u?.__copy__(), _1 : _p, _2 : _internal.golangdotorg.x.net.http2.hpack.Hpack__errneedmore._errNeedMore };
                _u = __tmp__._0;
                _remain = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var _isHuff = ((_p[(0 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8)) : Bool);
        var __tmp__ = _internal.golangdotorg.x.net.http2.hpack.Hpack__readvarint._readVarInt((7 : go.GoUInt8), _p), _strLen:go.GoUInt64 = __tmp__._0, _p:go.Slice<go.GoUInt8> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L485"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L486"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _u?.__copy__(), _1 : _p, _2 : _err };
                _u = __tmp__._0;
                _remain = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L488"
        if ((((@:checkr _d ?? throw "null pointer dereference")._maxStrLen != (0 : go.GoInt)) && (_strLen > ((@:checkr _d ?? throw "null pointer dereference")._maxStrLen : go.GoUInt64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L494"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _u?.__copy__(), _1 : (null : go.Slice<go.GoUInt8>), _2 : _internal.golangdotorg.x.net.http2.hpack.Hpack_errstringlength.errStringLength };
                _u = __tmp__._0;
                _remain = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L496"
        if (((_p.length : go.GoUInt64) < _strLen : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L497"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _u?.__copy__(), _1 : _p, _2 : _internal.golangdotorg.x.net.http2.hpack.Hpack__errneedmore._errNeedMore };
                _u = __tmp__._0;
                _remain = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        _u._isHuff = _isHuff;
        _u._b = (_p.__slice__(0, _strLen) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L501"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _u?.__copy__(), _1 : (_p.__slice__(_strLen) : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
            _u = __tmp__._0;
            _remain = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _parseDynamicTableSizeUpdate( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>):go.Error {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L415"
        if ((!(@:checkr _d ?? throw "null pointer dereference")._firstField && ((@:checkr _d ?? throw "null pointer dereference")._dynTab._size > (0u32 : go.GoUInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L416"
            return go.Go.asInterface((new _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError(go._internal.errors.Errors_new_.new_(("dynamic table size update MUST occur at the beginning of a header block" : go.GoString))) : _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_decodingerrordotdecodingerror.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_decodingerrordotDecodingError);
        };
        var _buf = (@:checkr _d ?? throw "null pointer dereference")._buf;
        var __tmp__ = _internal.golangdotorg.x.net.http2.hpack.Hpack__readvarint._readVarInt((5 : go.GoUInt8), _buf), _size:go.GoUInt64 = __tmp__._0, _buf:go.Slice<go.GoUInt8> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L421"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L422"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L424"
        if ((_size > ((@:checkr _d ?? throw "null pointer dereference")._dynTab._allowedMaxSize : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L425"
            return go.Go.asInterface((new _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError(go._internal.errors.Errors_new_.new_(("dynamic table size update too large" : go.GoString))) : _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_decodingerrordotdecodingerror.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_decodingerrordotDecodingError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L427"
        (@:checkr _d ?? throw "null pointer dereference")._dynTab._setMaxSize((_size : go.GoUInt32));
        (@:checkr _d ?? throw "null pointer dereference")._buf = _buf;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L429"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _callEmit( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):go.Error {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L400"
        if ((@:checkr _d ?? throw "null pointer dereference")._maxStrLen != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L401"
            if ((((_hf.name.length) > (@:checkr _d ?? throw "null pointer dereference")._maxStrLen : Bool) || ((_hf.value.length) > (@:checkr _d ?? throw "null pointer dereference")._maxStrLen : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L402"
                return _internal.golangdotorg.x.net.http2.hpack.Hpack_errstringlength.errStringLength;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L405"
        if ((@:checkr _d ?? throw "null pointer dereference")._emitEnabled) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L406"
            (@:checkr _d ?? throw "null pointer dereference")._emit(_hf?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L408"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _parseFieldLiteral( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _n:go.GoUInt8, _it:_internal.golangdotorg.x.net.http2.hpack.Hpack_t_indextype.T_indexType):go.Error {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        var _buf = (@:checkr _d ?? throw "null pointer dereference")._buf;
        var __tmp__ = _internal.golangdotorg.x.net.http2.hpack.Hpack__readvarint._readVarInt(_n, _buf), _nameIdx:go.GoUInt64 = __tmp__._0, _buf:go.Slice<go.GoUInt8> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L356"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L357"
            return _err;
        };
        var _hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField = ({} : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField);
        var _wantStr = ((@:checkr _d ?? throw "null pointer dereference")._emitEnabled || _it._indexed() : Bool);
        var _undecodedName:_internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString = ({} : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L363"
        if ((_nameIdx > (0i64 : go.GoUInt64) : Bool)) {
            var __tmp__ = _d._at(_nameIdx), _ihf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L365"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L366"
                return go.Go.asInterface((new _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError(go.Go.asInterface((_nameIdx : _internal.golangdotorg.x.net.http2.hpack.Hpack_invalidindexerror.InvalidIndexError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_invalidindexerrordotinvalidindexerror.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_invalidindexerrordotInvalidIndexError)) : _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_decodingerrordotdecodingerror.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_decodingerrordotDecodingError);
            };
            _hf.name = _ihf.name?.__copy__();
        } else {
            {
                var __tmp__ = _d._readString(_buf);
                _undecodedName = @:tmpset0 __tmp__._0?.__copy__();
                _buf = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L371"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L372"
                return _err;
            };
        };
        var __tmp__ = _d._readString(_buf), _undecodedValue:_internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString = __tmp__._0, _buf:go.Slice<go.GoUInt8> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L376"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L377"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L379"
        if (_wantStr) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L380"
            if ((_nameIdx <= (0i64 : go.GoUInt64) : Bool)) {
                {
                    var __tmp__ = _d._decodeString(_undecodedName?.__copy__());
                    _hf.name = @:tmpset0 __tmp__._0?.__copy__();
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L382"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L383"
                    return _err;
                };
            };
            {
                var __tmp__ = _d._decodeString(_undecodedValue?.__copy__());
                _hf.value = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L387"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L388"
                return _err;
            };
        };
        (@:checkr _d ?? throw "null pointer dereference")._buf = _buf;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L392"
        if (_it._indexed()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L393"
            (@:checkr _d ?? throw "null pointer dereference")._dynTab._add(_hf?.__copy__());
        };
        _hf.sensitive = _it._sensitive();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L396"
        return _d._callEmit(_hf?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _parseFieldIndexed( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>):go.Error {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        var _buf = (@:checkr _d ?? throw "null pointer dereference")._buf;
        var __tmp__ = _internal.golangdotorg.x.net.http2.hpack.Hpack__readvarint._readVarInt((7 : go.GoUInt8), _buf), _idx:go.GoUInt64 = __tmp__._0, _buf:go.Slice<go.GoUInt8> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L341"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L342"
            return _err;
        };
        var __tmp__ = _d._at(_idx), _hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L345"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L346"
            return go.Go.asInterface((new _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError(go.Go.asInterface((_idx : _internal.golangdotorg.x.net.http2.hpack.Hpack_invalidindexerror.InvalidIndexError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_invalidindexerrordotinvalidindexerror.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_invalidindexerrordotInvalidIndexError)) : _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_decodingerrordotdecodingerror.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_decodingerrordotDecodingError);
        };
        (@:checkr _d ?? throw "null pointer dereference")._buf = _buf;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L349"
        return _d._callEmit(({ name : _hf.name?.__copy__(), value : _hf.value?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField));
    }
    @:keep
    @:tdfield
    static public function _parseHeaderFieldRepr( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>):go.Error {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        var _b = ((@:checkr _d ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L306"
        if ((_b & (128 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L311"
            return _d._parseFieldIndexed();
        } else if ((_b & (192 : go.GoUInt8) : go.GoUInt8) == ((64 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L316"
            return _d._parseFieldLiteral((6 : go.GoUInt8), (0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_indextype.T_indexType));
        } else if ((_b & (240 : go.GoUInt8) : go.GoUInt8) == ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L321"
            return _d._parseFieldLiteral((4 : go.GoUInt8), (1 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_indextype.T_indexType));
        } else if ((_b & (240 : go.GoUInt8) : go.GoUInt8) == ((16 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L326"
            return _d._parseFieldLiteral((4 : go.GoUInt8), (2 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_indextype.T_indexType));
        } else if ((_b & (224 : go.GoUInt8) : go.GoUInt8) == ((32 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L331"
            return _d._parseDynamicTableSizeUpdate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L334"
        return go.Go.asInterface((new _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError(go._internal.errors.Errors_new_.new_(("invalid encoding" : go.GoString))) : _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_decodingerrordotdecodingerror.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_decodingerrordotDecodingError);
    }
    @:keep
    @:tdfield
    static public function write( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L245"
        if ((_p.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L249"
            return { _0 : _n, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L253"
        if ((@:checkr _d ?? throw "null pointer dereference")._saveBuf.len() == ((0 : go.GoInt))) {
            (@:checkr _d ?? throw "null pointer dereference")._buf = _p;
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L256"
            (@:checkr _d ?? throw "null pointer dereference")._saveBuf.write(_p);
            (@:checkr _d ?? throw "null pointer dereference")._buf = (@:checkr _d ?? throw "null pointer dereference")._saveBuf.bytes();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L258"
            (@:checkr _d ?? throw "null pointer dereference")._saveBuf.reset();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L261"
        while ((((@:checkr _d ?? throw "null pointer dereference")._buf.length) > (0 : go.GoInt) : Bool)) {
            _err = _d._parseHeaderFieldRepr();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L263"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _internal.golangdotorg.x.net.http2.hpack.Hpack__errneedmore._errNeedMore;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L270"
                if ((((@:checkr _d ?? throw "null pointer dereference")._maxStrLen != (0 : go.GoInt)) && (((@:checkr _d ?? throw "null pointer dereference")._buf.length : go.GoInt64) > ((2i64 : go.GoInt64) * ((((@:checkr _d ?? throw "null pointer dereference")._maxStrLen : go.GoInt64) + (8i64 : go.GoInt64) : go.GoInt64)) : go.GoInt64) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L271"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _internal.golangdotorg.x.net.http2.hpack.Hpack_errstringlength.errStringLength };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L273"
                (@:checkr _d ?? throw "null pointer dereference")._saveBuf.write((@:checkr _d ?? throw "null pointer dereference")._buf);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L274"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_p.length), _1 : (null : go.Error) };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            (@:checkr _d ?? throw "null pointer dereference")._firstField = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L277"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L278"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L281"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_p.length), _1 : _err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function close( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>):go.Error {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L236"
        if (((@:checkr _d ?? throw "null pointer dereference")._saveBuf.len() > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L237"
            (@:checkr _d ?? throw "null pointer dereference")._saveBuf.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L238"
            return go.Go.asInterface((new _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError(go._internal.errors.Errors_new_.new_(("truncated headers" : go.GoString))) : _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_decodingerrordotdecodingerror.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_decodingerrordotDecodingError);
        };
        (@:checkr _d ?? throw "null pointer dereference")._firstField = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L241"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function decodeFull( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>; var _1 : go.Error; } {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _hf:go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField> = (null : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
            var _saveFunc = ((@:checkr _d ?? throw "null pointer dereference")._emit : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField -> Void);
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        (@:checkr _d ?? throw "null pointer dereference")._emit = _saveFunc;
                    };
                    a();
                }) });
            };
            (@:checkr _d ?? throw "null pointer dereference")._emit = function(_f:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):Void {
                _hf = (_hf.__append__(_f?.__copy__()) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L223"
            {
                var __tmp__ = _d.write(_p), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L224"
                    {
                        final __ret__:{ var _0 : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>; var _1 : go.Error; } = { _0 : (null : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>), _1 : _err };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L226"
            {
                var _err = (_d.close() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L227"
                    {
                        final __ret__:{ var _0 : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>; var _1 : go.Error; } = { _0 : (null : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>), _1 : _err };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L229"
            {
                final __ret__:{ var _0 : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>; var _1 : go.Error; } = { _0 : _hf, _1 : (null : go.Error) };
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : (null : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>), _1 : (null : go.Error) };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : (null : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _at( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _i:go.GoUInt64):{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField; var _1 : Bool; } {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        var _hf = ({} : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L198"
        if (_i == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L199"
            return { _0 : _hf, _1 : _ok };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L201"
        if ((_i <= (_internal.golangdotorg.x.net.http2.hpack.Hpack__statictable._staticTable._len() : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L202"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField; var _1 : Bool; } = { _0 : (@:checkr _internal.golangdotorg.x.net.http2.hpack.Hpack__statictable._staticTable ?? throw "null pointer dereference")._ents[((_i - (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)], _1 : true };
                _hf = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L204"
        if ((_i > (_d._maxTableIndex() : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L205"
            return { _0 : _hf, _1 : _ok };
        };
        var _dt = ((@:checkr _d ?? throw "null pointer dereference")._dynTab._table?.__copy__() : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L211"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField; var _1 : Bool; } = { _0 : _dt._ents[(_dt._len() - (((_i : go.GoInt) - _internal.golangdotorg.x.net.http2.hpack.Hpack__statictable._staticTable._len() : go.GoInt)) : go.GoInt)], _1 : true };
            _hf = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _maxTableIndex( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>):go.GoInt {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L193"
        return ((@:checkr _d ?? throw "null pointer dereference")._dynTab._table._len() + _internal.golangdotorg.x.net.http2.hpack.Hpack__statictable._staticTable._len() : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function setAllowedMaxDynamicTableSize( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _v:go.GoUInt32):Void {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        (@:checkr _d ?? throw "null pointer dereference")._dynTab._allowedMaxSize = _v;
    }
    @:keep
    @:tdfield
    static public function setMaxDynamicTableSize( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _v:go.GoUInt32):Void {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L150"
        (@:checkr _d ?? throw "null pointer dereference")._dynTab._setMaxSize(_v);
    }
    @:keep
    @:tdfield
    static public function emitEnabled( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>):Bool {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L144"
        return (@:checkr _d ?? throw "null pointer dereference")._emitEnabled;
    }
    @:keep
    @:tdfield
    static public function setEmitEnabled( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _v:Bool):Void {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        (@:checkr _d ?? throw "null pointer dereference")._emitEnabled = _v;
    }
    @:keep
    @:tdfield
    static public function setEmitFunc( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _emitFunc:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField -> Void):Void {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        (@:checkr _d ?? throw "null pointer dereference")._emit = _emitFunc;
    }
    @:keep
    @:tdfield
    static public function setMaxStringLength( _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, _n:go.GoInt):Void {
        @:recv var _d:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = _d;
        (@:checkr _d ?? throw "null pointer dereference")._maxStrLen = _n;
    }
}
