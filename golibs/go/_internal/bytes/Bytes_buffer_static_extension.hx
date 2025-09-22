package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
@:keep @:allow(go._internal.bytes.Bytes.Buffer_asInterface) class Buffer_static_extension {
    @:keep
    @:tdfield
    static public function readString( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _delim:go.GoUInt8):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _line = ("" : go.GoString), _err = (null : go.Error);
        var __tmp__ = _b._readSlice(_delim), _slice:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L460"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Error; } = { _0 : (_slice : go.GoString)?.__copy__(), _1 : _err };
            _line = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readSlice( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _delim:go.GoUInt8):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _line = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var _i = (go._internal.bytes.Bytes_indexbyte.indexByte(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off) : go.Slice<go.GoUInt8>), _delim) : go.GoInt);
        var _end = (((@:checkr _b ?? throw "null pointer dereference")._off + _i : go.GoInt) + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L442"
        if ((_i < (0 : go.GoInt) : Bool)) {
            _end = ((@:checkr _b ?? throw "null pointer dereference")._buf.length);
            _err = go._internal.io.Io_eof.eOF;
        };
        _line = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off, _end) : go.Slice<go.GoUInt8>);
        (@:checkr _b ?? throw "null pointer dereference")._off = _end;
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (-1 : go._internal.bytes.Bytes_t_readop.T_readOp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L449"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _line, _1 : _err };
            _line = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function readBytes( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _delim:go.GoUInt8):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _line = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var __tmp__ = _b._readSlice(_delim), _slice:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        _line = (_line.__append__(...(_slice : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L435"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _line, _1 : _err };
            _line = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function unreadByte( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):go.Error {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L414"
        if ((@:checkr _b ?? throw "null pointer dereference")._lastRead == ((0 : go._internal.bytes.Bytes_t_readop.T_readOp))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L415"
            return go._internal.bytes.Bytes__errunreadbyte._errUnreadByte;
        };
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L418"
        if (((@:checkr _b ?? throw "null pointer dereference")._off > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L419"
            (@:checkr _b ?? throw "null pointer dereference")._off--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L421"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function unreadRune( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):go.Error {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L397"
        if (((@:checkr _b ?? throw "null pointer dereference")._lastRead <= (0 : go._internal.bytes.Bytes_t_readop.T_readOp) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L398"
            return go._internal.errors.Errors_new_.new_(("bytes.Buffer: UnreadRune: previous operation was not a successful ReadRune" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L400"
        if (((@:checkr _b ?? throw "null pointer dereference")._off >= ((@:checkr _b ?? throw "null pointer dereference")._lastRead : go.GoInt) : Bool)) {
            (@:checkr _b ?? throw "null pointer dereference")._off = ((@:checkr _b ?? throw "null pointer dereference")._off - (((@:checkr _b ?? throw "null pointer dereference")._lastRead : go.GoInt)) : go.GoInt);
        };
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L404"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function readRune( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _r = (0 : go.GoInt32), _size = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L374"
        if (_b._empty()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L376"
            _b.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L377"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt32), _1 : (0 : go.GoInt), _2 : go._internal.io.Io_eof.eOF };
                _r = __tmp__._0;
                _size = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var _c = ((@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._off : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L380"
        if ((_c < (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L381"
            (@:checkr _b ?? throw "null pointer dereference")._off++;
            (@:checkr _b ?? throw "null pointer dereference")._lastRead = (1 : go._internal.bytes.Bytes_t_readop.T_readOp);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L383"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (_c : go.GoInt32), _1 : (1 : go.GoInt), _2 : (null : go.Error) };
                _r = __tmp__._0;
                _size = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off) : go.Slice<go.GoUInt8>)), _r:go.GoInt32 = __tmp__._0, _n:go.GoInt = __tmp__._1;
        (@:checkr _b ?? throw "null pointer dereference")._off = ((@:checkr _b ?? throw "null pointer dereference")._off + (_n) : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (_n : go._internal.bytes.Bytes_t_readop.T_readOp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L388"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _r, _1 : _n, _2 : (null : go.Error) };
            _r = __tmp__._0;
            _size = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function readByte( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):{ var _0 : go.GoUInt8; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L357"
        if (_b._empty()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L359"
            _b.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L360"
            return { _0 : (0 : go.GoUInt8), _1 : go._internal.io.Io_eof.eOF };
        };
        var _c = ((@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._off : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L363"
        (@:checkr _b ?? throw "null pointer dereference")._off++;
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (-1 : go._internal.bytes.Bytes_t_readop.T_readOp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L365"
        return { _0 : _c, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function next( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _n:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        var _m = (_b.len() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L343"
        if ((_n > _m : Bool)) {
            _n = _m;
        };
        var _data = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off, ((@:checkr _b ?? throw "null pointer dereference")._off + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
        (@:checkr _b ?? throw "null pointer dereference")._off = ((@:checkr _b ?? throw "null pointer dereference")._off + (_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L348"
        if ((_n > (0 : go.GoInt) : Bool)) {
            (@:checkr _b ?? throw "null pointer dereference")._lastRead = (-1 : go._internal.bytes.Bytes_t_readop.T_readOp);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L351"
        return _data;
    }
    @:keep
    @:tdfield
    static public function read( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L320"
        if (_b._empty()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L322"
            _b.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L323"
            if ((_p.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L324"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L326"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        _n = _p.__copyTo__(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off) : go.Slice<go.GoUInt8>));
        (@:checkr _b ?? throw "null pointer dereference")._off = ((@:checkr _b ?? throw "null pointer dereference")._off + (_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L330"
        if ((_n > (0 : go.GoInt) : Bool)) {
            (@:checkr _b ?? throw "null pointer dereference")._lastRead = (-1 : go._internal.bytes.Bytes_t_readop.T_readOp);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L333"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function writeRune( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _r:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L301"
        if (((_r : go.GoUInt32) < (128u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L302"
            _b.writeByte((_r : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L303"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (1 : go.GoInt), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        var __tmp__ = _b._tryGrowByReslice((4 : go.GoInt)), _m:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L307"
        if (!_ok) {
            _m = _b._grow((4 : go.GoInt));
        };
        (@:checkr _b ?? throw "null pointer dereference")._buf = go._internal.unicode.utf8.Utf8_appendrune.appendRune(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, _m) : go.Slice<go.GoUInt8>), _r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L311"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (((@:checkr _b ?? throw "null pointer dereference")._buf.length) - _m : go.GoInt), _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function writeByte( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _c:go.GoUInt8):go.Error {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        var __tmp__ = _b._tryGrowByReslice((1 : go.GoInt)), _m:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L288"
        if (!_ok) {
            _m = _b._grow((1 : go.GoInt));
        };
        (@:checkr _b ?? throw "null pointer dereference")._buf[(_m : go.GoInt)] = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L292"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function writeTo( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L260"
        {
            var _nBytes = (_b.len() : go.GoInt);
            if ((_nBytes > (0 : go.GoInt) : Bool)) {
                var __tmp__ = _w.write(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off) : go.Slice<go.GoUInt8>)), _m:go.GoInt = __tmp__._0, _e:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L262"
                if ((_m > _nBytes : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L263"
                    throw new go.AnyInterface(("bytes.Buffer.WriteTo: invalid Write count" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
                (@:checkr _b ?? throw "null pointer dereference")._off = ((@:checkr _b ?? throw "null pointer dereference")._off + (_m) : go.GoInt);
                _n = (_m : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L267"
                if (_e != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L268"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _e };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L272"
                if (_m != (_nBytes)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L273"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : go._internal.io.Io_errshortwrite.errShortWrite };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L277"
        _b.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L278"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function readFrom( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L208"
        while (true) {
            var _i = (_b._grow((512 : go.GoInt)) : go.GoInt);
            (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, _i) : go.Slice<go.GoUInt8>);
            var __tmp__ = _r.read(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(_i, (@:checkr _b ?? throw "null pointer dereference")._buf.capacity) : go.Slice<go.GoUInt8>)), _m:go.GoInt = __tmp__._0, _e:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L212"
            if ((_m < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L213"
                throw ({
                    final __t__ = go._internal.bytes.Bytes__errnegativeread._errNegativeRead;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                });
            };
            (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, (_i + _m : go.GoInt)) : go.Slice<go.GoUInt8>);
            _n = (_n + ((_m : go.GoInt64)) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L218"
            if (({
                final __t__ = _e;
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L219"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L221"
            if (_e != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L222"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _e };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function writeString( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        var __tmp__ = _b._tryGrowByReslice((_s.length)), _m:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L190"
        if (!_ok) {
            _m = _b._grow((_s.length));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L193"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(_m) : go.Slice<go.GoUInt8>).__copyTo__(_s), _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function write( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        var __tmp__ = _b._tryGrowByReslice((_p.length)), _m:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L178"
        if (!_ok) {
            _m = _b._grow((_p.length));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L181"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(_m) : go.Slice<go.GoUInt8>).__copyTo__(_p), _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function grow( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _n:go.GoInt):Void {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L165"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L166"
            throw new go.AnyInterface(("bytes.Buffer.Grow: negative count" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _m = (_b._grow(_n) : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, _m) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _grow( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _n:go.GoInt):go.GoInt {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        var _m = (_b.len() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L129"
        if (((_m == (0 : go.GoInt)) && ((@:checkr _b ?? throw "null pointer dereference")._off != (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L130"
            _b.reset();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L133"
        {
            var __tmp__ = _b._tryGrowByReslice(_n), _i:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L134"
                return _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L136"
        if ((((@:checkr _b ?? throw "null pointer dereference")._buf == null) && (_n <= (64 : go.GoInt) : Bool) : Bool)) {
            (@:checkr _b ?? throw "null pointer dereference")._buf = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), (64 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L138"
            return (0 : go.GoInt);
        };
        var _c = ((@:checkr _b ?? throw "null pointer dereference")._buf.capacity : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L141"
        if ((_n <= ((_c / (2 : go.GoInt) : go.GoInt) - _m : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L146"
            (@:checkr _b ?? throw "null pointer dereference")._buf.__copyTo__(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off) : go.Slice<go.GoUInt8>));
        } else if ((_c > (((2147483647 : go.GoInt) - _c : go.GoInt) - _n : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L148"
            throw ({
                final __t__ = go._internal.bytes.Bytes_errtoolarge.errTooLarge;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        } else {
            (@:checkr _b ?? throw "null pointer dereference")._buf = go._internal.bytes.Bytes__growslice._growSlice(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off) : go.Slice<go.GoUInt8>), ((@:checkr _b ?? throw "null pointer dereference")._off + _n : go.GoInt));
        };
        (@:checkr _b ?? throw "null pointer dereference")._off = (0 : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, (_m + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L156"
        return _m;
    }
    @:keep
    @:tdfield
    static public function _tryGrowByReslice( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _n:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; } {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L116"
        {
            var _l = ((@:checkr _b ?? throw "null pointer dereference")._buf.length : go.GoInt);
            if ((_n <= ((@:checkr _b ?? throw "null pointer dereference")._buf.capacity - _l : go.GoInt) : Bool)) {
                (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, (_l + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L118"
                return { _0 : _l, _1 : true };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L120"
        return { _0 : (0 : go.GoInt), _1 : false };
    }
    @:keep
    @:tdfield
    static public function reset( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):Void {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        (@:checkr _b ?? throw "null pointer dereference")._off = (0 : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
    }
    @:keep
    @:tdfield
    static public function truncate( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _n:go.GoInt):Void {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L92"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L93"
            _b.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L94"
            return;
        };
        (@:checkr _b ?? throw "null pointer dereference")._lastRead = (0 : go._internal.bytes.Bytes_t_readop.T_readOp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L97"
        if (((_n < (0 : go.GoInt) : Bool) || (_n > _b.len() : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L98"
            throw new go.AnyInterface(("bytes.Buffer: truncation out of range" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, ((@:checkr _b ?? throw "null pointer dereference")._off + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function available( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L86"
        return ((@:checkr _b ?? throw "null pointer dereference")._buf.capacity - ((@:checkr _b ?? throw "null pointer dereference")._buf.length) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function cap( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L83"
        return (@:checkr _b ?? throw "null pointer dereference")._buf.capacity;
    }
    @:keep
    @:tdfield
    static public function len( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L79"
        return (((@:checkr _b ?? throw "null pointer dereference")._buf.length) - (@:checkr _b ?? throw "null pointer dereference")._off : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _empty( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):Bool {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L75"
        return (((@:checkr _b ?? throw "null pointer dereference")._buf.length) <= (@:checkr _b ?? throw "null pointer dereference")._off : Bool);
    }
    @:keep
    @:tdfield
    static public function string( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):go.GoString {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L67"
        if (({
            final value = _b;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L69"
            return ("<nil>" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L71"
        return (((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function availableBuffer( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):go.Slice<go.GoUInt8> {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L60"
        return ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(((@:checkr _b ?? throw "null pointer dereference")._buf.length)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function bytes( _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):go.Slice<go.GoUInt8> {
        @:recv var _b:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L54"
        return ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._off) : go.Slice<go.GoUInt8>);
    }
}
