package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
@:keep @:allow(go._internal.compress.gzip.Gzip.Writer_asInterface) class Writer_static_extension {
    @:keep
    @:tdfield
    static public function close( _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>):go.Error {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L229"
        if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L230"
            return (@:checkr _z ?? throw "null pointer dereference")._err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L232"
        if ((@:checkr _z ?? throw "null pointer dereference")._closed) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L233"
            return (null : go.Error);
        };
        (@:checkr _z ?? throw "null pointer dereference")._closed = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L236"
        if (!(@:checkr _z ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L237"
            _z.write((null : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L238"
            if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L239"
                return (@:checkr _z ?? throw "null pointer dereference")._err;
            };
        };
        (@:checkr _z ?? throw "null pointer dereference")._err = (@:checkr _z ?? throw "null pointer dereference")._compressor.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L243"
        if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L244"
            return (@:checkr _z ?? throw "null pointer dereference")._err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L246"
        go._internal.compress.gzip.Gzip__le._le.putUint32(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (4 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _z ?? throw "null pointer dereference")._digest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L247"
        go._internal.compress.gzip.Gzip__le._le.putUint32(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _z ?? throw "null pointer dereference")._size);
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._w.write(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>));
            (@:checkr _z ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L249"
        return (@:checkr _z ?? throw "null pointer dereference")._err;
    }
    @:keep
    @:tdfield
    static public function flush( _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>):go.Error {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L209"
        if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L210"
            return (@:checkr _z ?? throw "null pointer dereference")._err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L212"
        if ((@:checkr _z ?? throw "null pointer dereference")._closed) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L213"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L215"
        if (!(@:checkr _z ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L216"
            _z.write((null : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L217"
            if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L218"
                return (@:checkr _z ?? throw "null pointer dereference")._err;
            };
        };
        (@:checkr _z ?? throw "null pointer dereference")._err = (@:checkr _z ?? throw "null pointer dereference")._compressor.flush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L222"
        return (@:checkr _z ?? throw "null pointer dereference")._err;
    }
    @:keep
    @:tdfield
    static public function write( _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L140"
        if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L141"
            return { _0 : (0 : go.GoInt), _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
        };
        var _n:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L145"
        if (!(@:checkr _z ?? throw "null pointer dereference")._wroteHeader) {
            (@:checkr _z ?? throw "null pointer dereference")._wroteHeader = true;
            (@:checkr _z ?? throw "null pointer dereference")._buf = {
                var s:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(10, 10, ...[for (i in 0 ... 10) 0]);
                s[0] = (31 : go.GoUInt8);
                s[1] = (139 : go.GoUInt8);
                s[2] = (8 : go.GoUInt8);
                s;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L148"
            if ((@:checkr _z ?? throw "null pointer dereference").header.extra != null) {
                (@:checkr _z ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] = ((@:checkr _z ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] | ((4 : go.GoUInt8)) : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L151"
            if ((@:checkr _z ?? throw "null pointer dereference").header.name != ((go.Go.str() : go.GoString))) {
                (@:checkr _z ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] = ((@:checkr _z ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] | ((8 : go.GoUInt8)) : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L154"
            if ((@:checkr _z ?? throw "null pointer dereference").header.comment != ((go.Go.str() : go.GoString))) {
                (@:checkr _z ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] = ((@:checkr _z ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] | ((16 : go.GoUInt8)) : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L157"
            if ((@:checkr _z ?? throw "null pointer dereference").header.modTime.after(go._internal.time.Time_unix.unix((0i64 : go.GoInt64), (0i64 : go.GoInt64))?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L160"
                go._internal.compress.gzip.Gzip__le._le.putUint32(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>), ((@:checkr _z ?? throw "null pointer dereference").header.modTime.unix() : go.GoUInt32));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L162"
            if ((@:checkr _z ?? throw "null pointer dereference")._level == ((9 : go.GoInt))) {
                (@:checkr _z ?? throw "null pointer dereference")._buf[(8 : go.GoInt)] = (2 : go.GoUInt8);
            } else if ((@:checkr _z ?? throw "null pointer dereference")._level == ((1 : go.GoInt))) {
                (@:checkr _z ?? throw "null pointer dereference")._buf[(8 : go.GoInt)] = (4 : go.GoUInt8);
            };
            (@:checkr _z ?? throw "null pointer dereference")._buf[(9 : go.GoInt)] = (@:checkr _z ?? throw "null pointer dereference").header.oS;
            {
                var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._w.write(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (10 : go.GoInt)) : go.Slice<go.GoUInt8>));
                (@:checkr _z ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L169"
            if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L170"
                return { _0 : (0 : go.GoInt), _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L172"
            if ((@:checkr _z ?? throw "null pointer dereference").header.extra != null) {
                (@:checkr _z ?? throw "null pointer dereference")._err = _z._writeBytes((@:checkr _z ?? throw "null pointer dereference").header.extra);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L174"
                if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L175"
                    return { _0 : (0 : go.GoInt), _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L178"
            if ((@:checkr _z ?? throw "null pointer dereference").header.name != ((go.Go.str() : go.GoString))) {
                (@:checkr _z ?? throw "null pointer dereference")._err = _z._writeString((@:checkr _z ?? throw "null pointer dereference").header.name?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L180"
                if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L181"
                    return { _0 : (0 : go.GoInt), _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L184"
            if ((@:checkr _z ?? throw "null pointer dereference").header.comment != ((go.Go.str() : go.GoString))) {
                (@:checkr _z ?? throw "null pointer dereference")._err = _z._writeString((@:checkr _z ?? throw "null pointer dereference").header.comment?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L186"
                if ((@:checkr _z ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L187"
                    return { _0 : (0 : go.GoInt), _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L190"
            if (({
                final value = (@:checkr _z ?? throw "null pointer dereference")._compressor;
                (value == null || (value : Dynamic).__nil__);
            })) {
                {
                    var __tmp__ = go._internal.compress.flate.Flate_newwriter.newWriter((@:checkr _z ?? throw "null pointer dereference")._w, (@:checkr _z ?? throw "null pointer dereference")._level);
                    (@:checkr _z ?? throw "null pointer dereference")._compressor = @:tmpset0 __tmp__._0;
                };
            };
        };
        (@:checkr _z ?? throw "null pointer dereference")._size = ((@:checkr _z ?? throw "null pointer dereference")._size + ((_p.length : go.GoUInt32)) : go.GoUInt32);
        (@:checkr _z ?? throw "null pointer dereference")._digest = go._internal.hash.crc32.Crc32_update.update((@:checkr _z ?? throw "null pointer dereference")._digest, go._internal.hash.crc32.Crc32_ieeetable.iEEETable, _p);
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._compressor.write(_p);
            _n = @:tmpset0 __tmp__._0;
            (@:checkr _z ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L197"
        return { _0 : _n, _1 : (@:checkr _z ?? throw "null pointer dereference")._err };
    }
    @:keep
    @:tdfield
    static public function _writeString( _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>, _s:go.GoString):go.Error {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> = _z;
        var _err = (null : go.Error);
        var _needconv = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L111"
        if (_s != null) for (__0 => _v in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L112"
            if (((_v == (0 : go.GoInt32)) || (_v > (255 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L113"
                return _err = go._internal.errors.Errors_new_.new_(("gzip.Write: non-Latin-1 header string" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L115"
            if ((_v > (127 : go.GoInt32) : Bool)) {
                _needconv = true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L119"
        if (_needconv) {
            var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (_s.length)).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L121"
            if (_s != null) for (__1 => _v in _s) {
                _b = (_b.__append__((_v : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            };
            {
                var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._w.write(_b);
                _err = @:tmpset0 __tmp__._1;
            };
        } else {
            {
                var __tmp__ = go._internal.io.Io_writestring.writeString((@:checkr _z ?? throw "null pointer dereference")._w, _s?.__copy__());
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L128"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L129"
            return _err;
        };
        (@:checkr _z ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] = (0 : go.GoUInt8);
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._w.write(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>));
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L134"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _writeBytes( _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>, _b:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L94"
        if (((_b.length) > (65535 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L95"
            return go._internal.errors.Errors_new_.new_(("gzip.Write: Extra data is too large" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L97"
        go._internal.compress.gzip.Gzip__le._le.putUint16(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>), (_b.length : go.GoUInt16));
        var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._w.write(((@:checkr _z ?? throw "null pointer dereference")._buf.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L99"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L100"
            return _err;
        };
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._w.write(_b);
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L103"
        return _err;
    }
    @:keep
    @:tdfield
    static public function reset( _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>, _w:go._internal.io.Io_writer.Writer):Void {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L89"
        _z._init(_w, (@:checkr _z ?? throw "null pointer dereference")._level);
    }
    @:keep
    @:tdfield
    static public function _init( _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>, _w:go._internal.io.Io_writer.Writer, _level:go.GoInt):Void {
        @:recv var _z:go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> = _z;
        var _compressor = (@:checkr _z ?? throw "null pointer dereference")._compressor;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L71"
        if (({
            final value = _compressor;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/gzip/gzip.go#L72"
            _compressor.reset(_w);
        };
        {
            var __tmp__ = ({ header : ({ oS : (255 : go.GoUInt8) } : go._internal.compress.gzip.Gzip_header.Header), _w : _w, _level : _level, _compressor : _compressor } : go._internal.compress.gzip.Gzip_writer.Writer);
            var x = (_z : go._internal.compress.gzip.Gzip_writer.Writer);
            x.header = __tmp__?.header;
            x._w = __tmp__?._w;
            x._level = __tmp__?._level;
            x._wroteHeader = __tmp__?._wroteHeader;
            x._compressor = __tmp__?._compressor;
            x._digest = __tmp__?._digest;
            x._size = __tmp__?._size;
            x._closed = __tmp__?._closed;
            x._buf = __tmp__?._buf;
            x._err = __tmp__?._err;
        };
    }
}
