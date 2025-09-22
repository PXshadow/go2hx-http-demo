package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
@:keep @:allow(go._internal.compress.gzip.Gzip.Reader_asInterface) class Reader_static_extension {
    @:keep
    @:tdfield
    static public function close( _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>):go.Error {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L290"
        return (@:checkr _z ?? throw "null pointer dereference")._decompressor.close();
    }
    @:keep
    @:tdfield
    static public function read( _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader> = _z;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L247"
        if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L248"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L251"
        while (_n == ((0 : go.GoInt))) {
            {
                var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._decompressor.read(_p);
                _n = @:tmpset0 __tmp__._0;
                (@:checkr _z ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            (@:checkr _z ?? throw "null pointer dereference")._digest = go._internal.hash.crc32.Crc32_update.update((@:checkr _z ?? throw "null pointer dereference")._digest, go._internal.hash.crc32.Crc32_ieeetable.iEEETable, (_p.__slice__(0, _n) : go.Slice<go.GoUInt8>));
            (@:checkr _z ?? throw "null pointer dereference")._size = ((@:checkr _z ?? throw "null pointer dereference")._size + ((_n : go.GoUInt32)) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L255"
            if (({
                final __t__ = (@:checkr _z ?? throw "null pointer dereference")._err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) != (({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L257"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L261"
            {
                var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _z ?? throw "null pointer dereference")._r, ((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    (@:checkr _z ?? throw "null pointer dereference")._err = go._internal.compress.gzip.Gzip__noeof._noEOF(_err);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L263"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            var _digest = (go._internal.compress.gzip.Gzip__le._le.uint32(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (4 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
            var _size = (go._internal.compress.gzip.Gzip__le._le.uint32(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L267"
            if (((_digest != (@:checkr _z ?? throw "null pointer dereference")._digest) || (_size != (@:checkr _z ?? throw "null pointer dereference")._size) : Bool)) {
                (@:checkr _z ?? throw "null pointer dereference")._err = go._internal.compress.gzip.Gzip_errchecksum.errChecksum;
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L269"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            {
                final __tmp__0 = (0u32 : go.GoUInt32);
                final __tmp__1 = (0u32 : go.GoUInt32);
                (@:checkr _z ?? throw "null pointer dereference")._digest = @:binopAssign __tmp__0;
                (@:checkr _z ?? throw "null pointer dereference")._size = @:binopAssign __tmp__1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L274"
            if (!(@:checkr _z ?? throw "null pointer dereference")._multistream) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L275"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : go._internal.io.Io_eof.eOF };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            (@:checkr _z ?? throw "null pointer dereference")._err = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L279"
            {
                {
                    var __tmp__ = _z._readHeader();
                    (@:checkr _z ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
                };
                if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L280"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L284"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readHeader( _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>):{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader> = _z;
        var _hdr = ({} : go._internal.compress.gzip.Gzip_header.Header), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L175"
        {
            {
                var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _z ?? throw "null pointer dereference")._r, ((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (10 : go.GoInt)) : go.Slice<go.GoUInt8>));
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L183"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } = { _0 : _hdr?.__copy__(), _1 : _err };
                    _hdr = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L185"
        if ((((@:checkr _z ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] != ((31 : go.GoUInt8)) || (@:checkr _z ?? throw "null pointer dereference")._buf[(1 : go.GoInt)] != ((139 : go.GoUInt8)) : Bool) || ((@:checkr _z ?? throw "null pointer dereference")._buf[(2 : go.GoInt)] != (8 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L186"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } = { _0 : _hdr?.__copy__(), _1 : go._internal.compress.gzip.Gzip_errheader.errHeader };
                _hdr = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _flg = ((@:checkr _z ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L189"
        {
            var _t = (go._internal.compress.gzip.Gzip__le._le.uint32(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt64);
            if ((_t > (0i64 : go.GoInt64) : Bool)) {
                _hdr.modTime = go._internal.time.Time_unix.unix(_t, (0i64 : go.GoInt64))?.__copy__();
            };
        };
        _hdr.oS = (@:checkr _z ?? throw "null pointer dereference")._buf[(9 : go.GoInt)];
        (@:checkr _z ?? throw "null pointer dereference")._digest = go._internal.hash.crc32.Crc32_checksumieee.checksumIEEE(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (10 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L198"
        if ((_flg & (4 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L199"
            {
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _z ?? throw "null pointer dereference")._r, ((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>));
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L200"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } = { _0 : _hdr?.__copy__(), _1 : go._internal.compress.gzip.Gzip__noeof._noEOF(_err) };
                        _hdr = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            (@:checkr _z ?? throw "null pointer dereference")._digest = go._internal.hash.crc32.Crc32_update.update((@:checkr _z ?? throw "null pointer dereference")._digest, go._internal.hash.crc32.Crc32_ieeetable.iEEETable, ((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>));
            var _data = (new go.Slice<go.GoUInt8>((go._internal.compress.gzip.Gzip__le._le.uint16(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L204"
            {
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _z ?? throw "null pointer dereference")._r, _data);
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L205"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } = { _0 : _hdr?.__copy__(), _1 : go._internal.compress.gzip.Gzip__noeof._noEOF(_err) };
                        _hdr = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            (@:checkr _z ?? throw "null pointer dereference")._digest = go._internal.hash.crc32.Crc32_update.update((@:checkr _z ?? throw "null pointer dereference")._digest, go._internal.hash.crc32.Crc32_ieeetable.iEEETable, _data);
            _hdr.extra = _data;
        };
        var _s:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L212"
        if ((_flg & (8 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L213"
            {
                {
                    var __tmp__ = _z._readString();
                    _s = @:tmpset0 __tmp__._0?.__copy__();
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L214"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } = { _0 : _hdr?.__copy__(), _1 : go._internal.compress.gzip.Gzip__noeof._noEOF(_err) };
                        _hdr = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            _hdr.name = _s?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L219"
        if ((_flg & (16 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L220"
            {
                {
                    var __tmp__ = _z._readString();
                    _s = @:tmpset0 __tmp__._0?.__copy__();
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L221"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } = { _0 : _hdr?.__copy__(), _1 : go._internal.compress.gzip.Gzip__noeof._noEOF(_err) };
                        _hdr = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            _hdr.comment = _s?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L226"
        if ((_flg & (2 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L227"
            {
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _z ?? throw "null pointer dereference")._r, ((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>));
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L228"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } = { _0 : _hdr?.__copy__(), _1 : go._internal.compress.gzip.Gzip__noeof._noEOF(_err) };
                        _hdr = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            var _digest = (go._internal.compress.gzip.Gzip__le._le.uint16(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt16);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L231"
            if (_digest != (((@:checkr _z ?? throw "null pointer dereference")._digest : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L232"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } = { _0 : _hdr?.__copy__(), _1 : go._internal.compress.gzip.Gzip_errheader.errHeader };
                    _hdr = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        (@:checkr _z ?? throw "null pointer dereference")._digest = (0u32 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L237"
        if ((@:checkr _z ?? throw "null pointer dereference")._decompressor == null) {
            (@:checkr _z ?? throw "null pointer dereference")._decompressor = go._internal.compress.flate.Flate_newreader.newReader((@:checkr _z ?? throw "null pointer dereference")._r);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L240"
            (go.Go.typeAssert(({
                final __t__ = (@:checkr _z ?? throw "null pointer dereference")._decompressor;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_resetterdotresetter.__type__godot_internaldotcompressdotflatedotFlate_resetterdotResetter) : go._internal.compress.flate.Flate_resetter.Resetter).reset((@:checkr _z ?? throw "null pointer dereference")._r, (null : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L242"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } = { _0 : _hdr?.__copy__(), _1 : (null : go.Error) };
            _hdr = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readString( _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader> = _z;
        var _err:go.Error = (null : go.Error);
        var _needConv = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L144"
        {
            var _i = (0 : go.GoInt);
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L145"
                if ((_i >= ((@:checkr _z ?? throw "null pointer dereference")._buf.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L146"
                    return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : go._internal.compress.gzip.Gzip_errheader.errHeader };
                };
{
                    var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._r.readByte();
                    (@:checkr _z ?? throw "null pointer dereference")._buf[(_i : go.GoInt)] = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L149"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L150"
                    return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _err };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L152"
                if (((@:checkr _z ?? throw "null pointer dereference")._buf[(_i : go.GoInt)] > (127 : go.GoUInt8) : Bool)) {
                    _needConv = true;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L155"
                if ((@:checkr _z ?? throw "null pointer dereference")._buf[(_i : go.GoInt)] == ((0 : go.GoUInt8))) {
                    (@:checkr _z ?? throw "null pointer dereference")._digest = go._internal.hash.crc32.Crc32_update.update((@:checkr _z ?? throw "null pointer dereference")._digest, go._internal.hash.crc32.Crc32_ieeetable.iEEETable, ((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (_i + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L160"
                    if (_needConv) {
                        var _s = (new go.Slice<go.GoInt32>((0 : go.GoInt).toBasic(), _i).__setNumber32__() : go.Slice<go.GoInt32>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L162"
                        if (((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, _i) : go.Slice<go.GoUInt8>) != null) for (__0 => _v in ((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, _i) : go.Slice<go.GoUInt8>)) {
                            _s = (_s.__append__((_v : go.GoInt32)) : go.Slice<go.GoInt32>);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L165"
                        return { _0 : (_s : go.GoString).__copy__(), _1 : (null : go.Error) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L167"
                    return { _0 : (((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, _i) : go.Slice<go.GoUInt8>) : go.GoString).__copy__(), _1 : (null : go.Error) };
                };
                _i++;
            };
        };
    }
    @:keep
    @:tdfield
    static public function multistream( _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>, _ok:Bool):Void {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader> = _z;
        (@:checkr _z ?? throw "null pointer dereference")._multistream = _ok;
    }
    @:keep
    @:tdfield
    static public function reset( _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>, _r:go._internal.io.Io_reader.Reader):go.Error {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader> = _z;
        {
            var __tmp__ = ({ _decompressor : (@:checkr _z ?? throw "null pointer dereference")._decompressor, _multistream : true } : go._internal.compress.gzip.Gzip_reader.Reader);
            var x = (_z : go._internal.compress.gzip.Gzip_reader.Reader);
            x.header = __tmp__?.header;
            x._r = __tmp__?._r;
            x._decompressor = __tmp__?._decompressor;
            x._digest = __tmp__?._digest;
            x._size = __tmp__?._size;
            x._buf = __tmp__?._buf;
            x._err = __tmp__?._err;
            x._multistream = __tmp__?._multistream;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L108"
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
                (@:checkr _z ?? throw "null pointer dereference")._r = _rr;
            } else {
                (@:checkr _z ?? throw "null pointer dereference")._r = go.Go.asInterface(go._internal.bufio.Bufio_newreader.newReader(_r), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }));
            };
        };
        {
            var __tmp__ = _z._readHeader();
            (@:checkr _z ?? throw "null pointer dereference").header = @:tmpset0 __tmp__._0?.__copy__();
            (@:checkr _z ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gunzip.go#L114"
        return (@:checkr _z ?? throw "null pointer dereference")._err;
    }
}
