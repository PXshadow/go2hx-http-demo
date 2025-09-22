package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_compressor_asInterface) class T_compressor_static_extension {
    @:keep
    @:tdfield
    static public function _close( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>):go.Error {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L631"
        if (({
            final __t__ = (@:checkr _d ?? throw "null pointer dereference")._err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.compress.flate.Flate__errwriterclosed._errWriterClosed;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L632"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L634"
        if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L635"
            return (@:checkr _d ?? throw "null pointer dereference")._err;
        };
        (@:checkr _d ?? throw "null pointer dereference")._sync = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L638"
        (@:checkr _d ?? throw "null pointer dereference")._step(_d);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L639"
        if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L640"
            return (@:checkr _d ?? throw "null pointer dereference")._err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L642"
        {
            (@:checkr _d ?? throw "null pointer dereference")._w._writeStoredHeader((0 : go.GoInt), true);
            if ((@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L643"
                return (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L645"
        (@:checkr _d ?? throw "null pointer dereference")._w._flush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L646"
        if ((@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L647"
            return (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err;
        };
        (@:checkr _d ?? throw "null pointer dereference")._err = go._internal.compress.flate.Flate__errwriterclosed._errWriterClosed;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L650"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _reset( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, _w:go._internal.io.Io_writer.Writer):Void {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L602"
        (@:checkr _d ?? throw "null pointer dereference")._w._reset(_w);
        (@:checkr _d ?? throw "null pointer dereference")._sync = false;
        (@:checkr _d ?? throw "null pointer dereference")._err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L605"
        {
            final __value__ = (@:checkr _d ?? throw "null pointer dereference")._compressionLevel._level;
            if (__value__ == ((0 : go.GoInt))) {
                (@:checkr _d ?? throw "null pointer dereference")._windowEnd = (0 : go.GoInt);
            } else if (__value__ == ((1 : go.GoInt))) {
                (@:checkr _d ?? throw "null pointer dereference")._windowEnd = (0 : go.GoInt);
                (@:checkr _d ?? throw "null pointer dereference")._tokens = ((@:checkr _d ?? throw "null pointer dereference")._tokens.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L611"
                (@:checkr _d ?? throw "null pointer dereference")._bestSpeed._reset();
            } else {
                (@:checkr _d ?? throw "null pointer dereference")._chainHead = (-1 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L614"
                for (_i => _ in (@:checkr _d ?? throw "null pointer dereference")._hashHead.__copy__()) {
                    (@:checkr _d ?? throw "null pointer dereference")._hashHead[(_i : go.GoInt)] = (0u32 : go.GoUInt32);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L617"
                for (_i => _ in (@:checkr _d ?? throw "null pointer dereference")._hashPrev.__copy__()) {
                    (@:checkr _d ?? throw "null pointer dereference")._hashPrev[(_i : go.GoInt)] = (0u32 : go.GoUInt32);
                };
                (@:checkr _d ?? throw "null pointer dereference")._hashOffset = (1 : go.GoInt);
                {
                    final __tmp__0 = (0 : go.GoInt);
                    final __tmp__1 = (0 : go.GoInt);
                    (@:checkr _d ?? throw "null pointer dereference")._index = @:binopAssign __tmp__0;
                    (@:checkr _d ?? throw "null pointer dereference")._windowEnd = @:binopAssign __tmp__1;
                };
                {
                    final __tmp__0 = (0 : go.GoInt);
                    final __tmp__1 = false;
                    (@:checkr _d ?? throw "null pointer dereference")._blockStart = @:binopAssign __tmp__0;
                    (@:checkr _d ?? throw "null pointer dereference")._byteAvailable = @:binopAssign __tmp__1;
                };
                (@:checkr _d ?? throw "null pointer dereference")._tokens = ((@:checkr _d ?? throw "null pointer dereference")._tokens.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                (@:checkr _d ?? throw "null pointer dereference")._length = (3 : go.GoInt);
                (@:checkr _d ?? throw "null pointer dereference")._offset = (0 : go.GoInt);
                (@:checkr _d ?? throw "null pointer dereference")._maxInsertIndex = (0 : go.GoInt);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _init( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, _w:go._internal.io.Io_writer.Writer, _level:go.GoInt):go.Error {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        var _err = (null : go.Error);
        (@:checkr _d ?? throw "null pointer dereference")._w = go._internal.compress.flate.Flate__newhuffmanbitwriter._newHuffmanBitWriter(_w);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L571"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (_level == (0 : go.GoInt)))) {
                    (@:checkr _d ?? throw "null pointer dereference")._window = (new go.Slice<go.GoUInt8>((65535 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                    (@:checkr _d ?? throw "null pointer dereference")._fill = @:selector_x_ident2 go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension._fillStore;
                    (@:checkr _d ?? throw "null pointer dereference")._step = @:selector_x_ident2 go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension._store;
                    break;
                    break;
                } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (_level == (-2 : go.GoInt)))) {
                    (@:checkr _d ?? throw "null pointer dereference")._window = (new go.Slice<go.GoUInt8>((65535 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                    (@:checkr _d ?? throw "null pointer dereference")._fill = @:selector_x_ident2 go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension._fillStore;
                    (@:checkr _d ?? throw "null pointer dereference")._step = @:selector_x_ident2 go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension._storeHuff;
                    break;
                    break;
                } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (_level == (1 : go.GoInt)))) {
                    (@:checkr _d ?? throw "null pointer dereference")._compressionLevel = go._internal.compress.flate.Flate__levels._levels[(_level : go.GoInt)];
                    (@:checkr _d ?? throw "null pointer dereference")._window = (new go.Slice<go.GoUInt8>((65535 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                    (@:checkr _d ?? throw "null pointer dereference")._fill = @:selector_x_ident2 go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension._fillStore;
                    (@:checkr _d ?? throw "null pointer dereference")._step = @:selector_x_ident2 go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension._encSpeed;
                    (@:checkr _d ?? throw "null pointer dereference")._bestSpeed = go._internal.compress.flate.Flate__newdeflatefast._newDeflateFast();
                    (@:checkr _d ?? throw "null pointer dereference")._tokens = (new go.Slice<go._internal.compress.flate.Flate_t_token.T_token>((65535 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                    break;
                    break;
                } else if (__switchIndex__ == 3 || (__switchIndex__ == -1 && (_level == (-1 : go.GoInt)))) {
                    _level = (6 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L589"
                    @:fallthrough {
                        __switchIndex__ = 4;
                        __run__ = true;
                        continue;
                    };
                    break;
                } else if (__switchIndex__ == 4 || (__switchIndex__ == -1 && (((2 : go.GoInt) <= _level : Bool) && (_level <= (9 : go.GoInt) : Bool) : Bool))) {
                    (@:checkr _d ?? throw "null pointer dereference")._compressionLevel = go._internal.compress.flate.Flate__levels._levels[(_level : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L592"
                    _d._initDeflate();
                    (@:checkr _d ?? throw "null pointer dereference")._fill = @:selector_x_ident2 go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension._fillDeflate;
                    (@:checkr _d ?? throw "null pointer dereference")._step = @:selector_x_ident2 go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension._deflate;
                    break;
                    break;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L596"
                    return _err = go._internal.fmt.Fmt_errorf.errorf(("flate: invalid compression level %d: want value in range [-2, 9]" : go.GoString), new go.AnyInterface(_level, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                    break;
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L598"
        return _err = (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _syncFlush( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>):go.Error {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L554"
        if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L555"
            return (@:checkr _d ?? throw "null pointer dereference")._err;
        };
        (@:checkr _d ?? throw "null pointer dereference")._sync = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L558"
        (@:checkr _d ?? throw "null pointer dereference")._step(_d);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L559"
        if ((@:checkr _d ?? throw "null pointer dereference")._err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L560"
            (@:checkr _d ?? throw "null pointer dereference")._w._writeStoredHeader((0 : go.GoInt), false);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L561"
            (@:checkr _d ?? throw "null pointer dereference")._w._flush();
            (@:checkr _d ?? throw "null pointer dereference")._err = (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err;
        };
        (@:checkr _d ?? throw "null pointer dereference")._sync = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L565"
        return (@:checkr _d ?? throw "null pointer dereference")._err;
    }
    @:keep
    @:tdfield
    static public function _write( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L539"
        if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L540"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _d ?? throw "null pointer dereference")._err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        _n = (_b.length);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L543"
        while (((_b.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L544"
            (@:checkr _d ?? throw "null pointer dereference")._step(_d);
            _b = (_b.__slice__((@:checkr _d ?? throw "null pointer dereference")._fill(_d, _b)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L546"
            if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L547"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _d ?? throw "null pointer dereference")._err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L550"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _storeHuff( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>):Void {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L530"
        if (((((@:checkr _d ?? throw "null pointer dereference")._windowEnd < ((@:checkr _d ?? throw "null pointer dereference")._window.length) : Bool) && !(@:checkr _d ?? throw "null pointer dereference")._sync : Bool) || ((@:checkr _d ?? throw "null pointer dereference")._windowEnd == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L531"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L533"
        (@:checkr _d ?? throw "null pointer dereference")._w._writeBlockHuff(false, ((@:checkr _d ?? throw "null pointer dereference")._window.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._windowEnd) : go.Slice<go.GoUInt8>));
        (@:checkr _d ?? throw "null pointer dereference")._err = (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err;
        (@:checkr _d ?? throw "null pointer dereference")._windowEnd = (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _store( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>):Void {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L520"
        if ((((@:checkr _d ?? throw "null pointer dereference")._windowEnd > (0 : go.GoInt) : Bool) && ((((@:checkr _d ?? throw "null pointer dereference")._windowEnd == (65535 : go.GoInt)) || (@:checkr _d ?? throw "null pointer dereference")._sync : Bool)) : Bool)) {
            (@:checkr _d ?? throw "null pointer dereference")._err = _d._writeStoredBlock(((@:checkr _d ?? throw "null pointer dereference")._window.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._windowEnd) : go.Slice<go.GoUInt8>));
            (@:checkr _d ?? throw "null pointer dereference")._windowEnd = (0 : go.GoInt);
        };
    }
    @:keep
    @:tdfield
    static public function _fillStore( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, _b:go.Slice<go.GoUInt8>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        var _n = (((@:checkr _d ?? throw "null pointer dereference")._window.__slice__((@:checkr _d ?? throw "null pointer dereference")._windowEnd) : go.Slice<go.GoUInt8>).__copyTo__(_b) : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._windowEnd = ((@:checkr _d ?? throw "null pointer dereference")._windowEnd + (_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L516"
        return _n;
    }
    @:keep
    @:tdfield
    static public function _deflate( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>):Void {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        var _lookahead_51:go.GoInt = (0 : go.GoInt);
        var _i_73:go.GoInt = (0 : go.GoInt);
        var _hash_52:go.GoUInt32 = (0 : go.GoUInt32);
        var _hash_69:go.GoUInt32 = (0 : go.GoUInt32);
        var _minIndex_63:go.GoInt = (0 : go.GoInt);
        var _prevOffset_62:go.GoInt = (0 : go.GoInt);
        var loopBreak = false;
        var _newLength_64:go.GoInt = (0 : go.GoInt);
        var _hh_60:go.Pointer<go.GoUInt32> = (null : go.Pointer<go.GoUInt32>);
        var _hh_72:go.Pointer<go.GoUInt32> = (null : go.Pointer<go.GoUInt32>);
        var _index_68:go.GoInt = (0 : go.GoInt);
        var _newIndex_67:go.GoInt = (0 : go.GoInt);
        var _ok_66:Bool = false;
        var _newOffset_65:go.GoInt = (0 : go.GoInt);
        var _prevLength_61:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L381"
                    if (((((@:checkr _d ?? throw "null pointer dereference")._windowEnd - (@:checkr _d ?? throw "null pointer dereference")._index : go.GoInt) < (262 : go.GoInt) : Bool) && !(@:checkr _d ?? throw "null pointer dereference")._sync : Bool)) {
                        _gotoNext = 5585752i64;
                    } else {
                        _gotoNext = 5585768i64;
                    };
                } else if (__value__ == (5585752i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L382"
                    return;
                    _gotoNext = 5585768i64;
                } else if (__value__ == (5585768i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._maxInsertIndex = ((@:checkr _d ?? throw "null pointer dereference")._windowEnd - (3 : go.GoInt) : go.GoInt);
                    _gotoNext = 5585823i64;
                } else if (__value__ == (5585823i64)) {
                    0i64;
                    loopBreak = false;
                    _gotoNext = 5585830i64;
                } else if (__value__ == (5585830i64)) {
                    //"file:///#L0"
                    if (!loopBreak) {
                        _gotoNext = 5585834i64;
                    } else {
                        _gotoNext = 5589733i64;
                    };
                } else if (__value__ == (5585834i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L389"
                    if (((@:checkr _d ?? throw "null pointer dereference")._index > (@:checkr _d ?? throw "null pointer dereference")._windowEnd : Bool)) {
                        _gotoNext = 5585863i64;
                    } else {
                        _gotoNext = 5585901i64;
                    };
                } else if (__value__ == (5585863i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L390"
                    throw new go.AnyInterface(("index > windowEnd" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    _gotoNext = 5585901i64;
                } else if (__value__ == (5585901i64)) {
                    _lookahead_51 = ((@:checkr _d ?? throw "null pointer dereference")._windowEnd - (@:checkr _d ?? throw "null pointer dereference")._index : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L393"
                    if ((_lookahead_51 < (262 : go.GoInt) : Bool)) {
                        _gotoNext = 5585983i64;
                    } else {
                        _gotoNext = 5586526i64;
                    };
                } else if (__value__ == (5585983i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L394"
                    if (!(@:checkr _d ?? throw "null pointer dereference")._sync) {
                        _gotoNext = 5585999i64;
                    } else {
                        _gotoNext = 5586024i64;
                    };
                } else if (__value__ == (5585999i64)) {
                    loopBreak = true;
                    _gotoNext = 5585830i64;
                } else if (__value__ == (5586024i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L397"
                    if (((@:checkr _d ?? throw "null pointer dereference")._index > (@:checkr _d ?? throw "null pointer dereference")._windowEnd : Bool)) {
                        _gotoNext = 5586049i64;
                    } else {
                        _gotoNext = 5586090i64;
                    };
                } else if (__value__ == (5586049i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L398"
                    throw new go.AnyInterface(("index > windowEnd" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    _gotoNext = 5586090i64;
                } else if (__value__ == (5586090i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L400"
                    if (_lookahead_51 == ((0 : go.GoInt))) {
                        _gotoNext = 5586108i64;
                    } else {
                        _gotoNext = 5586526i64;
                    };
                } else if (__value__ == (5586108i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L402"
                    if ((@:checkr _d ?? throw "null pointer dereference")._byteAvailable) {
                        _gotoNext = 5586175i64;
                    } else {
                        _gotoNext = 5586358i64;
                    };
                } else if (__value__ == (5586175i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._tokens = ((@:checkr _d ?? throw "null pointer dereference")._tokens.__append__(go._internal.compress.flate.Flate__literaltoken._literalToken(((@:checkr _d ?? throw "null pointer dereference")._window[((@:checkr _d ?? throw "null pointer dereference")._index - (1 : go.GoInt) : go.GoInt)] : go.GoUInt32))) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                    (@:checkr _d ?? throw "null pointer dereference")._byteAvailable = false;
                    _gotoNext = 5586358i64;
                } else if (__value__ == (5586358i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L407"
                    if ((((@:checkr _d ?? throw "null pointer dereference")._tokens.length) > (0 : go.GoInt) : Bool)) {
                        _gotoNext = 5586379i64;
                    } else {
                        _gotoNext = 5586504i64;
                    };
                } else if (__value__ == (5586379i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L408"
                    {
                        (@:checkr _d ?? throw "null pointer dereference")._err = _d._writeBlock((@:checkr _d ?? throw "null pointer dereference")._tokens, (@:checkr _d ?? throw "null pointer dereference")._index);
                        if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
                            _gotoNext = 5586443i64;
                        } else {
                            _gotoNext = 5586470i64;
                        };
                    };
                } else if (__value__ == (5586443i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L409"
                    return;
                    _gotoNext = 5586470i64;
                } else if (__value__ == (5586470i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._tokens = ((@:checkr _d ?? throw "null pointer dereference")._tokens.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                    _gotoNext = 5586504i64;
                } else if (__value__ == (5586504i64)) {
                    loopBreak = true;
                    _gotoNext = 5585830i64;
                } else if (__value__ == (5586526i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L416"
                    if (((@:checkr _d ?? throw "null pointer dereference")._index < (@:checkr _d ?? throw "null pointer dereference")._maxInsertIndex : Bool)) {
                        _gotoNext = 5586556i64;
                    } else {
                        _gotoNext = 5586805i64;
                    };
                } else if (__value__ == (5586556i64)) {
                    _hash_52 = go._internal.compress.flate.Flate__hash4._hash4(((@:checkr _d ?? throw "null pointer dereference")._window.__slice__((@:checkr _d ?? throw "null pointer dereference")._index, ((@:checkr _d ?? throw "null pointer dereference")._index + (4 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>));
                    _hh_60 = go.Go.pointer((@:checkr _d ?? throw "null pointer dereference")._hashHead[((_hash_52 & (131071u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)]);
                    (@:checkr _d ?? throw "null pointer dereference")._chainHead = (_hh_60.value : go.GoInt);
                    (@:checkr _d ?? throw "null pointer dereference")._hashPrev[((@:checkr _d ?? throw "null pointer dereference")._index & (32767 : go.GoInt) : go.GoInt)] = ((@:checkr _d ?? throw "null pointer dereference")._chainHead : go.GoUInt32);
                    _hh_60.value = (((@:checkr _d ?? throw "null pointer dereference")._index + (@:checkr _d ?? throw "null pointer dereference")._hashOffset : go.GoInt) : go.GoUInt32);
                    _gotoNext = 5586805i64;
                } else if (__value__ == (5586805i64)) {
                    _prevLength_61 = (@:checkr _d ?? throw "null pointer dereference")._length;
                    _prevOffset_62 = (@:checkr _d ?? throw "null pointer dereference")._offset;
                    (@:checkr _d ?? throw "null pointer dereference")._length = (3 : go.GoInt);
                    (@:checkr _d ?? throw "null pointer dereference")._offset = (0 : go.GoInt);
                    _minIndex_63 = ((@:checkr _d ?? throw "null pointer dereference")._index - (32768 : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L429"
                    if ((_minIndex_63 < (0 : go.GoInt) : Bool)) {
                        _gotoNext = 5586953i64;
                    } else {
                        _gotoNext = 5586978i64;
                    };
                } else if (__value__ == (5586953i64)) {
                    _minIndex_63 = (0 : go.GoInt);
                    _gotoNext = 5586978i64;
                } else if (__value__ == (5586978i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L433"
                    if (((((@:checkr _d ?? throw "null pointer dereference")._chainHead - (@:checkr _d ?? throw "null pointer dereference")._hashOffset : go.GoInt) >= _minIndex_63 : Bool) && ((((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing != ((2147483647 : go.GoInt)) && (_lookahead_51 > (3 : go.GoInt) : Bool) : Bool) || (((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing == ((2147483647 : go.GoInt)) && (_lookahead_51 > _prevLength_61 : Bool) : Bool) && (_prevLength_61 < (@:checkr _d ?? throw "null pointer dereference")._compressionLevel._lazy : Bool) : Bool) : Bool)) : Bool)) {
                        _gotoNext = 5587176i64;
                    } else {
                        _gotoNext = 5587355i64;
                    };
                } else if (__value__ == (5587176i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L436"
                    {
                        {
                            var __tmp__ = _d._findMatch((@:checkr _d ?? throw "null pointer dereference")._index, ((@:checkr _d ?? throw "null pointer dereference")._chainHead - (@:checkr _d ?? throw "null pointer dereference")._hashOffset : go.GoInt), (3 : go.GoInt), _lookahead_51);
                            _newLength_64 = @:tmpset0 __tmp__._0;
                            _newOffset_65 = @:tmpset0 __tmp__._1;
                            _ok_66 = @:tmpset0 __tmp__._2;
                        };
                        if (_ok_66) {
                            _gotoNext = 5587292i64;
                        } else {
                            _gotoNext = 5587355i64;
                        };
                    };
                } else if (__value__ == (5587292i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._length = _newLength_64;
                    (@:checkr _d ?? throw "null pointer dereference")._offset = _newOffset_65;
                    _gotoNext = 5587355i64;
                } else if (__value__ == (5587355i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L441"
                    if ((((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing != ((2147483647 : go.GoInt)) && ((@:checkr _d ?? throw "null pointer dereference")._length >= (4 : go.GoInt) : Bool) : Bool) || (((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing == ((2147483647 : go.GoInt)) && (_prevLength_61 >= (4 : go.GoInt) : Bool) : Bool) && ((@:checkr _d ?? throw "null pointer dereference")._length <= _prevLength_61 : Bool) : Bool) : Bool)) {
                        _gotoNext = 5587514i64;
                    } else {
                        _gotoNext = 5589265i64;
                    };
                } else if (__value__ == (5587514i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L445"
                    if ((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing != ((2147483647 : go.GoInt))) {
                        _gotoNext = 5587669i64;
                    } else {
                        _gotoNext = 5587793i64;
                    };
                } else if (__value__ == (5587669i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._tokens = ((@:checkr _d ?? throw "null pointer dereference")._tokens.__append__(go._internal.compress.flate.Flate__matchtoken._matchToken((((@:checkr _d ?? throw "null pointer dereference")._length - (3 : go.GoInt) : go.GoInt) : go.GoUInt32), (((@:checkr _d ?? throw "null pointer dereference")._offset - (1 : go.GoInt) : go.GoInt) : go.GoUInt32))) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                    _gotoNext = 5588141i64;
                } else if (__value__ == (5587793i64)) {
                    _gotoNext = 5587793i64;
                    (@:checkr _d ?? throw "null pointer dereference")._tokens = ((@:checkr _d ?? throw "null pointer dereference")._tokens.__append__(go._internal.compress.flate.Flate__matchtoken._matchToken(((_prevLength_61 - (3 : go.GoInt) : go.GoInt) : go.GoUInt32), ((_prevOffset_62 - (1 : go.GoInt) : go.GoInt) : go.GoUInt32))) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                    0i64;
                    _gotoNext = 5588141i64;
                } else if (__value__ == (5588141i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L454"
                    if (((@:checkr _d ?? throw "null pointer dereference")._length <= (@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing : Bool)) {
                        _gotoNext = 5588174i64;
                    } else {
                        _gotoNext = 5588918i64;
                    };
                } else if (__value__ == (5588174i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L456"
                    if ((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing != ((2147483647 : go.GoInt))) {
                        _gotoNext = 5588235i64;
                    } else {
                        _gotoNext = 5588283i64;
                    };
                } else if (__value__ == (5588235i64)) {
                    _newIndex_67 = ((@:checkr _d ?? throw "null pointer dereference")._index + (@:checkr _d ?? throw "null pointer dereference")._length : go.GoInt);
                    _gotoNext = 5588336i64;
                } else if (__value__ == (5588283i64)) {
                    _gotoNext = 5588283i64;
                    _newIndex_67 = (((@:checkr _d ?? throw "null pointer dereference")._index + _prevLength_61 : go.GoInt) - (1 : go.GoInt) : go.GoInt);
                    0i64;
                    _gotoNext = 5588336i64;
                } else if (__value__ == (5588336i64)) {
                    _index_68 = (@:checkr _d ?? throw "null pointer dereference")._index;
                    _gotoNext = 5588356i64;
                } else if (__value__ == (5588356i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L462"
                    _index_68++;
                    _gotoNext = 5588357i64;
                } else if (__value__ == (5588357i64)) {
                    //"file:///#L0"
                    if ((_index_68 < _newIndex_67 : Bool)) {
                        _gotoNext = 5588396i64;
                    } else {
                        _gotoNext = 5588781i64;
                    };
                } else if (__value__ == (5588388i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L462"
                    _index_68++;
                    _gotoNext = 5588357i64;
                } else if (__value__ == (5588396i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L463"
                    if ((_index_68 < (@:checkr _d ?? throw "null pointer dereference")._maxInsertIndex : Bool)) {
                        _gotoNext = 5588431i64;
                    } else {
                        _gotoNext = 5588388i64;
                    };
                } else if (__value__ == (5588431i64)) {
                    _hash_69 = go._internal.compress.flate.Flate__hash4._hash4(((@:checkr _d ?? throw "null pointer dereference")._window.__slice__(_index_68, (_index_68 + (4 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>));
                    _hh_72 = go.Go.pointer((@:checkr _d ?? throw "null pointer dereference")._hashHead[((_hash_69 & (131071u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)]);
                    (@:checkr _d ?? throw "null pointer dereference")._hashPrev[(_index_68 & (32767 : go.GoInt) : go.GoInt)] = _hh_72.value;
                    _hh_72.value = ((_index_68 + (@:checkr _d ?? throw "null pointer dereference")._hashOffset : go.GoInt) : go.GoUInt32);
                    _gotoNext = 5588388i64;
                } else if (__value__ == (5588781i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._index = _index_68;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L475"
                    if ((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing == ((2147483647 : go.GoInt))) {
                        _gotoNext = 5588836i64;
                    } else {
                        _gotoNext = 5589052i64;
                    };
                } else if (__value__ == (5588836i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._byteAvailable = false;
                    (@:checkr _d ?? throw "null pointer dereference")._length = (3 : go.GoInt);
                    _gotoNext = 5589052i64;
                } else if (__value__ == (5588918i64)) {
                    _gotoNext = 5588918i64;
                    (@:checkr _d ?? throw "null pointer dereference")._index = ((@:checkr _d ?? throw "null pointer dereference")._index + ((@:checkr _d ?? throw "null pointer dereference")._length) : go.GoInt);
                    0i64;
                    _gotoNext = 5589052i64;
                } else if (__value__ == (5589052i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L484"
                    if (((@:checkr _d ?? throw "null pointer dereference")._tokens.length) == ((16384 : go.GoInt))) {
                        _gotoNext = 5589092i64;
                    } else {
                        _gotoNext = 5585830i64;
                    };
                } else if (__value__ == (5589092i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L486"
                    {
                        (@:checkr _d ?? throw "null pointer dereference")._err = _d._writeBlock((@:checkr _d ?? throw "null pointer dereference")._tokens, (@:checkr _d ?? throw "null pointer dereference")._index);
                        if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
                            _gotoNext = 5589203i64;
                        } else {
                            _gotoNext = 5589227i64;
                        };
                    };
                } else if (__value__ == (5589203i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L487"
                    return;
                    _gotoNext = 5589227i64;
                } else if (__value__ == (5589227i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._tokens = ((@:checkr _d ?? throw "null pointer dereference")._tokens.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                    _gotoNext = 5585830i64;
                } else if (__value__ == (5589265i64)) {
                    _gotoNext = 5589265i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L492"
                    if ((((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing != (2147483647 : go.GoInt)) || (@:checkr _d ?? throw "null pointer dereference")._byteAvailable : Bool)) {
                        _gotoNext = 5589323i64;
                    } else {
                        _gotoNext = 5589645i64;
                    };
                } else if (__value__ == (5589323i64)) {
                    _i_73 = ((@:checkr _d ?? throw "null pointer dereference")._index - (1 : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L494"
                    if ((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing != ((2147483647 : go.GoInt))) {
                        _gotoNext = 5589384i64;
                    } else {
                        _gotoNext = 5589413i64;
                    };
                } else if (__value__ == (5589384i64)) {
                    _i_73 = (@:checkr _d ?? throw "null pointer dereference")._index;
                    _gotoNext = 5589413i64;
                } else if (__value__ == (5589413i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._tokens = ((@:checkr _d ?? throw "null pointer dereference")._tokens.__append__(go._internal.compress.flate.Flate__literaltoken._literalToken(((@:checkr _d ?? throw "null pointer dereference")._window[(_i_73 : go.GoInt)] : go.GoUInt32))) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L498"
                    if (((@:checkr _d ?? throw "null pointer dereference")._tokens.length) == ((16384 : go.GoInt))) {
                        _gotoNext = 5589520i64;
                    } else {
                        _gotoNext = 5589645i64;
                    };
                } else if (__value__ == (5589520i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L499"
                    {
                        (@:checkr _d ?? throw "null pointer dereference")._err = _d._writeBlock((@:checkr _d ?? throw "null pointer dereference")._tokens, (_i_73 + (1 : go.GoInt) : go.GoInt));
                        if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
                            _gotoNext = 5589580i64;
                        } else {
                            _gotoNext = 5589607i64;
                        };
                    };
                } else if (__value__ == (5589580i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L500"
                    return;
                    _gotoNext = 5589607i64;
                } else if (__value__ == (5589607i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._tokens = ((@:checkr _d ?? throw "null pointer dereference")._tokens.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
                    _gotoNext = 5589645i64;
                } else if (__value__ == (5589645i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L505"
                    (@:checkr _d ?? throw "null pointer dereference")._index++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L506"
                    if ((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._fastSkipHashing == ((2147483647 : go.GoInt))) {
                        _gotoNext = 5589692i64;
                    } else {
                        _gotoNext = 5585830i64;
                    };
                } else if (__value__ == (5589692i64)) {
                    (@:checkr _d ?? throw "null pointer dereference")._byteAvailable = true;
                    _gotoNext = 5585830i64;
                } else if (__value__ == (5589733i64)) {
                    _gotoNext = -1i64;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _initDeflate( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>):Void {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        (@:checkr _d ?? throw "null pointer dereference")._window = (new go.Slice<go.GoUInt8>((65536 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        (@:checkr _d ?? throw "null pointer dereference")._hashOffset = (1 : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._tokens = (new go.Slice<go._internal.compress.flate.Flate_t_token.T_token>((0 : go.GoInt).toBasic(), (16385 : go.GoInt)).__setNumber32__() : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
        (@:checkr _d ?? throw "null pointer dereference")._length = (3 : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._offset = (0 : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._byteAvailable = false;
        (@:checkr _d ?? throw "null pointer dereference")._index = (0 : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._chainHead = (-1 : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._bulkHasher = go._internal.compress.flate.Flate__bulkhash4._bulkHash4;
    }
    @:keep
    @:tdfield
    static public function _encSpeed( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>):Void {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L333"
        if (((@:checkr _d ?? throw "null pointer dereference")._windowEnd < (65535 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L334"
            if (!(@:checkr _d ?? throw "null pointer dereference")._sync) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L335"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L339"
            if (((@:checkr _d ?? throw "null pointer dereference")._windowEnd < (128 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L340"
                if ((@:checkr _d ?? throw "null pointer dereference")._windowEnd == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L342"
                    return;
                } else if (((@:checkr _d ?? throw "null pointer dereference")._windowEnd <= (16 : go.GoInt) : Bool)) {
                    (@:checkr _d ?? throw "null pointer dereference")._err = _d._writeStoredBlock(((@:checkr _d ?? throw "null pointer dereference")._window.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._windowEnd) : go.Slice<go.GoUInt8>));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L346"
                    (@:checkr _d ?? throw "null pointer dereference")._w._writeBlockHuff(false, ((@:checkr _d ?? throw "null pointer dereference")._window.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._windowEnd) : go.Slice<go.GoUInt8>));
                    (@:checkr _d ?? throw "null pointer dereference")._err = (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err;
                };
                (@:checkr _d ?? throw "null pointer dereference")._windowEnd = (0 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L350"
                (@:checkr _d ?? throw "null pointer dereference")._bestSpeed._reset();
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L351"
                return;
            };
        };
        (@:checkr _d ?? throw "null pointer dereference")._tokens = (@:checkr _d ?? throw "null pointer dereference")._bestSpeed._encode(((@:checkr _d ?? throw "null pointer dereference")._tokens.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>), ((@:checkr _d ?? throw "null pointer dereference")._window.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._windowEnd) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L359"
        if ((((@:checkr _d ?? throw "null pointer dereference")._tokens.length) > ((@:checkr _d ?? throw "null pointer dereference")._windowEnd - (((@:checkr _d ?? throw "null pointer dereference")._windowEnd >> (4i64 : go.GoUInt64) : go.GoInt)) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L360"
            (@:checkr _d ?? throw "null pointer dereference")._w._writeBlockHuff(false, ((@:checkr _d ?? throw "null pointer dereference")._window.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._windowEnd) : go.Slice<go.GoUInt8>));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L362"
            (@:checkr _d ?? throw "null pointer dereference")._w._writeBlockDynamic((@:checkr _d ?? throw "null pointer dereference")._tokens, false, ((@:checkr _d ?? throw "null pointer dereference")._window.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._windowEnd) : go.Slice<go.GoUInt8>));
        };
        (@:checkr _d ?? throw "null pointer dereference")._err = (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err;
        (@:checkr _d ?? throw "null pointer dereference")._windowEnd = (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _writeStoredBlock( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, _buf:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L283"
        {
            (@:checkr _d ?? throw "null pointer dereference")._w._writeStoredHeader((_buf.length), false);
            if ((@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L284"
                return (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L286"
        (@:checkr _d ?? throw "null pointer dereference")._w._writeBytes(_buf);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L287"
        return (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err;
    }
    @:keep
    @:tdfield
    static public function _findMatch( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, _pos:go.GoInt, _prevHead:go.GoInt, _prevLength:go.GoInt, _lookahead:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        var _length = (0 : go.GoInt), _offset = (0 : go.GoInt), _ok = false;
        var _minMatchLook = (258 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L232"
        if ((_lookahead < _minMatchLook : Bool)) {
            _minMatchLook = _lookahead;
        };
        var _win = ((@:checkr _d ?? throw "null pointer dereference")._window.__slice__((0 : go.GoInt), (_pos + _minMatchLook : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _nice = ((_win.length) - _pos : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L240"
        if (((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._nice < _nice : Bool)) {
            _nice = (@:checkr _d ?? throw "null pointer dereference")._compressionLevel._nice;
        };
        var _tries = ((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._chain : go.GoInt);
        _length = _prevLength;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L247"
        if ((_length >= (@:checkr _d ?? throw "null pointer dereference")._compressionLevel._good : Bool)) {
            _tries = (_tries >> ((2i64 : go.GoUInt64)) : go.GoInt);
        };
        var _wEnd = (_win[(_pos + _length : go.GoInt)] : go.GoUInt8);
        var _wPos = (_win.__slice__(_pos) : go.Slice<go.GoUInt8>);
        var _minIndex = (_pos - (32768 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L255"
        {
            var _i = (_prevHead : go.GoInt);
            while ((_tries > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L256"
                if (_wEnd == (_win[((_i + _length : go.GoInt) : go.GoInt)])) {
                    var _n = (go._internal.compress.flate.Flate__matchlen._matchLen((_win.__slice__(_i) : go.Slice<go.GoUInt8>), _wPos, _minMatchLook) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L259"
                    if (((_n > _length : Bool) && (((_n > (4 : go.GoInt) : Bool) || ((_pos - _i : go.GoInt) <= (4096 : go.GoInt) : Bool) : Bool)) : Bool)) {
                        _length = _n;
                        _offset = (_pos - _i : go.GoInt);
                        _ok = true;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L263"
                        if ((_n >= _nice : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L265"
                            break;
                        };
                        _wEnd = _win[(_pos + _n : go.GoInt)];
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L270"
                if (_i == (_minIndex)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L272"
                    break;
                };
_i = (((@:checkr _d ?? throw "null pointer dereference")._hashPrev[(_i & (32767 : go.GoInt) : go.GoInt)] : go.GoInt) - (@:checkr _d ?? throw "null pointer dereference")._hashOffset : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L275"
                if (((_i < _minIndex : Bool) || (_i < (0 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L276"
                    break;
                };
                _tries--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L279"
        return { _0 : _length, _1 : _offset, _2 : _ok };
    }
    @:keep
    @:tdfield
    static public function _fillWindow( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, _b:go.Slice<go.GoUInt8>):Void {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L182"
        if (((@:checkr _d ?? throw "null pointer dereference")._compressionLevel._level < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L183"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L185"
        if ((((@:checkr _d ?? throw "null pointer dereference")._index != (0 : go.GoInt)) || ((@:checkr _d ?? throw "null pointer dereference")._windowEnd != (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L186"
            throw new go.AnyInterface(("internal error: fillWindow called with stale data" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L190"
        if (((_b.length) > (32768 : go.GoInt) : Bool)) {
            _b = (_b.__slice__(((_b.length) - (32768 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        var _n = ((@:checkr _d ?? throw "null pointer dereference")._window.__copyTo__(_b) : go.GoInt);
        var _loops = ((((_n + (256 : go.GoInt) : go.GoInt) - (4 : go.GoInt) : go.GoInt)) / (256 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L198"
        {
            var _j = (0 : go.GoInt);
            while ((_j < _loops : Bool)) {
                var _index = (_j * (256 : go.GoInt) : go.GoInt);
var _end = (((_index + (256 : go.GoInt) : go.GoInt) + (4 : go.GoInt) : go.GoInt) - (1 : go.GoInt) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L201"
                if ((_end > _n : Bool)) {
                    _end = _n;
                };
var _toCheck = ((@:checkr _d ?? throw "null pointer dereference")._window.__slice__(_index, _end) : go.Slice<go.GoUInt8>);
var _dstSize = (((_toCheck.length) - (4 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L207"
                if ((_dstSize <= (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L208"
                    {
                        _j++;
                        continue;
                    };
                };
var _dst = ((@:checkr _d ?? throw "null pointer dereference")._hashMatch.__slice__(0, _dstSize) : go.Slice<go.GoUInt32>);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L212"
                (@:checkr _d ?? throw "null pointer dereference")._bulkHasher(_toCheck, _dst);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L213"
                if (_dst != null) for (_i => _val in _dst) {
                    var _di = (_i + _index : go.GoInt);
                    var _hh = go.Go.pointer((@:checkr _d ?? throw "null pointer dereference")._hashHead[((_val & (131071u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)]);
                    (@:checkr _d ?? throw "null pointer dereference")._hashPrev[(_di & (32767 : go.GoInt) : go.GoInt)] = _hh.value;
                    _hh.value = ((_di + (@:checkr _d ?? throw "null pointer dereference")._hashOffset : go.GoInt) : go.GoUInt32);
                };
                _j++;
            };
        };
        (@:checkr _d ?? throw "null pointer dereference")._windowEnd = _n;
        (@:checkr _d ?? throw "null pointer dereference")._index = _n;
    }
    @:keep
    @:tdfield
    static public function _writeBlock( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, _tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _index:go.GoInt):go.Error {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L164"
        if ((_index > (0 : go.GoInt) : Bool)) {
            var _window:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L166"
            if (((@:checkr _d ?? throw "null pointer dereference")._blockStart <= _index : Bool)) {
                _window = ((@:checkr _d ?? throw "null pointer dereference")._window.__slice__((@:checkr _d ?? throw "null pointer dereference")._blockStart, _index) : go.Slice<go.GoUInt8>);
            };
            (@:checkr _d ?? throw "null pointer dereference")._blockStart = _index;
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L170"
            (@:checkr _d ?? throw "null pointer dereference")._w._writeBlock(_tokens, false, _window);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L171"
            return (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L173"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _fillDeflate( _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, _b:go.Slice<go.GoUInt8>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L124"
        if (((@:checkr _d ?? throw "null pointer dereference")._index >= (65274 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L126"
            (@:checkr _d ?? throw "null pointer dereference")._window.__copyTo__(((@:checkr _d ?? throw "null pointer dereference")._window.__slice__((32768 : go.GoInt), (65536 : go.GoInt)) : go.Slice<go.GoUInt8>));
            (@:checkr _d ?? throw "null pointer dereference")._index = ((@:checkr _d ?? throw "null pointer dereference")._index - ((32768 : go.GoInt)) : go.GoInt);
            (@:checkr _d ?? throw "null pointer dereference")._windowEnd = ((@:checkr _d ?? throw "null pointer dereference")._windowEnd - ((32768 : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L129"
            if (((@:checkr _d ?? throw "null pointer dereference")._blockStart >= (32768 : go.GoInt) : Bool)) {
                (@:checkr _d ?? throw "null pointer dereference")._blockStart = ((@:checkr _d ?? throw "null pointer dereference")._blockStart - ((32768 : go.GoInt)) : go.GoInt);
            } else {
                (@:checkr _d ?? throw "null pointer dereference")._blockStart = (2147483647 : go.GoInt);
            };
            (@:checkr _d ?? throw "null pointer dereference")._hashOffset = ((@:checkr _d ?? throw "null pointer dereference")._hashOffset + ((32768 : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L135"
            if (((@:checkr _d ?? throw "null pointer dereference")._hashOffset > (16777216 : go.GoInt) : Bool)) {
                var _delta = ((@:checkr _d ?? throw "null pointer dereference")._hashOffset - (1 : go.GoInt) : go.GoInt);
                (@:checkr _d ?? throw "null pointer dereference")._hashOffset = ((@:checkr _d ?? throw "null pointer dereference")._hashOffset - (_delta) : go.GoInt);
                (@:checkr _d ?? throw "null pointer dereference")._chainHead = ((@:checkr _d ?? throw "null pointer dereference")._chainHead - (_delta) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L142"
                if (((@:checkr _d ?? throw "null pointer dereference")._hashPrev.__slice__(0) : go.Slice<go.GoUInt32>) != null) for (_i => _v in ((@:checkr _d ?? throw "null pointer dereference")._hashPrev.__slice__(0) : go.Slice<go.GoUInt32>)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L143"
                    if (((_v : go.GoInt) > _delta : Bool)) {
                        (@:checkr _d ?? throw "null pointer dereference")._hashPrev[(_i : go.GoInt)] = (((_v : go.GoInt) - _delta : go.GoInt) : go.GoUInt32);
                    } else {
                        (@:checkr _d ?? throw "null pointer dereference")._hashPrev[(_i : go.GoInt)] = (0u32 : go.GoUInt32);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L149"
                if (((@:checkr _d ?? throw "null pointer dereference")._hashHead.__slice__(0) : go.Slice<go.GoUInt32>) != null) for (_i => _v in ((@:checkr _d ?? throw "null pointer dereference")._hashHead.__slice__(0) : go.Slice<go.GoUInt32>)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L150"
                    if (((_v : go.GoInt) > _delta : Bool)) {
                        (@:checkr _d ?? throw "null pointer dereference")._hashHead[(_i : go.GoInt)] = (((_v : go.GoInt) - _delta : go.GoInt) : go.GoUInt32);
                    } else {
                        (@:checkr _d ?? throw "null pointer dereference")._hashHead[(_i : go.GoInt)] = (0u32 : go.GoUInt32);
                    };
                };
            };
        };
        var _n = (((@:checkr _d ?? throw "null pointer dereference")._window.__slice__((@:checkr _d ?? throw "null pointer dereference")._windowEnd) : go.Slice<go.GoUInt8>).__copyTo__(_b) : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._windowEnd = ((@:checkr _d ?? throw "null pointer dereference")._windowEnd + (_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L160"
        return _n;
    }
}
