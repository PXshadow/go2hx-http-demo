package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
@:keep @:allow(go._internal.bufio.Bufio.Writer_asInterface) class Writer_static_extension {
    @:keep
    @:tdfield
    static public function readFrom( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L785"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L786"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : (0i64 : go.GoInt64), _1 : (@:checkr _b ?? throw "null pointer dereference")._err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _b ?? throw "null pointer dereference")._wr;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotiodotio_readerfromdotreaderfrom.__type__godot_internaldotiodotIo_readerfromdotReaderFrom) : go._internal.io.Io_readerfrom.ReaderFrom), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.io.Io_readerfrom.ReaderFrom), _1 : false };
        }, _readerFrom = __tmp__._0, _readerFromOK = __tmp__._1;
        var _m:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L790"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L791"
            if (_b.available() == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L792"
                {
                    var _err1 = (_b.flush() : go.Error);
                    if (_err1 != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L793"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err1 };
                            _n = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L796"
            if ((_readerFromOK && (_b.buffered() == (0 : go.GoInt)) : Bool)) {
                var __tmp__ = _readerFrom.readFrom(_r), _nn:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                (@:checkr _b ?? throw "null pointer dereference")._err = _err;
                _n = (_n + (_nn) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L800"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            var _nr = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L803"
            while ((_nr < (100 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = _r.read(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>));
                    _m = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L805"
                if (((_m != (0 : go.GoInt)) || (_err != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L806"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L808"
                _nr++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L810"
            if (_nr == ((100 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L811"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : go._internal.io.Io_errnoprogress.errNoProgress };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            (@:checkr _b ?? throw "null pointer dereference")._n = ((@:checkr _b ?? throw "null pointer dereference")._n + (_m) : go.GoInt);
            _n = (_n + ((_m : go.GoInt64)) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L815"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L816"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L819"
        if (({
            final __t__ = _err;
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L821"
            if (_b.available() == ((0 : go.GoInt))) {
                _err = _b.flush();
            } else {
                _err = (null : go.Error);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L827"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function writeString( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        var _sw:go._internal.io.Io_stringwriter.StringWriter = (null : go._internal.io.Io_stringwriter.StringWriter);
        var _tryStringWriter = (true : Bool);
        var _nn = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L752"
        while ((((_s.length) > _b.available() : Bool) && ((@:checkr _b ?? throw "null pointer dereference")._err == null) : Bool)) {
            var _n:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L754"
            if (((_b.buffered() == ((0 : go.GoInt)) && _sw == null : Bool) && _tryStringWriter : Bool)) {
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = (@:checkr _b ?? throw "null pointer dereference")._wr;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), _internal.gotype.Gotype___type__godot_internaldotiodotio_stringwriterdotstringwriter.__type__godot_internaldotiodotIo_stringwriterdotStringWriter) : go._internal.io.Io_stringwriter.StringWriter), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go._internal.io.Io_stringwriter.StringWriter), _1 : false };
                    };
                    _sw = @:tmpset0 __tmp__._0;
                    _tryStringWriter = @:tmpset0 __tmp__._1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L758"
            if (((_b.buffered() == (0 : go.GoInt)) && _tryStringWriter : Bool)) {
                {
                    var __tmp__ = _sw.writeString(_s?.__copy__());
                    _n = @:tmpset0 __tmp__._0;
                    (@:checkr _b ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
                };
            } else {
                _n = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>).__copyTo__(_s);
                (@:checkr _b ?? throw "null pointer dereference")._n = ((@:checkr _b ?? throw "null pointer dereference")._n + (_n) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L766"
                _b.flush();
            };
            _nn = (_nn + (_n) : go.GoInt);
            _s = (_s.__slice__(_n) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L771"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L772"
            return { _0 : _nn, _1 : (@:checkr _b ?? throw "null pointer dereference")._err };
        };
        var _n = (((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>).__copyTo__(_s) : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._n = ((@:checkr _b ?? throw "null pointer dereference")._n + (_n) : go.GoInt);
        _nn = (_nn + (_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L777"
        return { _0 : _nn, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function writeRune( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>, _r:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        var _size = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L717"
        if (((_r : go.GoUInt32) < (128u32 : go.GoUInt32) : Bool)) {
            _err = _b.writeByte((_r : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L719"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L720"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                    _size = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L722"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (1 : go.GoInt), _1 : (null : go.Error) };
                _size = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L724"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L725"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _b ?? throw "null pointer dereference")._err };
                _size = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _n = (_b.available() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L728"
        if ((_n < (4 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L729"
            {
                _b.flush();
                if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L730"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _b ?? throw "null pointer dereference")._err };
                        _size = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            _n = _b.available();
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L733"
            if ((_n < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L735"
                return _b.writeString((_r : go.GoString)?.__copy__());
            };
        };
        _size = go._internal.unicode.utf8.Utf8_encoderune.encodeRune(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>), _r);
        (@:checkr _b ?? throw "null pointer dereference")._n = ((@:checkr _b ?? throw "null pointer dereference")._n + (_size) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L740"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _size, _1 : (null : go.Error) };
            _size = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function writeByte( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>, _c:go.GoUInt8):go.Error {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L702"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L703"
            return (@:checkr _b ?? throw "null pointer dereference")._err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L705"
        if (((_b.available() <= (0 : go.GoInt) : Bool) && (_b.flush() != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L706"
            return (@:checkr _b ?? throw "null pointer dereference")._err;
        };
        (@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._n : go.GoInt)] = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L709"
        (@:checkr _b ?? throw "null pointer dereference")._n++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L710"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function write( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        var _nn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L677"
        while ((((_p.length) > _b.available() : Bool) && ((@:checkr _b ?? throw "null pointer dereference")._err == null) : Bool)) {
            var _n:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L679"
            if (_b.buffered() == ((0 : go.GoInt))) {
                {
                    var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._wr.write(_p);
                    _n = @:tmpset0 __tmp__._0;
                    (@:checkr _b ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
                };
            } else {
                _n = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>).__copyTo__(_p);
                (@:checkr _b ?? throw "null pointer dereference")._n = ((@:checkr _b ?? throw "null pointer dereference")._n + (_n) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L686"
                _b.flush();
            };
            _nn = (_nn + (_n) : go.GoInt);
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L691"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L692"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _nn, _1 : (@:checkr _b ?? throw "null pointer dereference")._err };
                _nn = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _n = (((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>).__copyTo__(_p) : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._n = ((@:checkr _b ?? throw "null pointer dereference")._n + (_n) : go.GoInt);
        _nn = (_nn + (_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L697"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _nn, _1 : (null : go.Error) };
            _nn = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function buffered( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L670"
        return (@:checkr _b ?? throw "null pointer dereference")._n;
    }
    @:keep
    @:tdfield
    static public function availableBuffer( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>):go.Slice<go.GoUInt8> {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L666"
        return (((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>).__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function available( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L659"
        return (((@:checkr _b ?? throw "null pointer dereference")._buf.length) - (@:checkr _b ?? throw "null pointer dereference")._n : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function flush( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>):go.Error {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L636"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L637"
            return (@:checkr _b ?? throw "null pointer dereference")._err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L639"
        if ((@:checkr _b ?? throw "null pointer dereference")._n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L640"
            return (null : go.Error);
        };
        var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._wr.write(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((0 : go.GoInt), (@:checkr _b ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L643"
        if (((_n < (@:checkr _b ?? throw "null pointer dereference")._n : Bool) && (_err == null) : Bool)) {
            _err = go._internal.io.Io_errshortwrite.errShortWrite;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L646"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L647"
            if (((_n > (0 : go.GoInt) : Bool) && (_n < (@:checkr _b ?? throw "null pointer dereference")._n : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L648"
                ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((0 : go.GoInt), ((@:checkr _b ?? throw "null pointer dereference")._n - _n : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(_n, (@:checkr _b ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>));
            };
            (@:checkr _b ?? throw "null pointer dereference")._n = ((@:checkr _b ?? throw "null pointer dereference")._n - (_n) : go.GoInt);
            (@:checkr _b ?? throw "null pointer dereference")._err = _err;
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L652"
            return _err;
        };
        (@:checkr _b ?? throw "null pointer dereference")._n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L655"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function reset( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>, _w:go._internal.io.Io_writer.Writer):Void {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L623"
        if (new go.AnyInterface(go.Go.asInterface(_b, _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }))) == (({
            final __t__ = _w;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L624"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L626"
        if ((@:checkr _b ?? throw "null pointer dereference")._buf == null) {
            (@:checkr _b ?? throw "null pointer dereference")._buf = (new go.Slice<go.GoUInt8>((4096 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        (@:checkr _b ?? throw "null pointer dereference")._err = (null : go.Error);
        (@:checkr _b ?? throw "null pointer dereference")._n = (0 : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._wr = _w;
    }
    @:keep
    @:tdfield
    static public function size( _b:go.Ref<go._internal.bufio.Bufio_writer.Writer>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_writer.Writer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L612"
        return ((@:checkr _b ?? throw "null pointer dereference")._buf.length);
    }
}
