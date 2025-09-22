package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_decompressor_asInterface) class T_decompressor_static_extension {
    @:keep
    @:tdfield
    static public function reset( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>, _r:go._internal.io.Io_reader.Reader, _dict:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        {
            var __tmp__ = ({ _rBuf : (@:checkr _f ?? throw "null pointer dereference")._rBuf, _bits : (@:checkr _f ?? throw "null pointer dereference")._bits, _codebits : (@:checkr _f ?? throw "null pointer dereference")._codebits, _dict : (@:checkr _f ?? throw "null pointer dereference")._dict?.__copy__(), _step : @:selector_x_ident2 go._internal.compress.flate.Flate_t_decompressor_static_extension.T_decompressor_static_extension._nextBlock } : go._internal.compress.flate.Flate_t_decompressor.T_decompressor);
            var x = (_f : go._internal.compress.flate.Flate_t_decompressor.T_decompressor);
            x._r = __tmp__?._r;
            x._rBuf = __tmp__?._rBuf;
            x._roffset = __tmp__?._roffset;
            x._b = __tmp__?._b;
            x._nb = __tmp__?._nb;
            x._h1 = __tmp__?._h1;
            x._h2 = __tmp__?._h2;
            x._bits = __tmp__?._bits;
            x._codebits = __tmp__?._codebits;
            x._dict = __tmp__?._dict;
            x._buf = __tmp__?._buf;
            x._step = __tmp__?._step;
            x._stepState = __tmp__?._stepState;
            x._final = __tmp__?._final;
            x._err = __tmp__?._err;
            x._toRead = __tmp__?._toRead;
            x._hl = __tmp__?._hl;
            x._hd = __tmp__?._hd;
            x._copyLen = __tmp__?._copyLen;
            x._copyDist = __tmp__?._copyDist;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L794"
        _f._makeReader(_r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L795"
        (@:checkr _f ?? throw "null pointer dereference")._dict._init((32768 : go.GoInt), _dict);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L796"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _makeReader( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>, _r:go._internal.io.Io_reader.Reader):Void {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L751"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _r;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_readerdotreader.__type__godot_internaldotcompressdotflatedotFlate_readerdotReader) : go._internal.compress.flate.Flate_reader.Reader), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.compress.flate.Flate_reader.Reader), _1 : false };
            }, _rr = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                (@:checkr _f ?? throw "null pointer dereference")._rBuf = null;
                (@:checkr _f ?? throw "null pointer dereference")._r = _rr;
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L754"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L757"
        if (({
            final value = (@:checkr _f ?? throw "null pointer dereference")._rBuf;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L758"
            (@:checkr _f ?? throw "null pointer dereference")._rBuf.reset(_r);
        } else {
            (@:checkr _f ?? throw "null pointer dereference")._rBuf = go._internal.bufio.Bufio_newreader.newReader(_r);
        };
        (@:checkr _f ?? throw "null pointer dereference")._r = go.Go.asInterface((@:checkr _f ?? throw "null pointer dereference")._rBuf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }));
    }
    @:keep
    @:tdfield
    static public function _huffSym( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>, _h:go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        var _n = ((@:checkr _h ?? throw "null pointer dereference")._min : go.GoUInt);
        var __tv0 = ((@:checkr _f ?? throw "null pointer dereference")._nb : go.GoUInt), __tv1 = ((@:checkr _f ?? throw "null pointer dereference")._b : go.GoUInt32);
var _b = __tv1, _nb = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L718"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L719"
            while ((_nb < _n : Bool)) {
                var __tmp__ = (@:checkr _f ?? throw "null pointer dereference")._r.readByte(), _c:go.GoUInt8 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L721"
                if (_err != null) {
                    (@:checkr _f ?? throw "null pointer dereference")._b = _b;
                    (@:checkr _f ?? throw "null pointer dereference")._nb = _nb;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L724"
                    return { _0 : (0 : go.GoInt), _1 : go._internal.compress.flate.Flate__noeof._noEOF(_err) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L726"
                (@:checkr _f ?? throw "null pointer dereference")._roffset++;
                _b = (_b | (((_c : go.GoUInt32) << ((_nb & (31u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt32)) : go.GoUInt32);
                _nb = (_nb + ((8u32 : go.GoUInt)) : go.GoUInt);
            };
            var _chunk = ((@:checkr _h ?? throw "null pointer dereference")._chunks[((_b & (511u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoUInt32);
            _n = ((_chunk & (15u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L732"
            if ((_n > (9u32 : go.GoUInt) : Bool)) {
                _chunk = (@:checkr _h ?? throw "null pointer dereference")._links[((_chunk >> (4i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)][((((_b >> (9i64 : go.GoUInt64) : go.GoUInt32)) & (@:checkr _h ?? throw "null pointer dereference")._linkMask : go.GoUInt32) : go.GoInt)];
                _n = ((_chunk & (15u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L736"
            if ((_n <= _nb : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L737"
                if (_n == ((0u32 : go.GoUInt))) {
                    (@:checkr _f ?? throw "null pointer dereference")._b = _b;
                    (@:checkr _f ?? throw "null pointer dereference")._nb = _nb;
                    (@:checkr _f ?? throw "null pointer dereference")._err = go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L741"
                    return { _0 : (0 : go.GoInt), _1 : (@:checkr _f ?? throw "null pointer dereference")._err };
                };
                (@:checkr _f ?? throw "null pointer dereference")._b = (_b >> ((_n & (31u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt32);
                (@:checkr _f ?? throw "null pointer dereference")._nb = (_nb - _n : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L745"
                return { _0 : ((_chunk >> (4i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _moreBits( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>):go.Error {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        var __tmp__ = (@:checkr _f ?? throw "null pointer dereference")._r.readByte(), _c:go.GoUInt8 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L698"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L699"
            return go._internal.compress.flate.Flate__noeof._noEOF(_err);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L701"
        (@:checkr _f ?? throw "null pointer dereference")._roffset++;
        (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b | (((_c : go.GoUInt32) << (@:checkr _f ?? throw "null pointer dereference")._nb : go.GoUInt32)) : go.GoUInt32);
        (@:checkr _f ?? throw "null pointer dereference")._nb = ((@:checkr _f ?? throw "null pointer dereference")._nb + ((8u32 : go.GoUInt)) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L704"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _finishBlock( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>):Void {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L679"
        if ((@:checkr _f ?? throw "null pointer dereference")._final) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L680"
            if (((@:checkr _f ?? throw "null pointer dereference")._dict._availRead() > (0 : go.GoInt) : Bool)) {
                (@:checkr _f ?? throw "null pointer dereference")._toRead = (@:checkr _f ?? throw "null pointer dereference")._dict._readFlush();
            };
            (@:checkr _f ?? throw "null pointer dereference")._err = go._internal.io.Io_eof.eOF;
        };
        (@:checkr _f ?? throw "null pointer dereference")._step = @:selector_x_ident2 go._internal.compress.flate.Flate_t_decompressor_static_extension.T_decompressor_static_extension._nextBlock;
    }
    @:keep
    @:tdfield
    static public function _copyData( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>):Void {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        var _buf = (@:checkr _f ?? throw "null pointer dereference")._dict._writeSlice();
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L657"
        if (((_buf.length) > (@:checkr _f ?? throw "null pointer dereference")._copyLen : Bool)) {
            _buf = (_buf.__slice__(0, (@:checkr _f ?? throw "null pointer dereference")._copyLen) : go.Slice<go.GoUInt8>);
        };
        var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _f ?? throw "null pointer dereference")._r, _buf), _cnt:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        (@:checkr _f ?? throw "null pointer dereference")._roffset = ((@:checkr _f ?? throw "null pointer dereference")._roffset + ((_cnt : go.GoInt64)) : go.GoInt64);
        (@:checkr _f ?? throw "null pointer dereference")._copyLen = ((@:checkr _f ?? throw "null pointer dereference")._copyLen - (_cnt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L664"
        (@:checkr _f ?? throw "null pointer dereference")._dict._writeMark(_cnt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L665"
        if (_err != null) {
            (@:checkr _f ?? throw "null pointer dereference")._err = go._internal.compress.flate.Flate__noeof._noEOF(_err);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L667"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L670"
        if ((((@:checkr _f ?? throw "null pointer dereference")._dict._availWrite() == (0 : go.GoInt)) || ((@:checkr _f ?? throw "null pointer dereference")._copyLen > (0 : go.GoInt) : Bool) : Bool)) {
            (@:checkr _f ?? throw "null pointer dereference")._toRead = (@:checkr _f ?? throw "null pointer dereference")._dict._readFlush();
            (@:checkr _f ?? throw "null pointer dereference")._step = @:selector_x_ident2 go._internal.compress.flate.Flate_t_decompressor_static_extension.T_decompressor_static_extension._copyData;
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L673"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L675"
        _f._finishBlock();
    }
    @:keep
    @:tdfield
    static public function _dataBlock( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>):Void {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._nb = (0u32 : go.GoUInt);
        (@:checkr _f ?? throw "null pointer dereference")._b = (0u32 : go.GoUInt32);
        var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _f ?? throw "null pointer dereference")._r, ((@:checkr _f ?? throw "null pointer dereference")._buf.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>)), _nr:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        (@:checkr _f ?? throw "null pointer dereference")._roffset = ((@:checkr _f ?? throw "null pointer dereference")._roffset + ((_nr : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L632"
        if (_err != null) {
            (@:checkr _f ?? throw "null pointer dereference")._err = go._internal.compress.flate.Flate__noeof._noEOF(_err);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L634"
            return;
        };
        var _n = (((@:checkr _f ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] : go.GoInt) | (((@:checkr _f ?? throw "null pointer dereference")._buf[(1 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) : go.GoInt);
        var _nn = (((@:checkr _f ?? throw "null pointer dereference")._buf[(2 : go.GoInt)] : go.GoInt) | (((@:checkr _f ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L638"
        if ((_nn : go.GoUInt16) != ((-1 ^ _n : go.GoUInt16))) {
            (@:checkr _f ?? throw "null pointer dereference")._err = go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L640"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L643"
        if (_n == ((0 : go.GoInt))) {
            (@:checkr _f ?? throw "null pointer dereference")._toRead = (@:checkr _f ?? throw "null pointer dereference")._dict._readFlush();
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L645"
            _f._finishBlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L646"
            return;
        };
        (@:checkr _f ?? throw "null pointer dereference")._copyLen = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L650"
        _f._copyData();
    }
    @:keep
    @:tdfield
    static public function _huffmanBlock( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>):Void {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        var _extra_99:go.GoInt = (0 : go.GoInt);
        var _dist_97:go.GoInt = (0 : go.GoInt);
        var _length_96:go.GoInt = (0 : go.GoInt);
        var _err_94:go.Error = (null : go.Error);
        var _cnt_100:go.GoInt = (0 : go.GoInt);
        var _nb_98:go.GoUInt = (0 : go.GoUInt);
        var _n_95:go.GoUInt = (0 : go.GoUInt);
        var _v_93:go.GoInt = (0 : go.GoInt);
        var _stateDict_92 = 1i64;
        var _stateInit_91 = 0i64;
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 5628278i64;
                } else if (__value__ == (5628278i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L485"
                    {
                        final __value__ = (@:checkr _f ?? throw "null pointer dereference")._stepState;
                        if (__value__ == ((0 : go.GoInt))) {
                            _gotoNext = 5628300i64;
                        } else if (__value__ == ((1 : go.GoInt))) {
                            _gotoNext = 5628336i64;
                        } else {
                            _gotoNext = 5628375i64;
                        };
                    };
                } else if (__value__ == (5628300i64)) {
                    _gotoNext = 5628375i64;
                } else if (__value__ == (5628336i64)) {
                    _gotoNext = 5630481i64;
                } else if (__value__ == (5628375i64)) {
                    _gotoNext = 5628375i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L494"
                    {
                        _gotoNext = 5628464i64;
                    };
                } else if (__value__ == (5628464i64)) {
                    {
                        var __tmp__ = _f._huffSym((@:checkr _f ?? throw "null pointer dereference")._hl);
                        _v_93 = @:tmpset0 __tmp__._0;
                        _err_94 = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L496"
                    if (_err_94 != null) {
                        _gotoNext = 5628510i64;
                    } else {
                        _gotoNext = 5628543i64;
                    };
                } else if (__value__ == (5628510i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._err = _err_94;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L498"
                    return;
                    _gotoNext = 5628543i64;
                } else if (__value__ == (5628543i64)) {
                    _gotoNext = 5628597i64;
                } else if (__value__ == (5628597i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L502"
                    if ((_v_93 < (256 : go.GoInt) : Bool)) {
                        _gotoNext = 5628608i64;
                    } else if (_v_93 == ((256 : go.GoInt))) {
                        _gotoNext = 5628826i64;
                    } else if ((_v_93 < (265 : go.GoInt) : Bool)) {
                        _gotoNext = 5628912i64;
                    } else if ((_v_93 < (269 : go.GoInt) : Bool)) {
                        _gotoNext = 5628963i64;
                    } else if ((_v_93 < (273 : go.GoInt) : Bool)) {
                        _gotoNext = 5629019i64;
                    } else if ((_v_93 < (277 : go.GoInt) : Bool)) {
                        _gotoNext = 5629075i64;
                    } else if ((_v_93 < (281 : go.GoInt) : Bool)) {
                        _gotoNext = 5629131i64;
                    } else if ((_v_93 < (285 : go.GoInt) : Bool)) {
                        _gotoNext = 5629189i64;
                    } else if ((_v_93 < (286 : go.GoInt) : Bool)) {
                        _gotoNext = 5629248i64;
                    } else {
                        _gotoNext = 5629295i64;
                    };
                } else if (__value__ == (5628608i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L504"
                    (@:checkr _f ?? throw "null pointer dereference")._dict._writeByte((_v_93 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L505"
                    if ((@:checkr _f ?? throw "null pointer dereference")._dict._availWrite() == ((0 : go.GoInt))) {
                        _gotoNext = 5628682i64;
                    } else {
                        _gotoNext = 5628807i64;
                    };
                } else if (__value__ == (5628682i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._toRead = (@:checkr _f ?? throw "null pointer dereference")._dict._readFlush();
                    (@:checkr _f ?? throw "null pointer dereference")._step = @:selector_x_ident2 go._internal.compress.flate.Flate_t_decompressor_static_extension.T_decompressor_static_extension._huffmanBlock;
                    (@:checkr _f ?? throw "null pointer dereference")._stepState = (0 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L509"
                    return;
                    _gotoNext = 5628807i64;
                } else if (__value__ == (5628807i64)) {
                    _gotoNext = 5628375i64;
                } else if (__value__ == (5628826i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L513"
                    _f._finishBlock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L514"
                    return;
                    _gotoNext = 5629360i64;
                } else if (__value__ == (5628912i64)) {
                    _length_96 = (_v_93 - (254 : go.GoInt) : go.GoInt);
                    _n_95 = (0u32 : go.GoUInt);
                    _gotoNext = 5629360i64;
                } else if (__value__ == (5628963i64)) {
                    _length_96 = ((_v_93 * (2 : go.GoInt) : go.GoInt) - (519 : go.GoInt) : go.GoInt);
                    _n_95 = (1u32 : go.GoUInt);
                    _gotoNext = 5629360i64;
                } else if (__value__ == (5629019i64)) {
                    _length_96 = ((_v_93 * (4 : go.GoInt) : go.GoInt) - (1057 : go.GoInt) : go.GoInt);
                    _n_95 = (2u32 : go.GoUInt);
                    _gotoNext = 5629360i64;
                } else if (__value__ == (5629075i64)) {
                    _length_96 = ((_v_93 * (8 : go.GoInt) : go.GoInt) - (2149 : go.GoInt) : go.GoInt);
                    _n_95 = (3u32 : go.GoUInt);
                    _gotoNext = 5629360i64;
                } else if (__value__ == (5629131i64)) {
                    _length_96 = ((_v_93 * (16 : go.GoInt) : go.GoInt) - (4365 : go.GoInt) : go.GoInt);
                    _n_95 = (4u32 : go.GoUInt);
                    _gotoNext = 5629360i64;
                } else if (__value__ == (5629189i64)) {
                    _length_96 = ((_v_93 * (32 : go.GoInt) : go.GoInt) - (8861 : go.GoInt) : go.GoInt);
                    _n_95 = (5u32 : go.GoUInt);
                    _gotoNext = 5629360i64;
                } else if (__value__ == (5629248i64)) {
                    _length_96 = (258 : go.GoInt);
                    _n_95 = (0u32 : go.GoUInt);
                    _gotoNext = 5629360i64;
                } else if (__value__ == (5629295i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._err = go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L539"
                    return;
                    _gotoNext = 5629360i64;
                } else if (__value__ == (5629360i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L541"
                    if ((_n_95 > (0u32 : go.GoUInt) : Bool)) {
                        _gotoNext = 5629369i64;
                    } else {
                        _gotoNext = 5629541i64;
                    };
                } else if (__value__ == (5629369i64)) {
                    0i64;
                    _gotoNext = 5629374i64;
                } else if (__value__ == (5629374i64)) {
                    //"file:///#L0"
                    if (((@:checkr _f ?? throw "null pointer dereference")._nb < _n_95 : Bool)) {
                        _gotoNext = 5629387i64;
                    } else {
                        _gotoNext = 5629472i64;
                    };
                } else if (__value__ == (5629387i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L543"
                    {
                        _err_94 = _f._moreBits();
                        if (_err_94 != null) {
                            _gotoNext = 5629427i64;
                        } else {
                            _gotoNext = 5629374i64;
                        };
                    };
                } else if (__value__ == (5629427i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._err = _err_94;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L545"
                    return;
                    _gotoNext = 5629374i64;
                } else if (__value__ == (5629472i64)) {
                    _length_96 = (_length_96 + ((((@:checkr _f ?? throw "null pointer dereference")._b & (((1u32 : go.GoUInt32) << _n_95 : go.GoUInt32) - (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt32) : go.GoInt)) : go.GoInt);
                    (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> (_n_95) : go.GoUInt32);
                    (@:checkr _f ?? throw "null pointer dereference")._nb = ((@:checkr _f ?? throw "null pointer dereference")._nb - (_n_95) : go.GoUInt);
                    _gotoNext = 5629541i64;
                } else if (__value__ == (5629541i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L554"
                    if (({
                        final value = (@:checkr _f ?? throw "null pointer dereference")._hd;
                        (value == null || (value : Dynamic).__nil__);
                    })) {
                        _gotoNext = 5629571i64;
                    } else {
                        _gotoNext = 5629759i64;
                    };
                } else if (__value__ == (5629571i64)) {
                    0i64;
                    _gotoNext = 5629576i64;
                } else if (__value__ == (5629576i64)) {
                    //"file:///#L0"
                    if (((@:checkr _f ?? throw "null pointer dereference")._nb < (5u32 : go.GoUInt) : Bool)) {
                        _gotoNext = 5629589i64;
                    } else {
                        _gotoNext = 5629674i64;
                    };
                } else if (__value__ == (5629589i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L556"
                    {
                        _err_94 = _f._moreBits();
                        if (_err_94 != null) {
                            _gotoNext = 5629629i64;
                        } else {
                            _gotoNext = 5629576i64;
                        };
                    };
                } else if (__value__ == (5629629i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._err = _err_94;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L558"
                    return;
                    _gotoNext = 5629576i64;
                } else if (__value__ == (5629674i64)) {
                    _dist_97 = (go._internal.math.bits.Bits_reverse8.reverse8(((((@:checkr _f ?? throw "null pointer dereference")._b & (31u32 : go.GoUInt32) : go.GoUInt32) << (3i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8)) : go.GoInt);
                    (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> ((5i64 : go.GoUInt64)) : go.GoUInt32);
                    (@:checkr _f ?? throw "null pointer dereference")._nb = ((@:checkr _f ?? throw "null pointer dereference")._nb - ((5u32 : go.GoUInt)) : go.GoUInt);
                    _gotoNext = 5629848i64;
                } else if (__value__ == (5629759i64)) {
                    _gotoNext = 5629759i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L565"
                    {
                        {
                            var __tmp__ = _f._huffSym((@:checkr _f ?? throw "null pointer dereference")._hd);
                            _dist_97 = @:tmpset0 __tmp__._0;
                            _err_94 = @:tmpset0 __tmp__._1;
                        };
                        if (_err_94 != null) {
                            _gotoNext = 5629807i64;
                        } else {
                            _gotoNext = 5629848i64;
                        };
                    };
                } else if (__value__ == (5629807i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._err = _err_94;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L567"
                    return;
                    _gotoNext = 5629848i64;
                } else if (__value__ == (5629848i64)) {
                    _gotoNext = 5629848i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L571"
                    if ((_dist_97 < (4 : go.GoInt) : Bool)) {
                        _gotoNext = 5629859i64;
                    } else if ((_dist_97 < (30 : go.GoInt) : Bool)) {
                        _gotoNext = 5629886i64;
                    } else {
                        _gotoNext = 5630216i64;
                    };
                } else if (__value__ == (5629859i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L573"
                    _dist_97++;
                    _gotoNext = 5630334i64;
                } else if (__value__ == (5629886i64)) {
                    _nb_98 = (((_dist_97 - (2 : go.GoInt) : go.GoInt) : go.GoUInt) >> (1i64 : go.GoUInt64) : go.GoUInt);
                    _extra_99 = (((_dist_97 & (1 : go.GoInt) : go.GoInt)) << _nb_98 : go.GoInt);
                    0i64;
                    _gotoNext = 5630019i64;
                } else if (__value__ == (5630019i64)) {
                    //"file:///#L0"
                    if (((@:checkr _f ?? throw "null pointer dereference")._nb < _nb_98 : Bool)) {
                        _gotoNext = 5630033i64;
                    } else {
                        _gotoNext = 5630118i64;
                    };
                } else if (__value__ == (5630033i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L579"
                    {
                        _err_94 = _f._moreBits();
                        if (_err_94 != null) {
                            _gotoNext = 5630073i64;
                        } else {
                            _gotoNext = 5630019i64;
                        };
                    };
                } else if (__value__ == (5630073i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._err = _err_94;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L581"
                    return;
                    _gotoNext = 5630019i64;
                } else if (__value__ == (5630118i64)) {
                    _extra_99 = (_extra_99 | ((((@:checkr _f ?? throw "null pointer dereference")._b & (((1u32 : go.GoUInt32) << _nb_98 : go.GoUInt32) - (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt32) : go.GoInt)) : go.GoInt);
                    (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> (_nb_98) : go.GoUInt32);
                    (@:checkr _f ?? throw "null pointer dereference")._nb = ((@:checkr _f ?? throw "null pointer dereference")._nb - (_nb_98) : go.GoUInt);
                    _dist_97 = ((((1 : go.GoInt) << ((_nb_98 + (1u32 : go.GoUInt) : go.GoUInt)) : go.GoInt) + (1 : go.GoInt) : go.GoInt) + _extra_99 : go.GoInt);
                    _gotoNext = 5630334i64;
                } else if (__value__ == (5630216i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._err = go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L590"
                    return;
                    _gotoNext = 5630334i64;
                } else if (__value__ == (5630334i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L594"
                    if ((_dist_97 > (@:checkr _f ?? throw "null pointer dereference")._dict._histSize() : Bool)) {
                        _gotoNext = 5630362i64;
                    } else {
                        _gotoNext = 5630421i64;
                    };
                } else if (__value__ == (5630362i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._err = go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L596"
                    return;
                    _gotoNext = 5630421i64;
                } else if (__value__ == (5630421i64)) {
                    {
                        final __tmp__0 = _length_96;
                        final __tmp__1 = _dist_97;
                        (@:checkr _f ?? throw "null pointer dereference")._copyLen = @:binopAssign __tmp__0;
                        (@:checkr _f ?? throw "null pointer dereference")._copyDist = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 5630481i64;
                } else if (__value__ == (5630481i64)) {
                    _gotoNext = 5630481i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L605"
                    {
                        _gotoNext = 5630556i64;
                    };
                } else if (__value__ == (5630556i64)) {
                    _cnt_100 = (@:checkr _f ?? throw "null pointer dereference")._dict._tryWriteCopy((@:checkr _f ?? throw "null pointer dereference")._copyDist, (@:checkr _f ?? throw "null pointer dereference")._copyLen);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L607"
                    if (_cnt_100 == ((0 : go.GoInt))) {
                        _gotoNext = 5630624i64;
                    } else {
                        _gotoNext = 5630681i64;
                    };
                } else if (__value__ == (5630624i64)) {
                    _cnt_100 = (@:checkr _f ?? throw "null pointer dereference")._dict._writeCopy((@:checkr _f ?? throw "null pointer dereference")._copyDist, (@:checkr _f ?? throw "null pointer dereference")._copyLen);
                    _gotoNext = 5630681i64;
                } else if (__value__ == (5630681i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._copyLen = ((@:checkr _f ?? throw "null pointer dereference")._copyLen - (_cnt_100) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L612"
                    if ((((@:checkr _f ?? throw "null pointer dereference")._dict._availWrite() == (0 : go.GoInt)) || ((@:checkr _f ?? throw "null pointer dereference")._copyLen > (0 : go.GoInt) : Bool) : Bool)) {
                        _gotoNext = 5630746i64;
                    } else {
                        _gotoNext = 5630898i64;
                    };
                } else if (__value__ == (5630746i64)) {
                    (@:checkr _f ?? throw "null pointer dereference")._toRead = (@:checkr _f ?? throw "null pointer dereference")._dict._readFlush();
                    (@:checkr _f ?? throw "null pointer dereference")._step = @:selector_x_ident2 go._internal.compress.flate.Flate_t_decompressor_static_extension.T_decompressor_static_extension._huffmanBlock;
                    (@:checkr _f ?? throw "null pointer dereference")._stepState = (1 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L616"
                    return;
                    _gotoNext = 5630898i64;
                } else if (__value__ == (5630898i64)) {
                    _gotoNext = 5628375i64;
                } else if (__value__ == (5630918i64)) {
                    _gotoNext = -1i64;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _readHuffman( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>):go.Error {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L369"
        while (((@:checkr _f ?? throw "null pointer dereference")._nb < (14u32 : go.GoUInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L370"
            {
                var _err = (_f._moreBits() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L371"
                    return _err;
                };
            };
        };
        var _nlit = ((((@:checkr _f ?? throw "null pointer dereference")._b & (31u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt) + (257 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L375"
        if ((_nlit > (286 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L376"
            return go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
        };
        (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> ((5i64 : go.GoUInt64)) : go.GoUInt32);
        var _ndist = ((((@:checkr _f ?? throw "null pointer dereference")._b & (31u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt) + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L380"
        if ((_ndist > (30 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L381"
            return go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
        };
        (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> ((5i64 : go.GoUInt64)) : go.GoUInt32);
        var _nclen = ((((@:checkr _f ?? throw "null pointer dereference")._b & (15u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt) + (4 : go.GoInt) : go.GoInt);
        (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> ((4i64 : go.GoUInt64)) : go.GoUInt32);
        (@:checkr _f ?? throw "null pointer dereference")._nb = ((@:checkr _f ?? throw "null pointer dereference")._nb - ((14u32 : go.GoUInt)) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L390"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _nclen : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L391"
                while (((@:checkr _f ?? throw "null pointer dereference")._nb < (3u32 : go.GoUInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L392"
                    {
                        var _err = (_f._moreBits() : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L393"
                            return _err;
                        };
                    };
                };
(@:checkr _f ?? throw "null pointer dereference")._codebits[(go._internal.compress.flate.Flate__codeorder._codeOrder[(_i : go.GoInt)] : go.GoInt)] = (((@:checkr _f ?? throw "null pointer dereference")._b & (7u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt);
(@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> ((3i64 : go.GoUInt64)) : go.GoUInt32);
(@:checkr _f ?? throw "null pointer dereference")._nb = ((@:checkr _f ?? throw "null pointer dereference")._nb - ((3u32 : go.GoUInt)) : go.GoUInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L400"
        {
            var _i = (_nclen : go.GoInt);
            while ((_i < (go._internal.compress.flate.Flate__codeorder._codeOrder.length) : Bool)) {
                (@:checkr _f ?? throw "null pointer dereference")._codebits[(go._internal.compress.flate.Flate__codeorder._codeOrder[(_i : go.GoInt)] : go.GoInt)] = (0 : go.GoInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L403"
        if (!(@:checkr _f ?? throw "null pointer dereference")._h1._init(((@:checkr _f ?? throw "null pointer dereference")._codebits.__slice__((0 : go.GoInt)) : go.Slice<go.GoInt>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L404"
            return go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L409"
        {
            var __tv0 = (0 : go.GoInt), __tv1 = (_nlit + _ndist : go.GoInt);
var _n = __tv1, _i = __tv0;
            while ((_i < _n : Bool)) {
                var __tmp__ = _f._huffSym((go.Go.setRef((@:checkr _f ?? throw "null pointer dereference")._h1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmandecoderdott_huffmandecoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmandecoderdotT_huffmanDecoder })) : go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>)), _x:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L411"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L412"
                    return _err;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L414"
                if ((_x < (16 : go.GoInt) : Bool)) {
                    (@:checkr _f ?? throw "null pointer dereference")._bits[(_i : go.GoInt)] = _x;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L417"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L418"
                    continue;
                };
                var _rep:go.GoInt = (0 : go.GoInt);
                var _nb:go.GoUInt = (0 : go.GoUInt);
                var _b:go.GoInt = (0 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L424"
                {
                    final __value__ = _x;
                    if (__value__ == ((16 : go.GoInt))) {
                        _rep = (3 : go.GoInt);
                        _nb = (2u32 : go.GoUInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L430"
                        if (_i == ((0 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L431"
                            return go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
                        };
                        _b = (@:checkr _f ?? throw "null pointer dereference")._bits[(_i - (1 : go.GoInt) : go.GoInt)];
                    } else if (__value__ == ((17 : go.GoInt))) {
                        _rep = (3 : go.GoInt);
                        _nb = (3u32 : go.GoUInt);
                        _b = (0 : go.GoInt);
                    } else if (__value__ == ((18 : go.GoInt))) {
                        _rep = (11 : go.GoInt);
                        _nb = (7u32 : go.GoUInt);
                        _b = (0 : go.GoInt);
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L426"
                        return go.Go.asInterface((("unexpected length code" : go.GoString) : go._internal.compress.flate.Flate_internalerror.InternalError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_internalerrordotinternalerror.__type__godot_internaldotcompressdotflatedotFlate_internalerrordotInternalError);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L443"
                while (((@:checkr _f ?? throw "null pointer dereference")._nb < _nb : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L444"
                    {
                        var _err = (_f._moreBits() : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L445"
                            return _err;
                        };
                    };
                };
                _rep = (_rep + ((((@:checkr _f ?? throw "null pointer dereference")._b & (((1u32 : go.GoUInt32) << _nb : go.GoUInt32) - (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt32) : go.GoInt)) : go.GoInt);
                (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> (_nb) : go.GoUInt32);
                (@:checkr _f ?? throw "null pointer dereference")._nb = ((@:checkr _f ?? throw "null pointer dereference")._nb - (_nb) : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L451"
                if (((_i + _rep : go.GoInt) > _n : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L452"
                    return go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L454"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < _rep : Bool)) {
                        (@:checkr _f ?? throw "null pointer dereference")._bits[(_i : go.GoInt)] = _b;
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L456"
                        _i++;
                        _j++;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L460"
        if ((!(@:checkr _f ?? throw "null pointer dereference")._h1._init(((@:checkr _f ?? throw "null pointer dereference")._bits.__slice__((0 : go.GoInt), _nlit) : go.Slice<go.GoInt>)) || !(@:checkr _f ?? throw "null pointer dereference")._h2._init(((@:checkr _f ?? throw "null pointer dereference")._bits.__slice__(_nlit, (_nlit + _ndist : go.GoInt)) : go.Slice<go.GoInt>)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L461"
            return go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L468"
        if (((@:checkr _f ?? throw "null pointer dereference")._h1._min < (@:checkr _f ?? throw "null pointer dereference")._bits[(256 : go.GoInt)] : Bool)) {
            (@:checkr _f ?? throw "null pointer dereference")._h1._min = (@:checkr _f ?? throw "null pointer dereference")._bits[(256 : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L472"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function close( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>):go.Error {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L356"
        if (({
            final __t__ = (@:checkr _f ?? throw "null pointer dereference")._err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L357"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L359"
        return (@:checkr _f ?? throw "null pointer dereference")._err;
    }
    @:keep
    @:tdfield
    static public function read( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L336"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L337"
            if ((((@:checkr _f ?? throw "null pointer dereference")._toRead.length) > (0 : go.GoInt) : Bool)) {
                var _n = (_b.__copyTo__((@:checkr _f ?? throw "null pointer dereference")._toRead) : go.GoInt);
                (@:checkr _f ?? throw "null pointer dereference")._toRead = ((@:checkr _f ?? throw "null pointer dereference")._toRead.__slice__(_n) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L340"
                if (((@:checkr _f ?? throw "null pointer dereference")._toRead.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L341"
                    return { _0 : _n, _1 : (@:checkr _f ?? throw "null pointer dereference")._err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L343"
                return { _0 : _n, _1 : (null : go.Error) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L345"
            if ((@:checkr _f ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L346"
                return { _0 : (0 : go.GoInt), _1 : (@:checkr _f ?? throw "null pointer dereference")._err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L348"
            (@:checkr _f ?? throw "null pointer dereference")._step(_f);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L349"
            if ((((@:checkr _f ?? throw "null pointer dereference")._err != null) && ((@:checkr _f ?? throw "null pointer dereference")._toRead.length == (0 : go.GoInt)) : Bool)) {
                (@:checkr _f ?? throw "null pointer dereference")._toRead = (@:checkr _f ?? throw "null pointer dereference")._dict._readFlush();
            };
        };
    }
    @:keep
    @:tdfield
    static public function _nextBlock( _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>):Void {
        @:recv var _f:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L303"
        while (((@:checkr _f ?? throw "null pointer dereference")._nb < (3u32 : go.GoUInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L304"
            {
                (@:checkr _f ?? throw "null pointer dereference")._err = _f._moreBits();
                if ((@:checkr _f ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L305"
                    return;
                };
            };
        };
        (@:checkr _f ?? throw "null pointer dereference")._final = ((@:checkr _f ?? throw "null pointer dereference")._b & (1u32 : go.GoUInt32) : go.GoUInt32) == ((1u32 : go.GoUInt32));
        (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> ((1i64 : go.GoUInt64)) : go.GoUInt32);
        var _typ = ((@:checkr _f ?? throw "null pointer dereference")._b & (3u32 : go.GoUInt32) : go.GoUInt32);
        (@:checkr _f ?? throw "null pointer dereference")._b = ((@:checkr _f ?? throw "null pointer dereference")._b >> ((2i64 : go.GoUInt64)) : go.GoUInt32);
        (@:checkr _f ?? throw "null pointer dereference")._nb = ((@:checkr _f ?? throw "null pointer dereference")._nb - ((3u32 : go.GoUInt)) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L313"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _typ;
                    if (__value__ == ((0u32 : go.GoUInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L315"
                        _f._dataBlock();
                        break;
                    } else if (__value__ == ((1u32 : go.GoUInt32))) {
                        (@:checkr _f ?? throw "null pointer dereference")._hl = (go.Go.setRef(go._internal.compress.flate.Flate__fixedhuffmandecoder._fixedHuffmanDecoder, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmandecoderdott_huffmandecoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmandecoderdotT_huffmanDecoder })) : go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>);
                        (@:checkr _f ?? throw "null pointer dereference")._hd = null;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L320"
                        _f._huffmanBlock();
                        break;
                    } else if (__value__ == ((2u32 : go.GoUInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L323"
                        {
                            (@:checkr _f ?? throw "null pointer dereference")._err = _f._readHuffman();
                            if ((@:checkr _f ?? throw "null pointer dereference")._err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L324"
                                break;
                            };
                        };
                        (@:checkr _f ?? throw "null pointer dereference")._hl = (go.Go.setRef((@:checkr _f ?? throw "null pointer dereference")._h1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmandecoderdott_huffmandecoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmandecoderdotT_huffmanDecoder })) : go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>);
                        (@:checkr _f ?? throw "null pointer dereference")._hd = (go.Go.setRef((@:checkr _f ?? throw "null pointer dereference")._h2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmandecoderdott_huffmandecoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmandecoderdotT_huffmanDecoder })) : go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L328"
                        _f._huffmanBlock();
                        break;
                    } else {
                        (@:checkr _f ?? throw "null pointer dereference")._err = go.Go.asInterface(((@:checkr _f ?? throw "null pointer dereference")._roffset : go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_corruptinputerrordotcorruptinputerror.__type__godot_internaldotcompressdotflatedotFlate_corruptinputerrordotCorruptInputError);
                    };
                };
                break;
            };
        };
    }
}
