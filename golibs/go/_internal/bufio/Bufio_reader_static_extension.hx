package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
@:keep @:allow(go._internal.bufio.Bufio.Reader_asInterface) class Reader_static_extension {
    @:keep
    @:tdfield
    static public function _writeBuf( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var __tmp__ = _w.write(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._r, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L564"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L565"
            throw ({
                final __t__ = go._internal.bufio.Bufio__errnegativewrite._errNegativeWrite;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        (@:checkr _b ?? throw "null pointer dereference")._r = ((@:checkr _b ?? throw "null pointer dereference")._r + (_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L568"
        return { _0 : (_n : go.GoInt64), _1 : _err };
    }
    @:keep
    @:tdfield
    static public function writeTo( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        (@:checkr _b ?? throw "null pointer dereference")._lastByte = (-1 : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
        {
            var __tmp__ = _b._writeBuf(_w);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L522"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L523"
            return { _0 : _n, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L526"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _b ?? throw "null pointer dereference")._rd;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotio_writertodotwriterto.__type__godot_internaldotiodotIo_writertodotWriterTo) : go._internal.io.Io_writerto.WriterTo), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.Io_writerto.WriterTo), _1 : false };
            }, _r = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                var __tmp__ = _r.writeTo(_w), _m:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                _n = (_n + (_m) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L529"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L532"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _w;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotio_readerfromdotreaderfrom.__type__godot_internaldotiodotIo_readerfromdotReaderFrom) : go._internal.io.Io_readerfrom.ReaderFrom), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.Io_readerfrom.ReaderFrom), _1 : false };
            }, _w = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                var __tmp__ = _w.readFrom((@:checkr _b ?? throw "null pointer dereference")._rd), _m:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                _n = (_n + (_m) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L535"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L538"
        if ((((@:checkr _b ?? throw "null pointer dereference")._w - (@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt) < ((@:checkr _b ?? throw "null pointer dereference")._buf.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L539"
            _b._fill();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L542"
        while (((@:checkr _b ?? throw "null pointer dereference")._r < (@:checkr _b ?? throw "null pointer dereference")._w : Bool)) {
            var __tmp__ = _b._writeBuf(_w), _m:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
            _n = (_n + (_m) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L546"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L547"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L549"
            _b._fill();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L552"
        if (({
            final __t__ = (@:checkr _b ?? throw "null pointer dereference")._err;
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
            (@:checkr _b ?? throw "null pointer dereference")._err = (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L556"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _b._readErr() };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function readString( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _delim:go.GoUInt8):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var __tmp__ = _b._collectFragments(_delim), _full:go.Slice<go.Slice<go.GoUInt8>> = __tmp__._0, _frag:go.Slice<go.GoUInt8> = __tmp__._1, _n:go.GoInt = __tmp__._2, _err:go.Error = __tmp__._3;
        var _buf:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L504"
        _buf.grow(_n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L506"
        if (_full != null) for (__0 => _fb in _full) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L507"
            _buf.write(_fb);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L509"
        _buf.write(_frag);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L510"
        return { _0 : (_buf.string() : go.GoString)?.__copy__(), _1 : _err };
    }
    @:keep
    @:tdfield
    static public function readBytes( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _delim:go.GoUInt8):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var __tmp__ = _b._collectFragments(_delim), _full:go.Slice<go.Slice<go.GoUInt8>> = __tmp__._0, _frag:go.Slice<go.GoUInt8> = __tmp__._1, _n:go.GoInt = __tmp__._2, _err:go.Error = __tmp__._3;
        var _buf = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L486"
        if (_full != null) for (_i => _ in _full) {
            _n = (_n + ((_buf.__slice__(_n) : go.Slice<go.GoUInt8>).__copyTo__(_full[(_i : go.GoInt)])) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L489"
        (_buf.__slice__(_n) : go.Slice<go.GoUInt8>).__copyTo__(_frag);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L490"
        return { _0 : _buf, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _collectFragments( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _delim:go.GoUInt8):{ var _0 : go.Slice<go.Slice<go.GoUInt8>>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.GoInt; var _3 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var _fullBuffers = (null : go.Slice<go.Slice<go.GoUInt8>>), _finalFragment = (null : go.Slice<go.GoUInt8>), _totalLen = (0 : go.GoInt), _err = (null : go.Error);
        var _frag:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L452"
        while (true) {
            var _e:go.Error = (null : go.Error);
            {
                var __tmp__ = _b.readSlice(_delim);
                _frag = @:tmpset0 __tmp__._0;
                _e = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L455"
            if (_e == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L456"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L458"
            if (({
                final __t__ = _e;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) != (({
                final __t__ = go._internal.bufio.Bufio_errbufferfull.errBufferFull;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                _err = _e;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L460"
                break;
            };
            var _buf = go._internal.bytes.Bytes_clone.clone(_frag);
            _fullBuffers = (_fullBuffers.__append__(_buf) : go.Slice<go.Slice<go.GoUInt8>>);
            _totalLen = (_totalLen + ((_buf.length)) : go.GoInt);
        };
        _totalLen = (_totalLen + ((_frag.length)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L470"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.Slice<go.GoUInt8>>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.GoInt; var _3 : go.Error; } = { _0 : _fullBuffers, _1 : _frag, _2 : _totalLen, _3 : _err };
            _fullBuffers = __tmp__._0;
            _finalFragment = __tmp__._1;
            _totalLen = __tmp__._2;
            _err = __tmp__._3;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function readLine( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; var _2 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var _line = (null : go.Slice<go.GoUInt8>), _isPrefix = false, _err = (null : go.Error);
        {
            var __tmp__ = _b.readSlice((10 : go.GoUInt8));
            _line = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L409"
        if (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.bufio.Bufio_errbufferfull.errBufferFull;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L411"
            if ((((_line.length) > (0 : go.GoInt) : Bool) && (_line[((_line.length) - (1 : go.GoInt) : go.GoInt)] == (13 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L414"
                if ((@:checkr _b ?? throw "null pointer dereference")._r == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L416"
                    throw new go.AnyInterface(("bufio: tried to rewind past start of buffer" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L418"
                (@:checkr _b ?? throw "null pointer dereference")._r--;
                _line = (_line.__slice__(0, ((_line.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L421"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; var _2 : go.Error; } = { _0 : _line, _1 : true, _2 : (null : go.Error) };
                _line = __tmp__._0;
                _isPrefix = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L424"
        if ((_line.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L425"
            if (_err != null) {
                _line = (null : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L428"
            return { _0 : _line, _1 : _isPrefix, _2 : _err };
        };
        _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L432"
        if (_line[((_line.length) - (1 : go.GoInt) : go.GoInt)] == ((10 : go.GoUInt8))) {
            var _drop = (1 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L434"
            if ((((_line.length) > (1 : go.GoInt) : Bool) && (_line[((_line.length) - (2 : go.GoInt) : go.GoInt)] == (13 : go.GoUInt8)) : Bool)) {
                _drop = (2 : go.GoInt);
            };
            _line = (_line.__slice__(0, ((_line.length) - _drop : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L439"
        return { _0 : _line, _1 : _isPrefix, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function readSlice( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _delim:go.GoUInt8):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var _line = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var _s = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L352"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L354"
            {
                var _i = (go._internal.bytes.Bytes_indexbyte.indexByte(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(((@:checkr _b ?? throw "null pointer dereference")._r + _s : go.GoInt), (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>), _delim) : go.GoInt);
                if ((_i >= (0 : go.GoInt) : Bool)) {
                    _i = (_i + (_s) : go.GoInt);
                    _line = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._r, (((@:checkr _b ?? throw "null pointer dereference")._r + _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
                    (@:checkr _b ?? throw "null pointer dereference")._r = ((@:checkr _b ?? throw "null pointer dereference")._r + ((_i + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L358"
                    break;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L362"
            if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
                _line = ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._r, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>);
                (@:checkr _b ?? throw "null pointer dereference")._r = (@:checkr _b ?? throw "null pointer dereference")._w;
                _err = _b._readErr();
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L366"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L370"
            if ((_b.buffered() >= ((@:checkr _b ?? throw "null pointer dereference")._buf.length) : Bool)) {
                (@:checkr _b ?? throw "null pointer dereference")._r = (@:checkr _b ?? throw "null pointer dereference")._w;
                _line = (@:checkr _b ?? throw "null pointer dereference")._buf;
                _err = go._internal.bufio.Bufio_errbufferfull.errBufferFull;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L374"
                break;
            };
            _s = ((@:checkr _b ?? throw "null pointer dereference")._w - (@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L379"
            _b._fill();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L383"
        {
            var _i = ((_line.length) - (1 : go.GoInt) : go.GoInt);
            if ((_i >= (0 : go.GoInt) : Bool)) {
                (@:checkr _b ?? throw "null pointer dereference")._lastByte = (_line[(_i : go.GoInt)] : go.GoInt);
                (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L388"
        return { _0 : _line, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function buffered( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L338"
        return ((@:checkr _b ?? throw "null pointer dereference")._w - (@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function unreadRune( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):go.Error {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L328"
        if ((((@:checkr _b ?? throw "null pointer dereference")._lastRuneSize < (0 : go.GoInt) : Bool) || ((@:checkr _b ?? throw "null pointer dereference")._r < (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L329"
            return go._internal.bufio.Bufio_errinvalidunreadrune.errInvalidUnreadRune;
        };
        (@:checkr _b ?? throw "null pointer dereference")._r = ((@:checkr _b ?? throw "null pointer dereference")._r - ((@:checkr _b ?? throw "null pointer dereference")._lastRuneSize) : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastByte = (-1 : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L334"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function readRune( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var _r = (0 : go.GoInt32), _size = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L306"
        while (((((((@:checkr _b ?? throw "null pointer dereference")._r + (4 : go.GoInt) : go.GoInt) > (@:checkr _b ?? throw "null pointer dereference")._w : Bool) && !go._internal.unicode.utf8.Utf8_fullrune.fullRune(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._r, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>)) : Bool) && (@:checkr _b ?? throw "null pointer dereference")._err == null : Bool) && (((@:checkr _b ?? throw "null pointer dereference")._w - (@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt) < ((@:checkr _b ?? throw "null pointer dereference")._buf.length) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L307"
            _b._fill();
        };
        (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L310"
        if ((@:checkr _b ?? throw "null pointer dereference")._r == ((@:checkr _b ?? throw "null pointer dereference")._w)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L311"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt32), _1 : (0 : go.GoInt), _2 : _b._readErr() };
                _r = __tmp__._0;
                _size = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        {
            final __tmp__0 = ((@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt)] : go.GoInt32);
            final __tmp__1 = (1 : go.GoInt);
            _r = @:binopAssign __tmp__0;
            _size = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L314"
        if ((_r >= (128 : go.GoInt32) : Bool)) {
            {
                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._r, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>));
                _r = @:tmpset0 __tmp__._0;
                _size = @:tmpset0 __tmp__._1;
            };
        };
        (@:checkr _b ?? throw "null pointer dereference")._r = ((@:checkr _b ?? throw "null pointer dereference")._r + (_size) : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastByte = ((@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._r - (1 : go.GoInt) : go.GoInt)] : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = _size;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L320"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _r, _1 : _size, _2 : (null : go.Error) };
            _r = __tmp__._0;
            _size = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function unreadByte( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):go.Error {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L286"
        if ((((@:checkr _b ?? throw "null pointer dereference")._lastByte < (0 : go.GoInt) : Bool) || ((@:checkr _b ?? throw "null pointer dereference")._r == ((0 : go.GoInt)) && ((@:checkr _b ?? throw "null pointer dereference")._w > (0 : go.GoInt) : Bool) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L287"
            return go._internal.bufio.Bufio_errinvalidunreadbyte.errInvalidUnreadByte;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L290"
        if (((@:checkr _b ?? throw "null pointer dereference")._r > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L291"
            (@:checkr _b ?? throw "null pointer dereference")._r--;
        } else {
            (@:checkr _b ?? throw "null pointer dereference")._w = (1 : go.GoInt);
        };
        (@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt)] = ((@:checkr _b ?? throw "null pointer dereference")._lastByte : go.GoUInt8);
        (@:checkr _b ?? throw "null pointer dereference")._lastByte = (-1 : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L299"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function readByte( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):{ var _0 : go.GoUInt8; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L268"
        while ((@:checkr _b ?? throw "null pointer dereference")._r == ((@:checkr _b ?? throw "null pointer dereference")._w)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L269"
            if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L270"
                return { _0 : (0 : go.GoUInt8), _1 : _b._readErr() };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L272"
            _b._fill();
        };
        var _c = ((@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L275"
        (@:checkr _b ?? throw "null pointer dereference")._r++;
        (@:checkr _b ?? throw "null pointer dereference")._lastByte = (_c : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L277"
        return { _0 : _c, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function read( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        _n = (_p.length);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L217"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L218"
            if ((_b.buffered() > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L219"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L221"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _b._readErr() };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L223"
        if ((@:checkr _b ?? throw "null pointer dereference")._r == ((@:checkr _b ?? throw "null pointer dereference")._w)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L224"
            if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L225"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _b._readErr() };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L227"
            if (((_p.length) >= ((@:checkr _b ?? throw "null pointer dereference")._buf.length) : Bool)) {
                {
                    var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._rd.read(_p);
                    _n = @:tmpset0 __tmp__._0;
                    (@:checkr _b ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L231"
                if ((_n < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L232"
                    throw ({
                        final __t__ = go._internal.bufio.Bufio__errnegativeread._errNegativeRead;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L234"
                if ((_n > (0 : go.GoInt) : Bool)) {
                    (@:checkr _b ?? throw "null pointer dereference")._lastByte = (_p[(_n - (1 : go.GoInt) : go.GoInt)] : go.GoInt);
                    (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L238"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _b._readErr() };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            (@:checkr _b ?? throw "null pointer dereference")._r = (0 : go.GoInt);
            (@:checkr _b ?? throw "null pointer dereference")._w = (0 : go.GoInt);
            {
                var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._rd.read((@:checkr _b ?? throw "null pointer dereference")._buf);
                _n = @:tmpset0 __tmp__._0;
                (@:checkr _b ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L245"
            if ((_n < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L246"
                throw ({
                    final __t__ = go._internal.bufio.Bufio__errnegativeread._errNegativeRead;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L248"
            if (_n == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L249"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _b._readErr() };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            (@:checkr _b ?? throw "null pointer dereference")._w = ((@:checkr _b ?? throw "null pointer dereference")._w + (_n) : go.GoInt);
        };
        _n = _p.__copyTo__(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._r, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>));
        (@:checkr _b ?? throw "null pointer dereference")._r = ((@:checkr _b ?? throw "null pointer dereference")._r + (_n) : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastByte = ((@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._r - (1 : go.GoInt) : go.GoInt)] : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L261"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function discard( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _n:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var _discarded = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L177"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L178"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.bufio.Bufio_errnegativecount.errNegativeCount };
                _discarded = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L180"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L181"
            return { _0 : _discarded, _1 : _err };
        };
        (@:checkr _b ?? throw "null pointer dereference")._lastByte = (-1 : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
        var _remain = (_n : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L188"
        while (true) {
            var _skip = (_b.buffered() : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L190"
            if (_skip == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L191"
                _b._fill();
                _skip = _b.buffered();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L194"
            if ((_skip > _remain : Bool)) {
                _skip = _remain;
            };
            (@:checkr _b ?? throw "null pointer dereference")._r = ((@:checkr _b ?? throw "null pointer dereference")._r + (_skip) : go.GoInt);
            _remain = (_remain - (_skip) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L199"
            if (_remain == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L200"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                    _discarded = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L202"
            if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L203"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_n - _remain : go.GoInt), _1 : _b._readErr() };
                    _discarded = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function peek( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _n:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L143"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L144"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.bufio.Bufio_errnegativecount.errNegativeCount };
        };
        (@:checkr _b ?? throw "null pointer dereference")._lastByte = (-1 : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._lastRuneSize = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L150"
        while ((((((@:checkr _b ?? throw "null pointer dereference")._w - (@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt) < _n : Bool) && (((@:checkr _b ?? throw "null pointer dereference")._w - (@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt) < ((@:checkr _b ?? throw "null pointer dereference")._buf.length) : Bool) : Bool) && ((@:checkr _b ?? throw "null pointer dereference")._err == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L151"
            _b._fill();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L154"
        if ((_n > ((@:checkr _b ?? throw "null pointer dereference")._buf.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L155"
            return { _0 : ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._r, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>), _1 : go._internal.bufio.Bufio_errbufferfull.errBufferFull };
        };
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L160"
        {
            var _avail = ((@:checkr _b ?? throw "null pointer dereference")._w - (@:checkr _b ?? throw "null pointer dereference")._r : go.GoInt);
            if ((_avail < _n : Bool)) {
                _n = _avail;
                _err = _b._readErr();
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L164"
                if (_err == null) {
                    _err = go._internal.bufio.Bufio_errbufferfull.errBufferFull;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L168"
        return { _0 : ((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._r, ((@:checkr _b ?? throw "null pointer dereference")._r + _n : go.GoInt)) : go.Slice<go.GoUInt8>), _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _readErr( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):go.Error {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        var _err = ((@:checkr _b ?? throw "null pointer dereference")._err : go.Error);
        (@:checkr _b ?? throw "null pointer dereference")._err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L132"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _fill( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):Void {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L101"
        if (((@:checkr _b ?? throw "null pointer dereference")._r > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L102"
            (@:checkr _b ?? throw "null pointer dereference")._buf.__copyTo__(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._r, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>));
            (@:checkr _b ?? throw "null pointer dereference")._w = ((@:checkr _b ?? throw "null pointer dereference")._w - ((@:checkr _b ?? throw "null pointer dereference")._r) : go.GoInt);
            (@:checkr _b ?? throw "null pointer dereference")._r = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L107"
        if (((@:checkr _b ?? throw "null pointer dereference")._w >= ((@:checkr _b ?? throw "null pointer dereference")._buf.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L108"
            throw new go.AnyInterface(("bufio: tried to fill full buffer" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L112"
        {
            var _i = (100 : go.GoInt);
            while ((_i > (0 : go.GoInt) : Bool)) {
                var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._rd.read(((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__((@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L114"
                if ((_n < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L115"
                    throw ({
                        final __t__ = go._internal.bufio.Bufio__errnegativeread._errNegativeRead;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    });
                };
(@:checkr _b ?? throw "null pointer dereference")._w = ((@:checkr _b ?? throw "null pointer dereference")._w + (_n) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L118"
                if (_err != null) {
                    (@:checkr _b ?? throw "null pointer dereference")._err = _err;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L120"
                    return;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L122"
                if ((_n > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L123"
                    return;
                };
                _i--;
            };
        };
        (@:checkr _b ?? throw "null pointer dereference")._err = go._internal.io.Io_errnoprogress.errNoProgress;
    }
    @:keep
    @:tdfield
    static public function _reset( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _buf:go.Slice<go.GoUInt8>, _r:go._internal.io.Io_reader.Reader):Void {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        {
            var __tmp__ = ({ _buf : _buf, _rd : _r, _lastByte : (-1 : go.GoInt), _lastRuneSize : (-1 : go.GoInt) } : go._internal.bufio.Bufio_reader.Reader);
            var x = (_b : go._internal.bufio.Bufio_reader.Reader);
            x._buf = __tmp__?._buf;
            x._rd = __tmp__?._rd;
            x._r = __tmp__?._r;
            x._w = __tmp__?._w;
            x._err = __tmp__?._err;
            x._lastByte = __tmp__?._lastByte;
            x._lastRuneSize = __tmp__?._lastRuneSize;
        };
    }
    @:keep
    @:tdfield
    static public function reset( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _r:go._internal.io.Io_reader.Reader):Void {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L78"
        if (new go.AnyInterface(go.Go.asInterface(_b, _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }))) == (({
            final __t__ = _r;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L79"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L81"
        if ((@:checkr _b ?? throw "null pointer dereference")._buf == null) {
            (@:checkr _b ?? throw "null pointer dereference")._buf = (new go.Slice<go.GoUInt8>((4096 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L84"
        _b._reset((@:checkr _b ?? throw "null pointer dereference")._buf, _r);
    }
    @:keep
    @:tdfield
    static public function size( _b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.bufio.Bufio_reader.Reader> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L67"
        return ((@:checkr _b ?? throw "null pointer dereference")._buf.length);
    }
}
