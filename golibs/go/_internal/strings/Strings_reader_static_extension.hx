package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.Reader_asInterface) class Reader_static_extension {
    @:keep
    @:tdfield
    static public function reset( _r:go.Ref<go._internal.strings.Strings_reader.Reader>, _s:go.GoString):Void {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        {
            var __tmp__ = (new go._internal.strings.Strings_reader.Reader(_s?.__copy__(), (0i64 : go.GoInt64), (-1 : go.GoInt)) : go._internal.strings.Strings_reader.Reader);
            var x = (_r : go._internal.strings.Strings_reader.Reader);
            x._s = __tmp__?._s;
            x._i = __tmp__?._i;
            x._prevRune = __tmp__?._prevRune;
        };
    }
    @:keep
    @:tdfield
    static public function writeTo( _r:go.Ref<go._internal.strings.Strings_reader.Reader>, _w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        (@:checkr _r ?? throw "null pointer dereference")._prevRune = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L139"
        if (((@:checkr _r ?? throw "null pointer dereference")._i >= ((@:checkr _r ?? throw "null pointer dereference")._s.length : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L140"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : (0i64 : go.GoInt64), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _s = (((@:checkr _r ?? throw "null pointer dereference")._s.__slice__((@:checkr _r ?? throw "null pointer dereference")._i) : go.GoString)?.__copy__() : go.GoString);
        var __tmp__ = go._internal.io.Io_writestring.writeString(_w, _s?.__copy__()), _m:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L144"
        if ((_m > (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L145"
            throw new go.AnyInterface(("strings.Reader.WriteTo: invalid WriteString count" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _r ?? throw "null pointer dereference")._i = ((@:checkr _r ?? throw "null pointer dereference")._i + ((_m : go.GoInt64)) : go.GoInt64);
        _n = (_m : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L149"
        if (((_m != (_s.length)) && (_err == null) : Bool)) {
            _err = go._internal.io.Io_errshortwrite.errShortWrite;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L152"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function seek( _r:go.Ref<go._internal.strings.Strings_reader.Reader>, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        (@:checkr _r ?? throw "null pointer dereference")._prevRune = (-1 : go.GoInt);
        var _abs:go.GoInt64 = (0 : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L119"
        {
            final __value__ = _whence;
            if (__value__ == ((0 : go.GoInt))) {
                _abs = _offset;
            } else if (__value__ == ((1 : go.GoInt))) {
                _abs = ((@:checkr _r ?? throw "null pointer dereference")._i + _offset : go.GoInt64);
            } else if (__value__ == ((2 : go.GoInt))) {
                _abs = (((@:checkr _r ?? throw "null pointer dereference")._s.length : go.GoInt64) + _offset : go.GoInt64);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L127"
                return { _0 : (0i64 : go.GoInt64), _1 : go._internal.errors.Errors_new_.new_(("strings.Reader.Seek: invalid whence" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L129"
        if ((_abs < (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L130"
            return { _0 : (0i64 : go.GoInt64), _1 : go._internal.errors.Errors_new_.new_(("strings.Reader.Seek: negative position" : go.GoString)) };
        };
        (@:checkr _r ?? throw "null pointer dereference")._i = _abs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L133"
        return { _0 : _abs, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function unreadRune( _r:go.Ref<go._internal.strings.Strings_reader.Reader>):go.Error {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L104"
        if (((@:checkr _r ?? throw "null pointer dereference")._i <= (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L105"
            return go._internal.errors.Errors_new_.new_(("strings.Reader.UnreadRune: at beginning of string" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L107"
        if (((@:checkr _r ?? throw "null pointer dereference")._prevRune < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L108"
            return go._internal.errors.Errors_new_.new_(("strings.Reader.UnreadRune: previous operation was not ReadRune" : go.GoString));
        };
        (@:checkr _r ?? throw "null pointer dereference")._i = ((@:checkr _r ?? throw "null pointer dereference")._prevRune : go.GoInt64);
        (@:checkr _r ?? throw "null pointer dereference")._prevRune = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L112"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function readRune( _r:go.Ref<go._internal.strings.Strings_reader.Reader>):{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        var _ch = (0 : go.GoInt32), _size = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L88"
        if (((@:checkr _r ?? throw "null pointer dereference")._i >= ((@:checkr _r ?? throw "null pointer dereference")._s.length : go.GoInt64) : Bool)) {
            (@:checkr _r ?? throw "null pointer dereference")._prevRune = (-1 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L90"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt32), _1 : (0 : go.GoInt), _2 : go._internal.io.Io_eof.eOF };
                _ch = __tmp__._0;
                _size = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        (@:checkr _r ?? throw "null pointer dereference")._prevRune = ((@:checkr _r ?? throw "null pointer dereference")._i : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L93"
        {
            var _c = ((@:checkr _r ?? throw "null pointer dereference")._s[((@:checkr _r ?? throw "null pointer dereference")._i : go.GoInt)] : go.GoUInt8);
            if ((_c < (128 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L94"
                (@:checkr _r ?? throw "null pointer dereference")._i++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L95"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (_c : go.GoInt32), _1 : (1 : go.GoInt), _2 : (null : go.Error) };
                    _ch = __tmp__._0;
                    _size = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        {
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(((@:checkr _r ?? throw "null pointer dereference")._s.__slice__((@:checkr _r ?? throw "null pointer dereference")._i) : go.GoString)?.__copy__());
            _ch = @:tmpset0 __tmp__._0;
            _size = @:tmpset0 __tmp__._1;
        };
        (@:checkr _r ?? throw "null pointer dereference")._i = ((@:checkr _r ?? throw "null pointer dereference")._i + ((_size : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L99"
        return { _0 : _ch, _1 : _size, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function unreadByte( _r:go.Ref<go._internal.strings.Strings_reader.Reader>):go.Error {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L78"
        if (((@:checkr _r ?? throw "null pointer dereference")._i <= (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L79"
            return go._internal.errors.Errors_new_.new_(("strings.Reader.UnreadByte: at beginning of string" : go.GoString));
        };
        (@:checkr _r ?? throw "null pointer dereference")._prevRune = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L82"
        (@:checkr _r ?? throw "null pointer dereference")._i--;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L83"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function readByte( _r:go.Ref<go._internal.strings.Strings_reader.Reader>):{ var _0 : go.GoUInt8; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        (@:checkr _r ?? throw "null pointer dereference")._prevRune = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L68"
        if (((@:checkr _r ?? throw "null pointer dereference")._i >= ((@:checkr _r ?? throw "null pointer dereference")._s.length : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L69"
            return { _0 : (0 : go.GoUInt8), _1 : go._internal.io.Io_eof.eOF };
        };
        var _b = ((@:checkr _r ?? throw "null pointer dereference")._s[((@:checkr _r ?? throw "null pointer dereference")._i : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L72"
        (@:checkr _r ?? throw "null pointer dereference")._i++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L73"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function readAt( _r:go.Ref<go._internal.strings.Strings_reader.Reader>, _b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L52"
        if ((_off < (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L53"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.errors.Errors_new_.new_(("strings.Reader.ReadAt: negative offset" : go.GoString)) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L55"
        if ((_off >= ((@:checkr _r ?? throw "null pointer dereference")._s.length : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L56"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        _n = _b.__copyTo__(((@:checkr _r ?? throw "null pointer dereference")._s.__slice__(_off) : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L59"
        if ((_n < (_b.length) : Bool)) {
            _err = go._internal.io.Io_eof.eOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L62"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<go._internal.strings.Strings_reader.Reader>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L40"
        if (((@:checkr _r ?? throw "null pointer dereference")._i >= ((@:checkr _r ?? throw "null pointer dereference")._s.length : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L41"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        (@:checkr _r ?? throw "null pointer dereference")._prevRune = (-1 : go.GoInt);
        _n = _b.__copyTo__(((@:checkr _r ?? throw "null pointer dereference")._s.__slice__((@:checkr _r ?? throw "null pointer dereference")._i) : go.GoString));
        (@:checkr _r ?? throw "null pointer dereference")._i = ((@:checkr _r ?? throw "null pointer dereference")._i + ((_n : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L46"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function size( _r:go.Ref<go._internal.strings.Strings_reader.Reader>):go.GoInt64 {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L36"
        return ((@:checkr _r ?? throw "null pointer dereference")._s.length : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function len( _r:go.Ref<go._internal.strings.Strings_reader.Reader>):go.GoInt {
        @:recv var _r:go.Ref<go._internal.strings.Strings_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L26"
        if (((@:checkr _r ?? throw "null pointer dereference")._i >= ((@:checkr _r ?? throw "null pointer dereference")._s.length : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L27"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L29"
        return ((((@:checkr _r ?? throw "null pointer dereference")._s.length : go.GoInt64) - (@:checkr _r ?? throw "null pointer dereference")._i : go.GoInt64) : go.GoInt);
    }
}
